# Self-Service Hub: Reconciliation Agent

The backend reads and validates this executable JSON policy on every
reconciliation run or retry. Missing/invalid rules fail Reconciliation without
claiming a Data Retrieval failure.

```json
{
  "version": 1,
  "mode": "clean-only",
  "csvIdentifier": "user_name",
  "taskIdentifier": "employee_number",
  "activeUserIdentifier": "employee_number",
  "operation": "trim-edges",
  "preserveCase": true,
  "preserveDuplicates": true,
  "lookup": false
}
```

## Sequence and inputs

1. Wait until the current period's Data Retrieval completes with all three raw
   inputs: ServiceNow tasks, uploaded User List CSV, and scoped active users.
2. Never process partial/truncated task or active-user data.
3. Use snapshots from that completed Data Retrieval; do not make new ServiceNow
   requests during cleaning. Record the reconciliation rule-file SHA-256.

## Cleaning only

- Create new copies; do not mutate the raw input snapshots.
- Uploaded user list: trim leading/trailing whitespace from **User Name**.
- ServiceNow tasks: trim leading/trailing whitespace from **Employee number**.
- Active users: trim leading/trailing whitespace from **Employee number**.
- Use string trimming; retain leading zeroes, case, punctuation, internal spaces,
  duplicates, row order and blank task employee numbers.
- Keep FULL NAME, Access, User ID and all other fields unchanged.
- Preserve empty/missing task-source values as blank. The two unmapped task fields
  (Associated Release, Orch flow for Task) remain blank with an explicit warning.
- Count identifiers whose edges changed for the UI.
- **Do not run VLOOKUP, join, compare access, merge the three datasets, remove
  users, or create decisions.** Matching belongs to the subsequent Decision Agent.

## Three views and three independent exports

1. **Active user list**: Employee number, User Name, FULL NAME, ServiceNow User ID,
   Active. Scope is active `sys_user` rows whose employee number matches a CSV
   User Name or a retrieved task Employee number, not a full application roster.
2. **Uploaded user list**: User Name, FULL NAME, Access, User ID.
3. **ServiceNow tasks**: all task columns in the Data Retrieval field mapping,
   with repeated Active / Short description labels qualified by their source.

Each view supports the existing search, sort and per-column filtering. Each
export is a separate `.xlsx` file with one sheet and exactly the same columns and
rows as that complete cleaned dataset (UI filters do not restrict export).
Use text cells for identifiers and CSV content, never formulas; no macros.
Empty active-user or task datasets still export their headers.

## Persistence and dependency gates

- Persist cleaned datasets, timestamps, state, change count and policy hash in
  the period's workflow state. A CSV replacement invalidates prior cleaning,
  refreshes the scoped active users and reruns Reconciliation. Rerunning cleaning
  invalidates previous Decision Agent results.
- An error leaves Reconciliation failed with an explicit message and Retry.
  Raw retrieval data remains available and Decision/ServiceNow remain blocked.
- Interrupted cleaning becomes failed on startup. Successful cleaning then runs
  Decision Agent with `SELF_SERVICE_DECISION_RULES.md`. A Decision failure does
  not mark successful cleaning as failed. ServiceNow Agent remains disabled.
- Runtime files contain operational/user data: keep them gitignored and restrict
  local access. Reconciliation does not expose credentials or write to ServiceNow.
