# Incident Response: Log Analysis Agent

Policy extracted from the current implementation. Runtime loading is not wired;
see [Workflow Rules](./INCIDENT_RESPONSE_WORKFLOW_RULES.md).

```json
{
  "version": 1,
  "jobDirectory": "<logsPath>\\<jobName>",
  "fileSelection": {
    "scope": "direct-child-regular-files",
    "extension": ".txt",
    "extensionCaseSensitive": false,
    "newestBy": "modification-time",
    "onNewestTimestampTie": "skip-incident-and-continue"
  },
  "match": {
    "table": "Job Step Stats",
    "column": "Return Code",
    "comparison": "exact-trimmed-cell",
    "value": "ABEND (S888)/(9080)"
  },
  "onMatch": "github-source-lookup",
  "onValidNonmatch": "stop-this-incident",
  "nonmatchMessage": "This incident is not related to SQL Exception error. Please look into it.",
  "onInvalidInput": "skip-incident-and-continue"
}
```

## Locate the log

- Resolve the configured log root and the selected job directory using real paths.
  The resolved job directory must remain inside that root.
- Inspect only direct-child regular TXT files, not nested directories or
  symbolic-link file entries. Extension comparison ignores case.
- Resolve each candidate's real path and require it to remain inside the job
  directory. A directory junction must not redirect reads outside the log root.
- Select the single file with the largest filesystem modification timestamp.
  Filenames, job generation numbers and dates printed inside logs do not determine
  recency.
- If two or more files share the newest modification timestamp, fail explicitly;
  do not break the tie by filename.
- Missing directories, no eligible files, metadata failures and unreadable files
  skip only the affected incident. Record the error and continue with the next
  selected incident. Do not silently use an older file.
- Read the selected file as UTF-8 without changing it.

## Parse Return Code

- Support CR, LF and CRLF line separators. Remove one leading `%` from each
  physical line before interpreting columns.
- Recognize the fixed-width table header beginning with Step Name, Proc Step,
  Return Code and Sequence.
- Locate Proc Step, Return Code, Sequence and Bytes Read positions from that
  header. Derive Return Code cell boundaries from Return Code through the
  character before Sequence, not by searching arbitrary text.
- Within the table, trim the Return Code cell and require a nonempty value.
  Require the Sequence cell, bounded by Sequence and Bytes Read, to be numeric.
- Blank or dashed separator lines end the current table. Repeated headers can
  start subsequent tables. Collect matches from readable table rows.
- Missing/invalid headers, unreadable table rows, or no readable rows are
  log-format errors. Skip the affected incident and record the error; these are
  not evidence that the incident is unrelated to SQL.
- Match exactly `ABEND (S888)/(9080)` in the Return Code cell. The comparison is
  case-sensitive. Either code alone, different codes, suffixes or a mention
  elsewhere in the log do not qualify.
- Analyze only the newest selected file. A matching marker in an older file
  cannot qualify an incident whose newest file has no match.

## Routing and evidence

- On a match, record the selected real file path, modification timestamp, exact
  Return Code and all matching step names, procedure steps, physical line numbers
  and row text. Attach the configured local codebase path for GitHub handoff.
- Pass qualifying rows to GitHub Agent for PROC/JCL source lookup and then to
  Code Modification for Override Library output. Log Analysis itself does not
  modify source files.
- If the parsed file is valid but has no matching Return Code, stop only this
  incident, display the exact configured nonmatch message, and continue with the
  next selected incident.
- Missing data, ambiguity, I/O/parse errors and unexpected processing errors skip
  only the affected incident. Retain its error and all earlier outcomes, then
  try the next incident. Report completed with errors rather than a clean
  success; do not mark later incidents unprocessed because of an incident error.
- This marker is a routing criterion, not a confirmed SQL root-cause diagnosis.
- Never close or update a ServiceNow incident as a consequence of either outcome.
