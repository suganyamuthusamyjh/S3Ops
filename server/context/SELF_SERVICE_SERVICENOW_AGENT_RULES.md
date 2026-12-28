# Self-Service Hub: ServiceNow Agent

This file controls what the ServiceNow Agent does in ServiceNow (production).
The backend reads and validates the JSON policy below **every time the
Self-Service Hub status loads and every time you act**, so edits take effect
without a restart. The rule-file SHA-256 is recorded with each incident. Everything
outside the JSON block is documentation. If a rule is missing or invalid the
agent shows the error and refuses to run.

```json
{
  "version": 2,
  "writesEnabled": true,
  "assignment": {
    "group": "US-FINMGD-SUPPORT-IPR-USA",
    "user": "sethian"
  },
  "incident": {
    "descriptionLimit": 4000,
    "completionStates": ["6", "7"],
    "requestedBy": "svcSNOWUSAutomation",
    "requestedFor": "sethian",
    "category": "Authentication Access",
    "subcategory": "Business Application",
    "extraFields": {}
  },
  "notFound": {
    "enabled": true,
    "requireIncidentCompletion": false,
    "incident": {
      "shortDescription": "Access review: {{count}} task(s) for users not found in the access list",
      "description": "Users below were NOT found in the monthly access list.\nTasks: {{count}}\n\n{{entries}}"
    },
    "entryLine": "{{task_number}} | Request {{request}} | {{parent}} | Employee {{employee_number}} | {{requested_for}} | State {{task_state}}",
    "closeState": "3",
    "closeComment": "User not found in the access list."
  },
  "found": {
    "enabled": true,
    "incident": {
      "shortDescription": "Access review: {{inactive_count}} inactive and {{active_count}} active user task(s) found in the access list",
      "description": "USERS FOUND IN THE ACCESS LIST AND INACTIVE IN THE ORGANIZATION ({{inactive_count}} task(s)):\n{{inactive_entries}}\n\nUSERS FOUND IN THE ACCESS LIST AND ACTIVE IN THE ORGANIZATION - ACCESS REMOVAL REQUIRED ({{active_count}} task(s)):\n{{active_entries}}"
    },
    "inactiveLine": "{{task_number}} | Request {{request}} | {{user_name}} | {{full_name}} | Access: {{access}} | User ID: {{user_id}} | {{organization_status}} | {{proposed_action}} | {{review_note}}",
    "activeLine": "{{task_number}} | Request {{request}} | {{user_name}} | {{full_name}} | Access: {{access}} | User ID: {{user_id}} | {{organization_status}} | {{proposed_action}} | {{review_note}}",
    "closeState": "3",
    "closeComment": "Access review completed in incident {{incident_number}}."
  }
}
```

## Flow

1. **Case 1 closes automatically.** Tasks for users not found in the access list
   are closed by S3OPS Agent without an incident or human verification. The hub
   shows the result for every task.
2. **Create one Found-users incident.** Cases 2 and 3 use one incident containing
   every inactive and active found-user task. The user clicks one button to create
   it; the incident is assigned to `assignment.group` / `assignment.user`.
3. **Track and close automatically.** The backend checks that incident every five
   seconds. It counts as completed when its state is in `completionStates`
   (`6` Resolved, `7` Closed).
4. **Close related tasks automatically.** Once the incident is completed, S3OPS
   Agent closes the task snapshot taken when the incident was created. It skips
   tasks already closed and records the result for every task.

## Settings

- **`writesEnabled`**: master switch. `false` leaves the hub as a preview.
- **`assignment`**: assignment group (exact `name` in `sys_user_group`) and user
  (exact `user_name` in `sys_user`). Each must match exactly one record.
- **`incident.descriptionLimit`**: maximum characters in the incident description
  (ServiceNow's default is 4000). Longer text is cut in the description and the
  complete text is written to the work notes.
- **`incident.completionStates`**: incident `state` values that count as completed.
- **`incident.requestedBy` / `requestedFor`**: exact ServiceNow usernames
  resolved to reference `sys_id` values before creation.
- **`incident.category` / `subcategory`**: exact values sent to the incident fields.
- **`incident.extraFields`**: extra fixed incident fields, for example
  `{ "category": "Software", "caller_id": "<sys_id>" }`, if your instance requires them.
- **`notFound.requireIncidentCompletion`**: retained for policy compatibility;
  Case 1 is always closed automatically without an incident.
- **`closeState`**: task state set on closing (`3` Closed Complete, `4` Closed
  Incomplete, `7` Closed Skipped).
- **`enabled`** on `notFound` / `found`: turn a whole case off.

## Placeholders

Use `{{name}}` in the text fields. Unknown placeholders fail validation.

- Task fields: `task_number`, `request`, `parent`, `employee_number`, `requested_for`,
  `task_short_description`, `assignment_group`, `assigned_to`, `task_state`, `created`.
- Found lines also accept: `user_name`, `full_name`, `access`, `user_id`,
  `organization_status`, `status_basis`, `proposed_action`, `review_note`.
- Incident text: `count`, `entries` (Case 1); `inactive_count`, `active_count`,
  `inactive_entries`, `active_entries` (Cases 2 and 3).
- `closeComment`: `incident_number`.

## Safety behavior (fixed in code)

- Case 1 has no incident or approval step. One explicit incident-creation click is
  required for the combined Found-users case.
- Only one incident can be created per case and period. Closing results are saved per
  task, so re-running never repeats completed closures.
- Blank-Employee-number and missing-Access tasks stay in Needs Review and are never
  included.
- Absence from the active-user snapshot means *inferred* inactive, not HR-confirmed.
