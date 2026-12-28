# Incident Response: Input

Policy extracted from the current implementation. Runtime loading is not wired;
see [Workflow Rules](./INCIDENT_RESPONSE_WORKFLOW_RULES.md).

```json
{
  "version": 2,
  "codebasePath": "C:\\MySpace\\s3ops\\LCS\\LCS - codebase",
  "logsPath": "C:\\MySpace\\s3ops\\LCS\\Logs",
  "priorityIncident": "INC08841255",
  "selection": {
    "assignmentGroup": "MGD-LIFE-LCS-IPCRA-USA",
    "active": true,
    "dateFilter": "current-date"
  },
  "pagination": {
    "mode": "all-pages",
    "orderBy": "sys_id",
    "useGeneralSearchRecordCap": false
  },
  "fields": [
    "sys_id",
    "number",
    "short_description",
    "active",
    "assignment_group",
    "incident_state",
    "opened_at"
  ]
}
```

## Retrieval

- Display both POC paths and the group as fixed, read-only inputs.
- Query the configured ServiceNow incident endpoint using server-only credentials:
  `active=true^assignment_group.name=MGD-LIFE-LCS-IPCRA-USA^opened_atONToday@javascript:gs.beginningOfToday()@javascript:gs.endOfToday()^ORDERBYsys_id`.
- Open means `active=true`. Only incidents opened on the current ServiceNow date
  are fetched; do not substitute incident state numbers or use a static date.
- Request the listed fields explicitly with display values and underlying values.
  Do not rely on the general configurable incident field list.
- Use the configured page size and successive offsets. Do not apply
  `SERVICENOW_SEARCH_MAX_RECORDS` to this workflow.
- When a total count is available, require it to remain consistent across pages.
  Stop successfully only with that complete count. A short page before reaching
  the total, or more records than the reported total, is a failure.
- Without a total-count header, continue until a short or empty page. An exact
  page-size multiple requires another request to establish exhaustion.
- Missing or repeated sys_ids fail retrieval rather than returning an unverified
  or non-progressing result.
- Credential rejection, network failure, timeout, malformed responses, changing
  totals and incomplete results stop the run and block downstream processing.
- Return the complete records, count and fetch timestamp. An empty complete
  result is valid.
- After complete retrieval, move `INC08841255` to the front of the processing and
  initial display order. Keep every other fetched incident, in its existing
  relative order. This priority does not bypass the assignment group, active and
  opened-today query or COMM/job/log validation.
- If the priority incident is absent from the complete scoped results, display
  an explicit warning and process the remaining incidents normally.
- Attempt the priority incident first; if it fails, retain its error, skip it,
  and continue processing the other incidents.
- Read incident number and short description from ServiceNow's plain or
  `{ value, display_value }` fields using the existing field-reading behavior.

No task-table, 1099PRO, sibling-task or Self-Service date policy applies here.
