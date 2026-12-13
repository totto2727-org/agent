// oxlint-disable-next-line rules/no-node-imports -- The workspace's Node suite uses native assertions.
import assert from "node:assert/strict";
// oxlint-disable-next-line rules/no-node-imports -- Read the committed flake and runner sources.
import { readFile } from "node:fs/promises";
// oxlint-disable-next-line rules/no-node-imports -- CI runs this check through Node's built-in test runner.
import test from "node:test";

const root = new URL("../", import.meta.url);
const RUNNER = "plugins/totto2727-verification/skills/statechart/scripts/run.ts";

/** @type {(file: string, pattern: RegExp) => Promise<string | undefined>} */
const revisionIn = async (file, pattern) => {
  const text = await readFile(new URL(file, root), "utf8");
  return pattern.exec(text)?.groups?.rev;
};

await test("the statechart runner and the dev shell resolve TLC from the same nixpkgs revision", async () => {
  const runner = await revisionIn(
    RUNNER,
    /const NIXPKGS = "github:NixOS\/nixpkgs\/(?<rev>[0-9a-f]{40})";/u,
  );
  const flake = await revisionIn(
    "flake.nix",
    /statechart-nixpkgs\.url = "github:NixOS\/nixpkgs\/(?<rev>[0-9a-f]{40})";/u,
  );
  assert.match(runner ?? "", /^[0-9a-f]{40}$/u);
  assert.equal(flake, runner);
});
