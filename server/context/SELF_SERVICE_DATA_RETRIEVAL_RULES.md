# Self-Service Hub: Data Retrieval Agent

This file is the executable source of truth for monthly task retrieval. The
backend reads and validates the JSON block below on every run (including retries).
Invalid or missing rules fail the run; there is no fallback to cached rules.
The current implementation supports exactly this policy. Changing the policy
requires updating its validation and tests, not merely editing explanatory text.

```json
{
  "version": 2,
  "schedule": {
    "enabled": false
  },
  "inputs": {
    "userList": "required-four-column-csv",
    "activeUsers": "active-employee-numbers-from-csv-and-tasks"
  },
  "selection": {
    "start": "2025-06-01",
    "end": "2026-08-15",
    "assignmentGroup": "FINMGD-REQUEST-R-USA",
    "application": "1099PRO",
    "state": "open",
    "applicationMatch": "task-or-parent-short-description",
    "includeSiblingTasks": true
  }
}
```

## Manual test date range

- Automatic Data Retrieval scheduling is disabled.
- Testing retrieval is hardcoded to November 1, 2026 through November 15, 2026
  (inclusive).
- Run Data Retrieval manually from the Self-Service Hub.
- The fixed test dates cannot be changed from the UI.

## Fetching and filtering

1. Use `SERVICENOW_TASK_URL` (`/api/now/table/task`) and server-side credentials.
2. Select catalog tasks (`sc_task`) and incident tasks (`incident_task`).
3. Filter task `opened_at` by the inclusive start and end dates, assignment group
   **FINMGD-REQUEST-R-USA**, and `active=true` (open at execution time).
4. Case-insensitively match **1099PRO** anywhere in the task's short description
   OR the parent incident/RITM's short description.
5. Also fetch sibling tasks linked to those matched parent IDs. Sibling tasks
   need not mention 1099PRO themselves, but must meet the same date, group and
   open-state filters. Retain directly matched tasks with no parent.
6. Deduplicate by ServiceNow sys_id and sort by newest opened date.
7. Page through ServiceNow results using the existing client. Respect
   `SERVICENOW_SEARCH_MAX_RECORDS`; truncated data must mark the agent **failed**,
   retain partial rows for inspection, and never enable a downstream handoff.
8. A successful empty task result is valid. API, credential,
   timeout, malformed-response, rule-loading and storage errors are failures.

## Required inputs and completion gate

- The scheduled job retrieves expanded task records automatically, then enters
  **awaiting-input** until a User List CSV is uploaded in Data Retrieval.
- The CSV must be UTF-8 with four logical headers (any order):
  **User Name**, **FULL NAME**, **Access**, **User ID**. Normalize headers using
  Unicode NFKC and the shared header normalizer, then remove spaces for comparison.
  Ignore casing, whitespace, punctuation and invisible formatting characters;
  `Username`, `USER_NAME` and `User Name` identify the same column. Do not apply
  this header normalization to user data or guess misspelled column meanings.
  Accept comma, semicolon or tab delimiters, Excel `sep=` hints, leading blank
  lines, CR/LF line endings and standard quoted fields. Ignore trailing empty
  columns only when their data cells are also empty. Reject malformed CSV, missing
  or duplicate normalized headers, unexpected named columns, uneven rows with
  missing fields or extra nonempty values, blank User Name values, non-CSV files, files
  above 25 MB, and more than 20,000 rows. Preserve all data as text (including
  leading zeroes), original row order and duplicate rows.
- CSV User Name identifiers containing encoded-query separators (caret, comma,
  CR or LF) are invalid. Do not silently drop such identifiers.
- Raw CSV values are stored unchanged. Trim only a temporary copy of User Name
  when building the active-user query.
- Active users: read `sys_user` with `active=true` and `employee_number` in the
  union of trimmed CSV User Name values and retrieved task Employee number values.
  Retrieve `sys_id,employee_number,user_name,name,active`, page and deduplicate by
  sys_id. Fail if the roster is truncated, inaccessible or invalid.
- This is a **scoped active-user list**, not all 1099PRO users or all company
  users. FINMGD support-group membership is not treated as application access.
