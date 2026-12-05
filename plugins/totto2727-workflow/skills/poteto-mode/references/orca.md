# Choose the Orca execution route

Use the installed official [orchestration](https://github.com/stablyai/orca) skill to launch a supervised worker that reports back.
Use the installed [orca-cli](https://github.com/stablyai/orca) skill to hand off a session or manage a worktree.
Each discovery stub selects the executable and loads its version-matched guide. That guide owns the commands, placement, recovery, and reporting protocol. If the installed skill is unavailable, consult the [official Orca site](https://orca.dev/) and the guides supplied by the selected executable. Do not guess a worker command.

| Need                                       | What counts as a result                                                                                                                                                                          |
| ------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Work in the current checkout               | The acceptance check and its output. Ordinary reads and direct work need no Orca dispatch.                                                                                                       |
| A named agent or a worker who reports back | Verify the target host, checkout, and registered agent. Use the orchestration guide to dispatch, collect the worker's report, and check its result. Registration alone does not prove readiness. |
| Hand off a task without expecting a report | Return the launch receipt and workspace. Do not claim the task finished.                                                                                                                         |

## Select an agent

Use the same agent ID for a supervised worker and a handoff.

| Requested agent   | CLI on the target host | Orca launch option    |
| ----------------- | ---------------------- | --------------------- |
| Codex             | `codex`                | `--agent codex`       |
| Jcode             | `jcode`                | `--agent jcode`       |
| Antigravity / agy | `agy`                  | `--agent antigravity` |

Check the absolute checkout, not just its display name. A nested checkout can resolve to its registered parent.
Run `agent installed --worktree <selector> --json` with the Orca executable from the official guide. Check that `result.agents[].id` includes the selected agent ID before you launch. The Antigravity IDE launcher does not replace the `agy` CLI.
For a new worker, use the user's chosen registered agent ID. If none was specified and the execution host is unchanged, pass the parent's agent ID as the host guide specifies. For a different host with no agent choice, ask which registered agent to use. An existing terminal is a separate route, not an agent default.
Keep independent writers in separate worktrees or give them disjoint outputs. If a particular harness, model, or effort is required, verify it on that host. Report an unavailable route instead of silently substituting another.
If a start has an uncertain result, resolve it through the guide before retrying. Do not start another writer on the same files while the first may still be running.

For a history-based task, use only the active workspace's authorized sessions or a supplied handoff. If Orca cannot return the record, use the current Codex or Jcode native history interface only if it can scope the request to the same workspace or to explicitly supplied session IDs. If neither route can return it, identify what is missing. Do not search another workspace to fill the gap.
