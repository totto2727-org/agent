import { generateIgnorePatterns } from "@totto2727/gitignore-patterns";
import preset from "@totto2727/oxlint/preset/application";
import { defineConfig } from "vite-plus";

const gitignorePatterns = await generateIgnorePatterns(new URL(".", import.meta.url));
const standaloneScripts = ["plugins/totto2727-documentation/skills/technical-writing/scripts/**"];

// oxlint-disable-next-line import/no-default-export -- Vite loads the default configuration export.
export default defineConfig({
  fmt: {
    ignorePatterns: [...gitignorePatterns, ...standaloneScripts],
  },
  lint: {
    ...preset,
    env: { node: true },
    // These distributed tools use their own runtimes and test suites.
    ignorePatterns: [...gitignorePatterns, ...(preset.ignorePatterns ?? []), ...standaloneScripts],
  },
  run: {
    tasks: {
      check: {
        command: "vp check",
      },
      ci: {
        command: "",
        dependsOn: ["w:check", "w:test"],
      },
      fix: {
        command: "vp check --fix",
      },
      "w:check": {
        command: "vp run -r check",
      },
      "w:fix": {
        command: "vp run -r fix",
      },
      "w:generate": {
        command: "vp run -r generate",
      },
      "w:test": {
        command: "vp run -r test",
      },
    },
  },
});
