# Incident Response: Code Modification Agent

The application reads and validates this JSON policy for every incident reaching
Code Modification Agent. Invalid or unavailable rules skip the affected incident.

```json
{
  "version": 5,
  "executionEnabled": true,
  "requiredReturnCode": "ABEND (S888)/(9080)",
  "outputDirectory": "Override Library",
  "outputExtension": ".jcl",
  "copyThrough": "end-of-source-file",
  "assembly": {
    "jobPreamble": "copy-through-before-proc-invocation",
    "inlinedTail": "failing-step-through-source-eof",
    "parameters": "resolve-proc-defaults-then-job-invocation",
    "outputName": "log-header-job-name"
  },
  "replacement": {
    "search": "(+1)",
    "value": "(0)",
    "mode": "restart-provenance-disposition",
    "operands": ["DSN", "DSNAME", "INDSN", "OUTDSN"],
    "newOutput": "keep-plus-one",
    "unknownRole": "retain-and-report",
    "restartBoundary": "earliest-failing-step"
  },
  "existingOutput": "reuse-identical-otherwise-error",
  "onIncidentError": "skip-incident-and-continue"
}
```

- Show this as the fifth box, after successful source selection by GitHub Agent.
- Write only selections backed by the exact required ABEND Return Code.
- Create `<codebase>\Override Library\<LOG_HEADER_JOB_NAME>.jcl`.
- Resolve the unique job JCL from the log-header Job Name. For a PROC-backed
  incident, copy the original JOB card and the complete active/control preamble
  through the line immediately before the matching PROC invocation.
- Do not retain or submit the original PROC `EXEC`; that would run the complete
  procedure. Append the adjusted PROC content from the failed statement through
  EOF as inline JCL steps beneath the copied job preamble.
- For the matching PROC invocation, apply PROC declaration defaults first and
  invocation overrides second. Substitute resolved symbolic parameters in the
  copied tail. Carry execution keywords such as `DPRTY` onto eligible inline
  EXEC steps unless the step has a stronger local value.
- Unresolved symbols, duplicate/ambiguous invocations, missing JOB cards and
  parameter syntax that cannot be preserved safely are incident errors. Never
  silently discard an invocation parameter.
- In the blank-Step-Name JCL branch, copy the job preamble and the JCL from the
  failed step to EOF without inventing a PROC invocation.
- Analyze the complete selected PROC/JCL and use the earliest failing Proc Step
  as the restart boundary. Match producer and consumer references by normalized
  full GDG base name.
- A dataset operand is an output/new producer only when the active JCL
  disposition or OUTDSN role establishes that behavior. A `(+1)` produced before
  the failed step and consumed later as an input (`SHR`, `OLD`, `MOD`, INDSN) is
  the existing generation for restart and changes to `(0)`.
- Keep `(+1)` unchanged when a new output is created at or after the restart
  boundary and for consumers of that new output. Later step outputs must not be
  changed merely because they occur after the failed step.
- If the role or preceding producer is not proven, retain `(+1)` and report it
  for review rather than guessing catalog state or business meaning. This
  transformation does not change DISP.
- Preserve `(+2)`, `(+10)`, `(0)`, negative offsets, PDS member references,
  unrelated parameters, quoted program text, comments and in-stream data.
  Preserve source line endings and continuation/sequence column positions.
- Dataset references must fit within one physical operand record. Unsupported
  quoted operands or in-stream data declarations spanning records, or malformed
  explicit data delimiters, fail the incident for review rather than risking an
  incorrect override.
- Inspect all intended outputs before writing. Reuse an existing regular file
  only if its content is identical. If content differs, skip the incident with
  an explicit conflict and do not overwrite any existing output.
- Create new files exclusively so concurrent writers cannot overwrite an output.
  On a write failure, remove only the new files created for that incident; report
  any cleanup failure explicitly. Never remove previously existing files.
- Reject output paths or junctions that escape the configured codebase. Do not
  change files in PROC, JCL or Logs, and do not run or deploy generated JCL.
- Report each created/reused output path, job name, job/JCL source, invocation
  line, resolved parameter count, carried execution keywords, changed prior-GDG
  consumers, retained new/ambiguous references and policy hash in the incident
  results. Do not expose generated or original source content through the UI.
- An error skips only that incident and continues with the next, through the end
  of the list. Communication and SNOW Agents remain unimplemented; no messages or
  ServiceNow writes are performed.
