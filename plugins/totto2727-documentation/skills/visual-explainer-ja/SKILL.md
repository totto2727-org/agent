---
name: visual-explainer-ja
description: Draft and finish a standalone Japanese HTML report, such as an architecture explainer, review summary, plan, recap, or comparison.
compatibility: Requires the visual-explainer skill and its HTML renderer.
---

# Visual Explainer in Japanese

## Draft with pstack

Reuse an existing draft if available. Otherwise, choose the pstack skill that fits the content:

- Session recap: [ketchup](../ketchup/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-communication/skills/ketchup/SKILL.md)).
- Technical report, review, plan, or comparison: [technical-writing](../technical-writing/SKILL.md).
- State diagram backed by a TLA+ model: [statechart](../statechart/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-verification/skills/statechart/SKILL.md)).

## Finish the HTML report

1. Keep the draft's conclusion, evidence, sources, and caveats. Use the installed [Visual Explainer](https://github.com/nicobailon/visual-explainer) skill for page structure, standard figures, and rendering. If it is missing, use the official repository for installation instructions. Do not substitute a different renderer.
2. Set `lang="ja"` on the HTML document. Write titles, captions, figure labels, controls, and accessible names in Japanese. Keep identifiers, paths, commands, and quoted evidence as written. Follow an explicit request for a different language or theme.
3. For the default appearance, set `data-register="instrument"` on the document. Keep the kit marker, then inline [theme.css](assets/theme.css) in a `<style>` element after the marker. Use the supplied CSS variables for HTML and SVG, including links, chart labels, and status colors. Do not link to the local CSS file. Do not add a theme or font picker or switch palettes with the operating system.
4. For a figure that Visual Explainer's standard components cannot express clearly, use the installed [Diagram Design](https://github.com/cathrynlavery/diagram-design) skill, or consult its official source if it is not installed. Embed the figure in the Visual Explainer page. Match standalone figures to [theme.css](assets/theme.css) and preserve their accessible names and labels.
5. Use Visual Explainer's browser check. Inspect the rendered page on desktop and at a narrow width. Check Japanese wrapping and glyphs, keyboard focus, and contrast for text and figure labels. Use words or shapes in addition to color for statuses. Share the rendered HTML, not the source template.

The theme adapts the Digital Agency Design System's [color guidance](https://design.digital.go.jp/dads/foundations/color), [typography](https://design.digital.go.jp/dads/foundations/typography), and [local design system guidance](https://design.digital.go.jp/dads/guidance/local-design-system). It is a custom dark theme, not an official Digital Agency theme or a claim of accessibility conformance.
