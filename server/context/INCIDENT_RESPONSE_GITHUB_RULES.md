# Incident Response: GitHub Agent

The application reads and validates this JSON policy for every incident reaching
GitHub Agent. Missing, disabled or invalid rules skip that incident with an
explicit error; there is no hardcoded-policy fallback.

```json
{
  "version": 2,
  "mode": "local-proc-jcl",
  "executionEnabled": true,
  "requiredReturnCode": "ABEND (S888)/(9080)",
  "procDirectory": "PROC",
  "procExtension": ".prc",
  "jclDirectory": "JCL",
  "jclExtension": ".jcl",
  "fallback": "log-header-job-name-only-when-step-name-empty",
  "multipleMatches": "earliest-source-step-per-member",
  "onIncidentError": "skip-incident-and-continue"
}
```

- Show this as the fourth box, after Log Analysis.
- Inspect only rows whose trimmed Return Code cell equals the required value.
  Ignore other codes, other ABENDs and matching text outside Return Code.
- Treat Step Name as the PROC member name and Proc Step as the failing statement
  name. Find a unique direct-child `<Step Name>.prc` inside PROC, using
  case-insensitive filename comparison.
- Only when Step Name is blank, require exactly one `%Job Name:` header in the
  selected log. Use that value, not the incident's job name, to find the unique
  `<Job Name>.jcl` inside JCL.
- A nonblank but missing PROC is an error, not permission to fall back to JCL.
- Require a nonblank, safe Proc Step and exactly one matching `//<Proc Step>`
  statement at the beginning of a source line. Match the complete label, not
  prefixes or comments; source-label comparison ignores case.
- Preserve the selected statement and every character through the end of the
  source file, including original line endings, for Code Modification.
- For multiple qualifying rows in the same source member, choose the earliest
  matching statement in source order so the one output covers all those steps.
  Produce separate selections for different members. A PROC/JCL filename
  collision is an explicit error.
- Read only PROC/JCL sources within the configured local codebase; reject unsafe
  member names, nonunique files, escaping junctions and missing/ambiguous steps.
- Record source path, source type, member name, source hash, first copied line,
  matching steps and policy hash. Pass selected content internally, not to the UI.
- Do not contact GitHub, create branches or commits, or alter original sources.
- Any error skips the current incident and immediately continues with the next
  incident through the end of the list.
