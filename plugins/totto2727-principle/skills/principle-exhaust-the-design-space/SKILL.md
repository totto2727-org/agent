---
name: principle-exhaust-the-design-space
description: "Compare design options using existing dependencies and reference implementations. Prototype only to resolve a trade-off that would change the choice."
disable-model-invocation: true
---

# Exhaust the Design Space

Check the project's installed dependencies first, then look for reference implementations in mature products or maintained libraries. Even when one fits, present two or three viable options if they offer different trade-offs. Do not invent a weak alternative when only one meets the requirements.

For each option, link to the relevant implementation or example when available, explain what would carry over to this project, and name the trade-off. Recommend one and say which constraint would change the recommendation. Prefer reuse to reimplementation unless a concrete requirement rules it out.

Comparing proposals does not require building all of them. Prototype only what the references cannot settle, such as how an interaction feels in use.
