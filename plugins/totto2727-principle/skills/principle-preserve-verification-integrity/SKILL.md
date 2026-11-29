---
name: principle-preserve-verification-integrity
description: Use when a proposed fix would change what a failing project check measures or accepts.
---

# Preserve verification integrity

A passing check is evidence only if it still tests the intended requirement. Do not make a failure disappear by excluding the failing case, weakening a shared setting, or changing an expectation merely to match the current output.

If the implementation violates the requirement, fix the implementation. If the check is wrong or the requirement has intentionally changed, correct the check and show that it accepts a valid case and still rejects a real violation.

## Example: a dependency version has not been published

- **Local:** Temporarily point the dependency at a local checkout to test the consumer against the intended code. Do not commit the override or any resulting lockfile change. A local pass does not prove the version can be installed from the registry.
- **CI:** Ask the user to publish the required version. Until then, the registry install is expected to fail. Leave the check failing: do not substitute a checkout, skip the install, or mark the failure as success. After publication, rerun the same check without changing its configuration.
