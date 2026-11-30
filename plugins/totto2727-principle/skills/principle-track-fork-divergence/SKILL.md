---
name: principle-track-fork-divergence
description: Record or review retained changes when syncing a fork with upstream or modifying fork-specific behavior.
---

# Track fork divergence

- Keep the divergence record in `docs/upstream-differences.md` unless the repository specifies another location. Link it from a maintained entry point.
- Record the exact upstream commit on which the fork is based. For each retained difference, explain why it is needed, what it affects, and its operational impact. Separate deployment customization from runtime source changes. State when the runtime source is unchanged.
- Update the record in the same commit as the upstream sync or fork-specific change. Keep it a record of current differences, not a progress log.
