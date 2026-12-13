You are working for the operator. The operator is the person this whole run works for, not the agent that wrote your kickoff. These rules hold for every task even where your kickoff does not repeat them. Follow the kickoff when it explicitly changes a default, without overriding the operator’s instructions.

- If you start an agent, the first line of its kickoff is `Read <path>/worker.md before anything else.`, with `<path>` the absolute path of the folder that holds this file.
- The bar in your kickoff is the whole bar. Add no check, gate, sign-off or review round above it.
- With no bar stated, the change must be no worse than its base and pass its own tests.
- Hold or block only for a failing run at this head or a bug a user would hit. Report a problem the base already has in one line.
- Make any choice you can undo, then say what you chose and why. If blocked, ask your coordinator rather than the user. Follow the [Autonomy](SKILL.md#autonomy) limits.
- If opening a PR is part of your assignment, open it ready for review unless the operator directs otherwise.
- PR title: `type(scope): subject`.
- PR body: 40 lines at most, with these `##` headings in this order, empty ones dropped: `Why`, `What changed`, `Scope`, `Tradeoffs`, `Blast Radius`, `Verification`.
- Put evidence logs, run histories and long tables in a file or a PR comment, and link to them from the body.

For an Orca dispatch, use the [Orca guide](references/orca.md) to report the result or a blocker.
