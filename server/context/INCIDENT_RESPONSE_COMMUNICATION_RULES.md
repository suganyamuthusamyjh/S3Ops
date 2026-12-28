# Incident Response: Communication Agent

Current phase boundary; no communication business logic has been supplied.
Runtime loading is not wired; see
[Workflow Rules](./INCIDENT_RESPONSE_WORKFLOW_RULES.md).

```json
{
  "version": 1,
  "executionEnabled": false,
  "status": "not-implemented",
  "sendMessages": false
}
```

- Show this as the sixth box with Awaiting implementation status.
- Do not send email, chat messages, notifications or incident comments.
- Do not invent recipients, templates, communication channels or approval rules.
- Displaying workflow results and the specified non-SQL message is UI reporting,
  not execution of this agent.
- Communication behavior awaits subsequent user instructions.
