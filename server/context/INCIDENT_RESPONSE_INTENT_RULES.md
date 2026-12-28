# Incident Response: Intent Agent

Policy extracted from the current implementation. Runtime loading is not wired;
see [Workflow Rules](./INCIDENT_RESPONSE_WORKFLOW_RULES.md).

```json
{
  "version": 1,
  "sourceField": "short_description",
  "selection": {
    "contains": "COMM",
    "caseSensitive": false,
    "matchType": "substring"
  },
  "jobName": {
    "label": "Job Name:",
    "labelCaseSensitive": false,
    "requiredFieldCount": 1,
    "value": "first-non-whitespace-token-after-label",
    "preserveCase": true,
    "preserveDollarSign": true
  },
  "onInvalidJobName": "skip-incident-and-continue"
}
```

## Selection and extraction

1. Use only the incident short description for COMM selection and job extraction.
   Do not infer the job from an incident description, another incident or filenames.
2. Exclude incidents without a case-insensitive COMM substring. No word boundary
   or separate Application Name field is required.
3. For each selected incident, require exactly one Job Name label. The current
   label matcher is `\bJob\s+Name\s*:` with case-insensitive matching.
4. Trim the text immediately after that label and take its first
   whitespace-delimited token. Do not uppercase, remove `$`, or otherwise rewrite
   the job name.
5. A missing, repeated or unsafe job name skips only that incident and records its
   error. Continue extracting other jobs and analyze valid selections normally.
   Report the Intent stage as completed with errors if any incidents were skipped.

Example:

```text
source: Life Commission System (LCS)-USA-PROD Job Name: PWGW0$02 FAILED Generation Number: 293 Application Name: COMM on CA WLA
```

The job name is exactly `PWGW0$02`.

## Folder-name safety

- Reject empty job names, control/whitespace characters, `<`, `>`, `:`, `"`, `/`,
  `\`, `|`, `?`, `*`, any `..` sequence, and trailing dots/spaces.
- Reject Windows reserved device names, including CON, PRN, AUX, NUL, COM1-COM9
  and LPT1-LPT9, including names with filename extensions.
- Never interpret the extracted token as an absolute path, an encoded query,
  executable code or a shell command.
- Mark valid jobs selected for Log Analysis; preserve their incident association.