- The source of active-user scope is an explicit assumption pending confirmation.
- Complete Data Retrieval only after tasks, CSV and active users are available.
  Then automatically start Reconciliation, loading its Markdown rules.
- Uploads are per current calendar-month period and may be supplied before due
  time. Replacing a CSV rebuilds the active-user snapshot and invalidates prior
  reconciliation. It reuses that period's task snapshot; it does not change the
  monthly task date/group/application policy.
- Data saved before policy version 2 is refreshed automatically once to obtain the
  expanded task fields. Original months outside the current period are retained.

## Task fields and duplicate labels

The generic `task` API does not expose catalog-task extension fields. After
selecting tasks, expand selected sys_ids from `sc_task` / `incident_task`, keeping
the original task selection. Missing expansion records are a failure.

For Requested for fields, prefer `u_requested_for`; fall back to
`request_item.requested_for` if the direct value is empty. Duplicate display labels
are qualified in the grid and exports so no value is overwritten.

| Output | ServiceNow source |
| --- | --- |
| Number | number |
| Active (Task) | active |
| State | state |
| Associated Release | **Unmapped: exact field not verified** |
| Requested for | u_requested_for / request_item.requested_for |
| Contact Center Employee | requested-for reference .u_contact_center_employee |
| Employee number | requested-for reference .employee_number |
| Location | requested-for reference .location |
| Country | requested-for reference .country |
| Assignment group | assignment_group |
| Pay Country | requested-for reference .pay_country |
| User ID | requested-for reference .user_name |
| Item | cat_item |
| Active (Item) | cat_item.active |
| Vendor Template ID | cat_item.u_vendor_template_id |
| Name | cat_item.name |
| Short description (Item) | cat_item.short_description |
| Active (Requested for) | requested-for reference .active |
| Title | requested-for reference .title |
| Short description (Task) | short_description |
| Assigned to | assigned_to |
| SD Validation Task | u_sd_validation_task |
| Closed | closed_at |
| Created | sys_created_on |
| Orch flow for Task | **Unmapped: exact field not verified** |
| Notification on Success | u_notification_on_success |
| Notification on Failure | u_notification_on_failure |
| Need Orchestration? | u_need_orchestration |
| Need Orchestration on ITEM | u_need_orchestration_on_item |
| Orchestration Result | u_orchestration_result1 |
| Last Updated | sys_updated_on |
| Updated by | sys_updated_by |
| Request | request |
| Opened by | opened_by |

ServiceNow denied dictionary access. The two unverified fields are intentionally
blank and explicitly warned about in the UI, not guessed. Other absent/blank
source values remain blank. Incident tasks may not have catalog-only fields.
Employee numbers remain raw until Reconciliation trims their edges.

## Persistence, failures and sequence

- Persist period, status, timestamps, fixed filters, rule-file SHA-256, errors and
  task results in `server/runtime/self-service-retrieval.json` using atomic writes.
  This contains operational data; restrict local file access and do not commit it.
- One API process owns the scheduler; do not run multiple instances against the
  same runtime file. An in-process lock prevents concurrent or duplicate runs.
- Completed months using the current input schema do not rerun after restart. A running record found on startup
  becomes failed (interrupted); retry it using freshly loaded rules.
- Failed due runs retry at most every 15 minutes automatically, or via Retry.
- Data Retrieval -> Reconciliation -> Decision -> ServiceNow is the required
  dependency order. Reconciliation performs cleaning only, according to
  `SELF_SERVICE_RECONCILIATION_RULES.md`, followed by proposed decisions using
  `SELF_SERVICE_DECISION_RULES.md`. ServiceNow Agent remains disabled.
- Retrieval and cleaning do not perform matching. Decision Agent matches the
  cleaned snapshots and exports proposals; no provisioning or ServiceNow writes
  are performed.






<!-- # Self-Service Hub: Data Retrieval Agent

This file is the executable source of truth for monthly task retrieval. The
backend reads and validates the JSON block below on every run (including retries).
Invalid or missing rules fail the run; there is no fallback to cached rules.
The current implementation supports exactly this policy. Changing the policy
requires updating its validation and tests, not merely editing explanatory text.

