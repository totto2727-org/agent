import preset from "@totto2727/oxlint/preset/application";
import { defineConfig } from "vite-plus";

const auditScripts = "plugins/totto2727-documentation/skills/audit-english-docs/scripts";
const standaloneScripts = [`${auditScripts}/**`];

// oxlint-disable-next-line import/no-default-export -- Vite loads the default configuration export.
export default defineConfig({
  fmt: {
    ignorePatterns: [...standaloneScripts],
  },
  lint: {
    ...preset,
    env: { node: true },
    // These distributed tools use their own runtimes and test suites.
    ignorePatterns: [...(preset.ignorePatterns ?? []), ...standaloneScripts],
  },
});
