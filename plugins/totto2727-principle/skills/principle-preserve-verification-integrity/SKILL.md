---
name: principle-preserve-verification-integrity
description: Use when a proposed fix would change what a failing project check measures or accepts.
---

# Preserve verification integrity

A passing check is evidence only if it still tests the intended requirement. Do not make a failure disappear by excluding the failing case, weakening a shared setting, or changing an expectation merely to match the current output.

If the implementation violates the requirement, fix the implementation. If the check is wrong or the requirement has intentionally changed, correct the check and show that it accepts a valid case and still rejects a real violation.
