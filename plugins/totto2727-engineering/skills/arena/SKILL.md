---
name: arena
description: "Spawn N parallel candidates at the same task, pick a base, graft the strongest parts of the losers into it. Use for /arena, 'arena this', 'throw it in the arena', or when one attempt at a non-trivial artifact would lock in the wrong shape."
disable-model-invocation: true
---

# Arena

Open a todolist with one entry per phase (Frame, Fan out, Cross-judge, Pick, Graft, Verify) before launching anything.

## Phase A: Frame

Every candidate gets the same prompt, so the prompt is the contract.

1. State the artifact each candidate is producing.
2. Derive the rubric, 3-6 concrete gradeable criteria for what success looks like on _this_ task. It is the picker's tool in Phase D. Candidates only see the task.
3. Choose at least two runners. Use different models when independent judgment matters; repeat a model when you need more attempts at generation. Honor requested models and effort. If a requested runner is unavailable, report it rather than silently substituting another. See the [Orca worker guide](../poteto-mode/references/orca.md) ([source](https://github.com/totto2727-org/agent/blob/main/plugins/totto2727-workflow/skills/poteto-mode/references/orca.md)).
4. Keep the candidates' outputs separate. A short proposal needs only a labeled result; give each independently edited implementation its own worktree or output directory.

## Phase B: Fan out

Start the candidates in parallel. Use native subagents for short proposals under one owner, or supervised Orca workers for independently owned implementations. Give each the same task and grounding material, its own output path, and instructions to return the artifact and a short rationale naming the alternatives it considered and rejected.

If a candidate produces no output, note the dropout. If fewer than two artifacts remain, report a single result, not a comparison.

## Phase C: Cross-judge

After the candidates finish, give a read-only judge their artifacts by path label, without candidate identities. While you make your own pick in Phase D, the judge scores each artifact on each criterion and recommends a base. Prefer a judge from a different provider than the parent when permitted and available. Report any missing independent or cross-provider review rather than substituting an unrequested model.

## Phase D: Pick a base

Read every candidate end to end before picking. Score each against the rubric criterion by criterion, not on holistic feel, and compare with the cross-judge when Phase C ran one. Agreement on the base confirms the pick. Disagreement means one of you is biased or the rubric was ambiguous. Read both rationales before deciding.

Pick the base a future maintainer can extend most easily without breaking invariants. When two feel tied, prefer the cleaner boundary or smaller API, per the Laziness Protocol.

## Phase E: Graft

Walk each losing candidate once more for what is worth porting into the base, usually one or two things per candidate, not most of it. Fold each graft in by hand, per the **redesign-from-first-principles** principle skill, so the result stays coherent under one mental model. Don't paste mechanically.

If the candidates converge on one shape, that is strong agreement. Note it and ship the consensus shape. No graft is needed. If they wildly diverge, Phase A was under-specified. Reframe and re-run rather than averaging the divergence.

## Phase F: Verify

Verify the synthesized artifact like any other output, per the **prove-it-works** principle skill. If verification finds a problem the arena missed, either Phase A was wrong (re-frame and re-run) or a candidate caught it and you missed the graft (go back to Phase E). Don't paper over it.

## Outputs

One synthesized artifact, with a short synthesis note alongside naming the base and why, the cross-judge's verdict or that Phase C skipped the judge, each graft with its source candidate, what was rejected and why, any convergence or dropouts, and the verification result.
