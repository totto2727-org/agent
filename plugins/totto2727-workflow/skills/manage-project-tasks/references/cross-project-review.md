# Review across projects

Use `oo connector proxy projektor` with `X-Workspace-Slug` on each request.

1. List issues with `GET /api/issues`. Omit `project` and `assignee` for a workspace-wide review. Read `items` and pass `nextCursor` as `cursor` until it is null. Do not pass the web UI's `review` query parameter to this endpoint.
2. For each issue UUID, list attachments with `GET /api/files` and query `{"entityType":"issue","entityId":"<issue-uuid>"}`. Filter the returned attachments by `reviewStatus`, not the issue's status.
3. Use `in_review` for targets ready for review. For all unfinished targets, include `in_review`, `fixing`, and `changes_requested`, and exclude `done` and `null`.
4. Read the matching attachments and the issue comments. If changes were requested, also read feedback in the linked system, such as GitHub PR review comments. Resolve applicable feedback before returning a target to `in_review`. Report inaccessible projects, attachments, or feedback as coverage limits.

For request syntax, use the API guide linked from [manage-project-tasks](../SKILL.md).
