# Reconcile open pull requests

1. List all open PRs and task pages in the requested scope. Apply any [workspace exclusions](projektor-workspace.md#dependency-maintenance-exclusion). Report inaccessible scope separately.
2. Match PRs to active tasks by repository and actual work. Follow duplicates to the canonical task. A URL mention alone does not count. One task can cover several related PRs.
3. For uncovered PRs, create or update a task if authorized. Otherwise, report the gap. Link the PR and task both ways when possible, and preserve their history.
4. Confirm the saved links, state, and assignee. Report the mapping, exclusions, and any remaining gaps.
