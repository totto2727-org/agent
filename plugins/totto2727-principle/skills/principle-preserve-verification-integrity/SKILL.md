---
name: principle-preserve-verification-integrity
description: Use when a proposed fix would change what a failing project check measures or accepts.
---

# Preserve verification integrity

A passing check is evidence only if it still tests the intended requirement. Do not make a failure disappear by excluding the failing case, weakening a shared setting, or changing an expectation merely to match the current output.

If the implementation violates the requirement, fix the implementation. If the check is wrong or the requirement has intentionally changed, correct the check and show that it accepts a valid case and still rejects a real violation.

## Example: a dependency version has not been published

- **Local:** Temporarily point the dependency at a local checkout to test the consumer against the intended code. Do not commit the override or any resulting lockfile change. A local pass does not prove the version can be installed from the registry.
- **CI:** Ask the user to publish the required version. Until then, a failed registry install is the correct result. Never change the CI workflow or shared dependency configuration to make that run pass, even temporarily. For example, do not add a Git submodule and link the package from its checkout: even if all tests pass, CI tested the checkout, not the registry install. Do not skip the install or ignore its failure. Once the version is published, rerun the original workflow unchanged.

### Exception: upgrading to a published version

- **Waiting period has elapsed:** Upgrade normally. No release-age exception is needed.
- **Still within the waiting period, without explicit instructions to bypass it:** Choose the newest compatible release that the existing policy allows. Leave the policy unchanged.
- **Still within the waiting period, with explicit instructions to use that version before it is eligible:** Add a release-age exception only for that package and version. When submitting the upgrade, also file a separate TODO to remove the exception once the waiting period ends. Link the TODO from the upgrade and record the version and removal date in it.