```json
{
  "version": 2,
  "schedule": {
    "businessDay": 4,
    "hour": 9,
    "minute": 0,
    "calendar": "monday-friday",
    "timeZone": "server-local"
  },
  "inputs": {
    "userList": "required-four-column-csv",
    "activeUsers": "active-employee-numbers-from-csv-and-tasks"
  },
  "selection": {
    "start": "previous-month-first-day",
    "end": "current-month-fourth-business-day",
    "assignmentGroup": "FINMGD-REQUEST-R-USA",
    "application": "1099PRO",
    "state": "open",
    "applicationMatch": "task-or-parent-short-description",
    "includeSiblingTasks": true
  }
}
```

## Scheduling and date range

- Run once per calendar month at 09:00 on its fourth business day.
- A business day is Monday through Friday. Public/company holidays are **not**
  excluded because no holiday calendar has been provided.
- Use the Express server's local time zone for scheduling and calendar dates.
  ServiceNow `gs.dateGenerate` interprets query boundaries in the service account's
  configured time zone; align it with the server for identical date boundaries.
- Start date: the 1st of the previous month at 00:00:00.
- End date: the fourth business day of the current month at 23:59:59 (inclusive).
  Only tasks available when the 09:00 run executes can be fetched; later arrivals
  that day are not included. No second daily sweep is performed.
- Example: November 2026 runs November 5 at 09:00, covering October 1-November 5.
- The backend must be running. If the scheduled time was missed, catch up once
  for the current month on startup/the next scheduler check. Do not silently
  replay previous months: open states cannot be reconstructed historically.
- Manual Run/Retry uses the same fixed policy and current-month period, and is
  allowed only after its due time. It cannot change dates, group or application.

## Fetching and filtering

1. Use `SERVICENOW_TASK_URL` (`/api/now/table/task`) and server-side credentials.
2. Select catalog tasks (`sc_task`) and incident tasks (`incident_task`).
3. Filter task `opened_at` by the inclusive start and end dates, assignment group
   **FINMGD-REQUEST-R-USA**, and `active=true` (open at execution time).
4. Case-insensitively match **1099PRO** anywhere in the task's short description
   OR the parent incident/RITM's short description.
5. Also fetch sibling tasks linked to those matched parent IDs. Sibling tasks
   need not mention 1099PRO themselves, but must meet the same date, group and
   open-state filters. Retain directly matched tasks with no parent.
6. Deduplicate by ServiceNow sys_id and sort by newest opened date.
7. Page through ServiceNow results using the existing client. Respect
   `SERVICENOW_SEARCH_MAX_RECORDS`; truncated data must mark the agent **failed**,
   retain partial rows for inspection, and never enable a downstream handoff.
8. A successful empty task result is valid. API, credential,
   timeout, malformed-response, rule-loading and storage errors are failures.

## Required inputs and completion gate

- The scheduled job retrieves expanded task records automatically, then enters
  **awaiting-input** until a User List CSV is uploaded in Data Retrieval.
- The CSV must be UTF-8 with four logical headers (any order):
  **User Name**, **FULL NAME**, **Access**, **User ID**. Normalize headers using
  Unicode NFKC and the shared header normalizer, then remove spaces for comparison.
  Ignore casing, whitespace, punctuation and invisible formatting characters;
  `Username`, `USER_NAME` and `User Name` identify the same column. Do not apply
  this header normalization to user data or guess misspelled column meanings.
  Accept comma, semicolon or tab delimiters, Excel `sep=` hints, leading blank
  lines, CR/LF line endings and standard quoted fields. Ignore trailing empty
  columns only when their data cells are also empty. Reject malformed CSV, missing
  or duplicate normalized headers, unexpected named columns, uneven rows with
  missing fields or extra nonempty values, blank User Name values, non-CSV files, files
  above 25 MB, and more than 20,000 rows. Preserve all data as text (including
  leading zeroes), original row order and duplicate rows.
- CSV User Name identifiers containing encoded-query separators (caret, comma,
  CR or LF) are invalid. Do not silently drop such identifiers.
- Raw CSV values are stored unchanged. Trim only a temporary copy of User Name
  when building the active-user query.
