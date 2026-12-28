# Self-Service Hub: Separate Data Retrieval POC Policy

This is a separated copy of the active manual-test policy from
[Self-Service Data Retrieval Rules](./SELF_SERVICE_DATA_RETRIEVAL_RULES.md).
The original file has not been edited or had content removed. Existing code has
not been changed, so startup still loads the original file, not this copy.

The JSON below preserves the current source values exactly. Its structure and
values are compatible with the existing Data Retrieval policy validator. This
file is not an Incident Response policy.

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

## Separated manual-test behavior

- Automatic Data Retrieval scheduling is disabled.
- Trigger retrieval manually from the Self-Service Hub.
- Use the fixed inclusive date range in the JSON above; the UI cannot override it.
- Retain the same assignment group, application matching, open-state filter,
  sibling-task inclusion and required CSV/active-user inputs.
- The remaining retrieval, field-mapping, input-validation, persistence and
  downstream-stage rules remain documented in the unchanged original file.
- Do not activate the historical monthly schedule retained in the original
  file's commented section.

## Date discrepancy requiring confirmation

The current original file's Manual test date range prose says
November 1, 2026 through November 15, 2026. Its active JSON instead says
August 1, 2026 through August 15, 2026, and the current code validator requires
those August values.

This copy does not resolve that conflict or substitute a new business date range.
Its JSON deliberately preserves the current runtime-compatible policy rather
than guessing which prose or earlier request should replace it.

## Activation boundary

Switching the running Self-Service workflow to this file requires changing its
configured rules-file path in code. Removing the copied material from the original
would also change an existing Markdown file. Neither action has been performed
under the instruction to leave existing code and Markdown unchanged.
