# Attachments and review status

Use the issue UUID, not its human-readable reference, for attachment operations. Send the workspace header on each request.

- List: `GET /api/files?entityType=issue&entityId=<issue-uuid>`. The response is an array. Read each attachment's `id`, `kind`, and `reviewStatus`.
- Add a URL: `POST /api/files/links` with `Content-Type: application/json`. See the [attachment inputs](https://github.com/totto2727-org/projektor/blob/main/src/contracts/inputs/files.ts) for the payload. Upload a binary file with `POST /api/files` as `multipart/form-data` using `entityType` (`issue` or `wiki_page`), `entityId`, and `file` form fields.
- Select, update, or clear a target: `PATCH /api/files/<attachment-id>/review-status` with `{"issueId":"<issue-uuid>","status":"fixing"}`. Only `file` and `url` attachments can be targets. The other states are `in_review`, `changes_requested`, and `done`. Send `null` as the status to clear selection without deleting the attachment. Read back the attachment list to verify the saved status.

The issue's status and each attachment's `reviewStatus` are separate. Closing an issue as `done` completes its selected targets. Cancelling an issue clears their selection. Reopening does not restore the previous selection. See the [file routes](https://github.com/totto2727-org/projektor/blob/main/src/api/routes/files.ts) for the API contract.
