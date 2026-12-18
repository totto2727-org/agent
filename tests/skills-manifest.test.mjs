import { Array, Predicate, String } from "effect";

// oxlint-disable-next-line rules/no-node-imports -- Node test runner verifies repository manifests on disk.
import assert from "node:assert/strict";
// oxlint-disable-next-line rules/no-node-imports -- The validation test reads plugin manifests and skill files from disk.
import { access, readFile, readdir } from "node:fs/promises";
// oxlint-disable-next-line rules/no-node-imports -- File paths are joined relative to the repository root.
import path from "node:path";
// oxlint-disable-next-line rules/no-node-imports -- Node's built-in test runner executes repository checks in CI.
import test from "node:test";
// oxlint-disable-next-line rules/no-node-imports -- The checkout root is resolved relative to this test module.
import { fileURLToPath } from "node:url";

const root = fileURLToPath(new URL("../", import.meta.url));
const frontmatterPattern = /^---\n(?<yaml>[\s\S]*?)\n---\n/u;
const namePattern = /^name:\s*(?<name>[a-z0-9-]+)\s*$/mu;
const descriptionPattern = /^description:\s*(?<description>.+)\s*$/mu;

/** @type {(target: string) => Promise<boolean>} */
const exists = async (target) => {
  try {
    await access(target);
    return true;
  } catch {
    return false;
  }
};

/** @type {(manifest: unknown, pluginName: string) => void} */
const assertManifest = (manifest, pluginName) => {
  assert.ok(Predicate.isObject(manifest), `Expected object manifest for ${pluginName}`);
  assert.ok("name" in manifest && manifest.name === pluginName, `Name mismatch for ${pluginName}`);
  assert.ok(
    "description" in manifest &&
      Predicate.isString(manifest.description) &&
      String.isNonEmpty(manifest.description),
    `Missing description for ${pluginName}`,
  );
  assert.ok(
    "version" in manifest &&
      Predicate.isString(manifest.version) &&
      String.isNonEmpty(manifest.version),
    `Missing version for ${pluginName}`,
  );
};

/** @type {(skillsDir: string, pluginName: string, skillName: string) => Promise<void>} */
const assertSkill = async (skillsDir, pluginName, skillName) => {
  const skillPath = path.join(skillsDir, skillName, "SKILL.md");
  assert.equal(await exists(skillPath), true, `Missing SKILL.md for ${pluginName}/${skillName}`);
  const content = await readFile(skillPath, "utf8");
  const frontmatter = frontmatterPattern.exec(content)?.groups?.yaml;
  assert.ok(Predicate.isString(frontmatter), `Missing YAML frontmatter in ${skillPath}`);
  const declaredName = namePattern.exec(frontmatter)?.groups?.name;
  assert.equal(declaredName, skillName, `Frontmatter name must match directory in ${skillPath}`);
  const declaredDescription = descriptionPattern.exec(frontmatter)?.groups?.description;
  assert.ok(
    Predicate.isString(declaredDescription) && String.isNonEmpty(declaredDescription),
    `Missing description in ${skillPath}`,
  );
};

/** @type {(pluginsRoot: string, pluginName: string) => Promise<void>} */
const assertPlugin = async (pluginsRoot, pluginName) => {
  assert.ok(
    pluginName.startsWith("totto2727-"),
    `Plugin directory must start with totto2727-: ${pluginName}`,
  );
  const manifestPath = path.join(pluginsRoot, pluginName, "plugin.json");
  assert.equal(await exists(manifestPath), true, `Missing plugin.json in ${pluginName}`);
  /** @type {unknown} */
  const manifest = JSON.parse(await readFile(manifestPath, "utf8"));
  assertManifest(manifest, pluginName);
  const skillsDir = path.join(pluginsRoot, pluginName, "skills");
  const skillNames = await readdir(skillsDir);
  assert.ok(
    Array.isArrayNonEmpty(skillNames),
    `Plugin ${pluginName} must contain at least one skill`,
  );
  await Promise.all(
    skillNames.toSorted().map(async (skillName) => assertSkill(skillsDir, pluginName, skillName)),
  );
};

await test("every plugin manifest and skill frontmatter is valid and non-empty", async () => {
  const pluginsRoot = path.join(root, "plugins");
  const pluginNames = await readdir(pluginsRoot);
  assert.ok(Array.isArrayNonEmpty(pluginNames), "Expected at least one plugin directory");
  await Promise.all(
    pluginNames.toSorted().map(async (pluginName) => assertPlugin(pluginsRoot, pluginName)),
  );
});
