### Feature

**You own the design. Plan, review, verify.** Delegate implementation. Stay in the lead.

1. Trace the affected subsystem.
2. Use [architect](../../architect/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-engineering/skills/architect/SKILL.md)) for the shape.
3. Write the throughput checkpoint as four todo items. For a dimension that does not apply, keep its item with `n/a: <reason>` rather than dropping it:
   - **Blocking first steps.** Gates run before fan-out.
   - **Independent workstreams.** Disjoint files, services, or layers parallelize. Shared writes serialize.
   - **Shared mutable state.** Default to splitting the target (the [separate-before-serializing-shared-state](../../principle-separate-before-serializing-shared-state/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-principle/skills/principle-separate-before-serializing-shared-state/SKILL.md)) principle). Serialize only for real invariants.
   - **Smallest safe decomposition.** If one worker is best, name why.
4. Delegate code-writing using the [worker selection guide](../SKILL.md#workers). Specify paths, acceptance criteria, and the chosen organizing structure before the worker writes logic. Use [principle-model-the-domain](../../principle-model-the-domain/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-principle/skills/principle-model-the-domain/SKILL.md)) to choose a state machine, table, registry, or typed model instead of repeating shape assumptions. When the implementation admits multiple valid shapes (error handling, abstraction layer, test structure), delegate via [arena](../../arena/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-engineering/skills/arena/SKILL.md)) so the alternatives and judgment stay independent. Laziness Protocol does not override this step. A worker that cannot delegate owns the diff directly with the same review separation. Do not wait for a nested worker you cannot start. Make surgical edits and re-ground upstream-derived files in their source. Port shared-primitive improvements to all consumers and verify each.
5. Verify on the matching surface. An inconclusive result or a check on the wrong surface is not a pass.
6. Rebase into small, ordered commits. Stack follow-ups.
   Use the [sequence-verifiable-units](../../principle-sequence-verifiable-units/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-principle/skills/principle-sequence-verifiable-units/SKILL.md)) principle, building, verifying, and committing each small unit before the next.
7. If the design is contested, use [interrogate](../../interrogate/SKILL.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-engineering/skills/interrogate/SKILL.md)) before shipping.
8. When publication is in scope, follow [Opening a PR](opening-a-pr.md).

Code-coupled work goes to a single owner with the throughput checkpoint. After the blocking phase, that owner fans out independent work internally if the harness permits nested delegation. Authorize that in the brief. Use parent-level fan-out for independent artifacts, such as audits, cross-subsystem investigations, or competing experiments. Rewrite the checkpoint at phase boundaries. Spawn a fresh owner rather than chaining interrupts.

**Reply:** what you built, what you chose and why, the throughput checkpoint, and open decisions. Use tables for design alternatives.
