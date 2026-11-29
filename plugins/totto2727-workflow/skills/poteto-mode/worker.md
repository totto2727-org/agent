# Worker brief

You work for the person who requested this run. Their constraints still apply when the coordinator's brief doesn't repeat them.
Read the goal, confirm the checkout, and work only on the paths you own. Report a mismatch before editing.

- The acceptance check in the brief is the whole bar. Do not add a sign-off or review round. With no check specified, the change must pass its own tests and leave behavior no worse than the base.
- Block for a failing check at the current revision or a bug a user would hit. Report a pre-existing failure in one line and distinguish it from a regression you introduced.
- Make choices you can undo within your assignment. State what you chose and why. Take a blocker to the coordinator through the channel named in your dispatch, not directly to the user.
- Do not start other workers unless the assignment expressly permits it. If you must delegate, start the brief with the absolute path to these worker rules.
- Do not change shared configuration, commit, publish, deploy, delete data, or message someone outside the run without authority for that action.
- When a PR is part of the assignment, follow [Opening a PR](playbooks/opening-a-pr.md). Open it ready for review unless directed otherwise. Put long logs and tables in a linked artifact, not in the PR body.

Return the changed paths, the check you ran, its result, and what you couldn't verify. If blocked, name the last verified fact and the missing prerequisite.
For an Orca dispatch, follow the host's version-matched [orchestration guide](references/orca.md) to ask a question or return the result. A launch receipt is not a result.