- Active users: read `sys_user` with `active=true` and `employee_number` in the
  union of trimmed CSV User Name values and retrieved task Employee number values.
  Retrieve `sys_id,employee_number,user_name,name,active`, page and deduplicate by
  sys_id. Fail if the roster is truncated, inaccessible or invalid.
- This is a **scoped active-user list**, not all 1099PRO users or all company
  users. FINMGD support-group membership is not treated as application access.
- The source of active-user scope is an explicit assumption pending confirmation.
- Complete Data Retrieval only after tasks, CSV and active users are available.
  Then automatically start Reconciliation, loading its Markdown rules.
- Uploads are per current calendar-month period and may be supplied before due
  time. Replacing a CSV rebuilds the active-user snapshot and invalidates prior
  reconciliation. It reuses that period's task snapshot; it does not change the
  monthly task date/group/application policy.
- Data saved before policy version 2 is refreshed automatically once to obtain the
  expanded task fields. Original months outside the current period are retained.

## Task fields and duplicate labels

The generic `task` API does not expose catalog-task extension fields. After
selecting tasks, expand selected sys_ids from `sc_task` / `incident_task`, keeping
the original task selection. Missing expansion records are a failure.

For Requested for fields, prefer `u_requested_for`; fall back to
`request_item.requested_for` if the direct value is empty. Duplicate display labels
are qualified in the grid and exports so no value is overwritten.

| Output | ServiceNow source |
| --- | --- |
| Number | number |
| Active (Task) | active |
| State | state |
| Associated Release | **Unmapped: exact field not verified** |
| Requested for | u_requested_for / request_item.requested_for |
| Contact Center Employee | requested-for reference .u_contact_center_employee |
| Employee number | requested-for reference .employee_number |
| Location | requested-for reference .location |
| Country | requested-for reference .country |
| Assignment group | assignment_group |
| Pay Country | requested-for reference .pay_country |
| User ID | requested-for reference .user_name |
| Item | cat_item |
| Active (Item) | cat_item.active |
| Vendor Template ID | cat_item.u_vendor_template_id |
| Name | cat_item.name |
| Short description (Item) | cat_item.short_description |
| Active (Requested for) | requested-for reference .active |
| Title | requested-for reference .title |
| Short description (Task) | short_description |
| Assigned to | assigned_to |
| SD Validation Task | u_sd_validation_task |
| Closed | closed_at |
| Created | sys_created_on |
| Orch flow for Task | **Unmapped: exact field not verified** |
| Notification on Success | u_notification_on_success |
| Notification on Failure | u_notification_on_failure |
| Need Orchestration? | u_need_orchestration |
| Need Orchestration on ITEM | u_need_orchestration_on_item |
| Orchestration Result | u_orchestration_result1 |
| Last Updated | sys_updated_on |
| Updated by | sys_updated_by |
| Request | request |
| Opened by | opened_by |

ServiceNow denied dictionary access. The two unverified fields are intentionally
blank and explicitly warned about in the UI, not guessed. Other absent/blank
source values remain blank. Incident tasks may not have catalog-only fields.
Employee numbers remain raw until Reconciliation trims their edges.

## Persistence, failures and sequence

- Persist period, status, timestamps, fixed filters, rule-file SHA-256, errors and
  task results in `server/runtime/self-service-retrieval.json` using atomic writes.
  This contains operational data; restrict local file access and do not commit it.
- One API process owns the scheduler; do not run multiple instances against the
  same runtime file. An in-process lock prevents concurrent or duplicate runs.
- Completed months using the current input schema do not rerun after restart. A running record found on startup
  becomes failed (interrupted); retry it using freshly loaded rules.
- Failed due runs retry at most every 15 minutes automatically, or via Retry.
- Data Retrieval -> Reconciliation -> Decision -> ServiceNow is the required
  dependency order. Reconciliation performs cleaning only, according to
  `SELF_SERVICE_RECONCILIATION_RULES.md`, followed by proposed decisions using
  `SELF_SERVICE_DECISION_RULES.md`. ServiceNow Agent remains disabled.
- Retrieval and cleaning do not perform matching. Decision Agent matches the
  cleaned snapshots and exports proposals; no provisioning or ServiceNow writes
  are performed. -->
