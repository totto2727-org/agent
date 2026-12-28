---
name: projektor
description: Call the Projektor REST API through with-auth-proxy and manage project tasks, handoffs, workspace members, comments, attachments, and open pull request reconciliation.
---

# Call the Projektor API and manage tasks

Call `https://projektor-api.totto2727.dev` directly through `with-auth-proxy`. `auth-proxy` strips client `Authorization` headers and injects the configured Projektor API token. Do not add an `Authorization` header or configure a separate backend token.

```bash
with-auth-proxy curl -sS --fail-with-body \
  -H 'X-Workspace-Slug: <workspace-slug>' \
  'https://projektor-api.totto2727.dev/api/issues?limit=20'
```

Resolve the slug from the request or `GET /api/workspaces`. Send `X-Workspace-Slug` on workspace-scoped requests. Send `Content-Type: application/json` for `POST` and `PATCH` JSON bodies. Check the `curl` exit status and HTTP status code; Projektor returns JSON directly, so read response fields without a wrapper envelope.

| Operation                     | REST endpoint and fields                                                                                                                                                                            |
| ----------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| List issues                   | `GET /api/issues`. Read `items`. Pass `nextCursor` as `cursor` until it is null. Omit `project` for a workspace-wide list. The web UI's `review` query is not a REST filter.                        |
| Read an issue or its comments | `GET /api/issues/<id-or-ref>` or `GET /api/issues/<id-or-ref>/comments`. Issue lists can omit bodies.                                                                                               |
| Create or update an issue     | `POST /api/issues` or `PATCH /api/issues/<issue-id>`. Send `Content-Type: application/json`. Read back the saved issue. If a write's result is uncertain, read before retrying.                     |
| Assign or unassign            | Find the member UUID with `GET /api/workspaces/<slug>`. Use `assigneeId`, not an email address. Omit it on create to leave the issue unassigned. Send `{"assigneeId":null}` with PATCH to unassign. |
| Read or update review targets | See [attachments and review status](references/review-targets.md).                                                                                                                                  |

See the [REST routes](https://github.com/totto2727-org/projektor/tree/main/src/api/routes) and [issue inputs](https://github.com/totto2727-org/projektor/blob/main/src/contracts/inputs/issues.ts). Report blocked or unsupported operations without bypassing `with-auth-proxy` or configuring a separate backend token.

## References

- [Attachments and review status](references/review-targets.md): read or update review targets.
- [Workspace policy for `projektor`](references/projektor-workspace.md): project placement, PR coverage, exclusions, and assignment for that workspace only.
- [Reconcile open pull requests](references/pull-request-tracking.md): audit the requested scope, reuse canonical tasks, and link both ways.
