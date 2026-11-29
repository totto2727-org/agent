### Feature

**You own the design. Plan, review, verify.**

1. Trace the affected subsystem.
2. Use [architect](../../architect/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-engineering/skills/architect/SKILL.md)) when the change needs a decision about its shape.
3. Before fan-out, identify blocking first steps, independent workstreams, shared mutable state, and the smallest safe split. Keep coupled code with one owner. If there is no useful split, do the work directly.
4. Give each independent owner its paths, data shape, and acceptance check. Use the [worker selection guide](../SKILL.md#workers) to choose between native subagents and supervised workers. Compare competing implementations with [arena](../../arena/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-engineering/skills/arena/SKILL.md)) when the alternatives can change the decision. A worker that cannot delegate owns its diff directly. For upstream-derived files, check the source; when a shared primitive changes, verify its affected consumers.
5. Verify on the matching surface. An inconclusive result or a check on the wrong surface is not a pass.
6. Build, verify, and commit each independently useful unit before starting the next.
7. If the design is contested, use [interrogate](../../interrogate/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-engineering/skills/interrogate/SKILL.md)) before shipping.
8. When publication is in scope, follow [Opening a PR](opening-a-pr.md).

**Reply:** what you built, what you chose and why, the verification result, and open decisions.
