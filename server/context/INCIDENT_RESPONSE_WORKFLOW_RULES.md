# Incident Response: Workflow Rules

These files describe the current Incident Response implementation, separated by
agent. GitHub Agent and Code Modification Agent read and validate their Markdown
JSON policies for every eligible incident and record policy hashes. The other
files describe orchestration/intake/log behavior or unimplemented agents; they
are not runtime-loaded policies. Changing prose alone does not change behavior.

```json
{
  "version": 1,
  "trigger": "when-incident-response-opens",
  "schedule": "none",
  "concurrency": "reuse-in-flight-run",
  "stateStorage": "server-memory",
  "onFatalError": "stop-entire-run",
  "onIncidentError": "skip-incident-and-continue",
  "agents": [
    { "name": "Input", "rules": "INCIDENT_RESPONSE_INPUT_RULES.md" },
    { "name": "Intent Agent", "rules": "INCIDENT_RESPONSE_INTENT_RULES.md" },
    { "name": "Log Analysis Agent", "rules": "INCIDENT_RESPONSE_LOG_ANALYSIS_RULES.md" },
    { "name": "GitHub Agent", "rules": "INCIDENT_RESPONSE_GITHUB_RULES.md" },
    { "name": "Code Modification Agent", "rules": "INCIDENT_RESPONSE_CODE_MODIFICATION_RULES.md" },
    { "name": "Communication Agent", "rules": "INCIDENT_RESPONSE_COMMUNICATION_RULES.md" },
    { "name": "SNOW Agent", "rules": "INCIDENT_RESPONSE_SNOW_RULES.md" }
  ]
}
```

## Execution and state

- Start when the user enters Incident Response, including direct hash navigation.
  Do not start on server startup or from a status request. A manual retry is
  available after failure.
- `POST /api/incident-response/run` starts processing. Overlapping requests share
  the current in-flight run; they do not start parallel executions.
- `GET /api/incident-response/workflow` only reports inputs, agent status and
  current-run results. Responses are not cacheable.
- Keep a chronological per-incident `processExplanation` for Log Analysis,
  GitHub and Code Modification decisions. Include selected log/time, exact ABEND
  evidence, restart boundary/source, changed and retained GDG decisions, output
  result and stop/skip/continue reason. Expose metadata only, never raw log or
  PROC/JCL content.
- Fetch the complete active input list opened on the current ServiceNow date
  first. Then process each incident end-to-end:
  Intent -> Log Analysis -> GitHub source lookup -> Code Modification output.
  Complete or skip that incident before starting the next. Do not batch all
  intents/logs ahead of source lookup.
- For this POC, fetch and display all scoped incidents but attempt `INC08841255`
  first through all eligible stages. Continue with the remaining
  incidents, preserving their relative order, including after a priority-incident
  error. A missing priority incident produces a visible warning, not a narrower
  query or an invented record.
- Keep run ID, status, timestamps, stage statuses, errors and incident outcomes
  in server memory. Results do not survive a process restart.
- The UI polls while a run is running, displays request failures explicitly, and
  cancels its polling when the view is left. Leaving the view does not cancel
  the server-side run.
- A fresh entry after completion starts a new run. Development-mode React
  StrictMode must not cause duplicate automatic submissions.

## Outcomes and failures

- `skipped`: short description does not contain COMM.
- `running`: the incident is currently in the agent shown by `currentAgent`.
- `override-created`: the incident's required override JCL files were created or
  identical existing files reused. Outputs are prepared, not executed or deployed.
- `not-sql`: valid log table without the exact marker; stop this incident only.
- Incident `failed`: an intent, filesystem, log-format, source selection, policy,
  output conflict/write or unexpected processing failure. Display the incident
  as skipped due to an error, retain its error and `failedAgent`, and immediately
  attempt the next incident until the end of the list.
- When one or more incidents fail, mark the run and affected stages
  `completed-with-errors`, not a clean success. Successful incidents can still
  produce overrides. If all incidents fail, retain all errors and report
  `completed-with-errors`, not success.
- A stage without any eligible incidents reports `not-applicable`, displayed as
  No eligible incidents. Communication and SNOW Agents remain unimplemented.
- `unprocessed` is reserved for remaining work after a workflow-level failure.
  An error processing an individual incident must not leave later incidents
  unprocessed.
- A fatal workflow-level error, such as failure to retrieve the incident list,
  still stops the run, marks the failing stage and blocks downstream processing.
  Do not silently drop errors or convert them into non-SQL results.
- Retrieval must be complete before processing any incident. A successful
  empty retrieval or a run without COMM matches is valid.
- GitHub Agent reads only local PROC/JCL source files. Code Modification creates
  files only inside Override Library. Original PROC/JCL files and logs remain
  unchanged. No generated JCL is run or deployed; no ServiceNow record is changed.
- The UI shows this explanation as an expandable incident detail after the
  results grid. It explains what happened after Log Analysis without duplicating
  or reimplementing transformation logic in React.
- Missing/invalid Markdown policies are incident errors, not permission to use
  a cached policy or stop processing the remaining incidents.

## Agent policies

1. [Input](./INCIDENT_RESPONSE_INPUT_RULES.md)
2. [Intent Agent](./INCIDENT_RESPONSE_INTENT_RULES.md)
3. [Log Analysis Agent](./INCIDENT_RESPONSE_LOG_ANALYSIS_RULES.md)
4. [GitHub Agent](./INCIDENT_RESPONSE_GITHUB_RULES.md)
5. [Code Modification Agent](./INCIDENT_RESPONSE_CODE_MODIFICATION_RULES.md)
6. [Communication Agent](./INCIDENT_RESPONSE_COMMUNICATION_RULES.md)
7. [SNOW Agent](./INCIDENT_RESPONSE_SNOW_RULES.md)

The separate Self-Service manual-test policy copy is in
[Self-Service Data Retrieval POC Rules](./SELF_SERVICE_DATA_RETRIEVAL_POC_RULES.md).
Incident Response does not use Self-Service task selection or its date range.
