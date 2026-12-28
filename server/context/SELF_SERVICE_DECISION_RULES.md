# Self-Service Hub: Decision Agent

The backend reads and validates this JSON policy on every Decision Agent run or
retry. Missing or unsupported rules fail this stage without failing completed
Reconciliation. The rule-file SHA-256 is recorded with each result.

```json
{
  "version": 1,
  "mode": "propose-only",
  "taskIdentifier": "employee_number",
  "accessIdentifier": "user_name",
  "activeUserIdentifier": "employee_number",
  "comparison": "trim-case-insensitive-text",
  "notFoundComment": "User not found in the access list.",
  "inactiveEvidence": "absent-from-complete-active-snapshot",
  "preserveAccessRows": true,
  "serviceNowWrites": false
}
```

## Inputs and sequence

1. Wait for this period's Data Retrieval and Reconciliation to complete, using the
   currently uploaded monthly CSV. Do not use partial/truncated or superseded data.
2. Read the three cleaned snapshots: ServiceNow tasks, monthly access list
   (uploaded user list), and scoped organizational active-user list.
3. Process only users represented by a retrieved task, not everyone in the CSV.
4. Compare task **Employee number** to access-list **User Name** and active-user
   **Employee number**. Trim edges and compare case-insensitively as strings.
   Preserve leading zeroes, internal spaces and punctuation; never coerce numbers,
   guess names or match on FULL NAME / User ID. Keep output values unchanged.
5. Run automatically after successful Reconciliation. Existing cleaned periods
   can use Run Decision Agent; failed decisions can be retried independently.

## Case 1: User Not Found in Access List

- No monthly access-list User Name matches the task Employee number.
- Propose closing the request with this exact comment:
  **User not found in the access list.**
- No access removal action is required.
- Export `Self_Service_User_Not_Found.xlsx`, with one sheet:
  **Not Found in Access List**.
- Include only Employee number and Requested for.
- Include each task once even if the same employee has several tasks.

## User Found in Access List: second Excel file

Export `Self_Service_Found_Users.xlsx` with exactly two sheets, in this order:

1. **Inactive Users**: User Found in Access List and Inactive in the Organization.
   An employee absent from the complete scoped active-user snapshot is classified
   as **inferred inactive**, not HR-confirmed inactive. Prepare the user list only;
   this rule does not authorize removal or request closure.
2. **Active Users Access Removal**: User Found in Access List and Active in the
   Organization. The employee is present in the active-user snapshot. Identify
   the Access value exactly as supplied in each matching monthly access-list row
   for proposed removal; never invent or infer an entitlement from prose.

Both sheets include **User Name, Full Name, Access, User ID** first, followed by
the important task fields above, Organization Status, Status Basis, Proposed
Action, Closure Comment, Access Removal Required and Review Note.

Within each Found-user sheet, consecutive rows with the same User Name, Task
Number and Request are grouped in Excel by vertically merging those three cells.
Distinct access entries remain on separate rows so no entitlement is discarded.

Preserve all matching access rows, duplicates and task associations: one output
row per task/access-row match. Multiple access entries require confirmation of
which entitlement the request targets, clearly flagged in Review Note. Do not
silently pick the first access entry or discard others. Summary counts represent
tasks per case, not expanded access-row counts.

## Safety and completeness

- The active-user dataset is scoped to employee numbers in the CSV/tasks.
  Absence is an inference from this snapshot, not proof of employment termination.
  Confirm organizational status before any real access changes.
- A blank task Employee number goes to the UI's **Needs Review** view, not Case 1.
  Never recommend closure or removal without an identifier.
- If an active matched user has a blank Access value, place that task and all its
  access rows in Needs Review rather than invent a removal target.
- Missing access-list User Name, invalid active-user status or missing active-user
  Employee number fail the decision stage explicitly.
- Needs Review is displayed separately, not silently discarded or placed into an
  actionable workbook. Its count and rows are visible beside the two downloads.
- Persist results, summary, timestamps, policy hash and source reconciliation
  identity. Replacing the CSV or rerunning Reconciliation invalidates decisions.
  Interrupted decisions become failed on restart. Exports require current,
  successfully completed decisions.
- Empty results still export all required headers and the exact sheet structure.
  Exports include all rows, independently of UI filters. Identifiers and uploaded
  strings remain text cells, never executable formulas.
- **Do not close tasks/requests, update ServiceNow, revoke access, call provisioning
  APIs or run the ServiceNow Agent.** These files contain proposed actions only.
- Runtime files contain operational/user data; keep them gitignored and restrict
  filesystem access.
