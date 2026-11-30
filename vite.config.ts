import preset from "@totto2727/oxlint/preset/application";
import { defineConfig } from "vite-plus";

const auditScripts = "plugins/totto2727-documentation/skills/audit-english-docs/scripts";
const upstreamStatechart = "plugins/totto2727-verification/skills/statechart";
const standaloneScripts = [
  `${auditScripts}/**`,
  `${upstreamStatechart}/scripts/**`,
  "plugins/totto2727-workflow/skills/poteto-mode/scripts/**",
];

// oxlint-disable-next-line import/no-default-export -- Vite loads the default configuration export.
export default defineConfig({
  fmt: {
    ignorePatterns: [
      "plugins/totto2727-documentation/skills/unslop/SKILL.md",
      `${upstreamStatechart}/references/render.md`,
      ...standaloneScripts,
    ],
  },
  lint: {
    ...preset,
    env: { node: true },
    // These distributed tools use their own runtimes and test suites.
    ignorePatterns: [...(preset.ignorePatterns ?? []), ...standaloneScripts],
  },
});
