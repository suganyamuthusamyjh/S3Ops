# Bruno Collection: ServiceNow RCA API

This collection helps you fetch ServiceNow incident data in the exact field set your RCA app needs.

## Files
- `ServiceNow/01 Get Incidents (RCA Fields).bru`
- `ServiceNow/02 Get Incident By Number.bru`
- `environments/local.bru`

## Setup
1. Open Bruno.
2. Open folder: `c:\MySpace\RCA\bruno\servicenow-api`.
3. Select environment: `local`.
4. Edit `environments/local.bru` with your instance URL and credentials.

## Notes
- Uses Basic Auth for quick testing.
- `sysparm_display_value=true` returns readable reference values.
- `sysparm_exclude_reference_link=true` removes reference links for cleaner JSON.

## Optional query improvements
To fetch only high-quality resolved records for RCA, change `sysparm_query` to:

`incident_state=7^close_notesISNOTEMPTY^ORu_root_causeISNOTEMPTY^ORDERBYDESCsys_updated_on`
