# S3OPS Workbench

A React (Vite) S3OPS command center with a 29-workbench catalog and an Express backend. **Ticket Intelligence Hub**, **Self-Service Hub**, **Incident Response**, **Incident Resolution**, and **Incident RCA** are enabled. The other 24 workbenches are shown as "Work in progress". Dashboard metrics show **N/A** until a data source is connected; the Jira Stories tile displays a board count when Jira is configured and enabled.

## test

## Setup
Requires Node.js 21.7 or newer and Python 3.9 or newer. The Jira backend uses
Python's standard library and does not need additional packages.

```shell
npm install
copy .env.example .env   # then fill in the ServiceNow credentials
py -m venv RCA\backend\.venv
RCA\backend\.venv\Scripts\python.exe -m pip install -r RCA\backend\requirements.txt
npm run dev              # Express API + RCA FastAPI sidecar + Vite web app
```

Open `http://127.0.0.1:5173`. Vite proxies `/api` to the Express server.

Production:

```shell
npm run build
npm start                # serves dist/ and /api on http://127.0.0.1:3001
```

Tests: `npm test`.

## Application layout

- `src/` is the React frontend used by the root S3OPS application.
- `server/` is the root Express API.
- `RCA/backend/` is the FastAPI sidecar used by the Incident RCA workbench.
- `RCA/frontend/` is the standalone RCA client for developing or running RCA
  independently. The root `npm run dev` command serves `src/`; it does not
  start the standalone RCA frontend.
- `LCS/` contains the local codebase and logs used by the Incident Response POC.

The RCA Python environment belongs at `RCA/backend/.venv`, matching the
`dev:rca` script. Do not use a root-level `venv` for the sidecar.

## Configuration

`.env` is gitignored, and credentials are only read by the server. They are never sent to the browser. Quote values that contain special characters with single quotes.

| Variable | Purpose |
| --- | --- |
| `SERVICENOW_BASE_URL` | Incident table API URL |
| `SERVICENOW_USERNAME` / `SERVICENOW_PASSWORD` | Basic-auth service account |
| `SERVICENOW_FIELDS` | Incident fields to fetch |
| `SERVICENOW_TASK_URL` | Task table API URL for the Self-Service Hub |
| `SERVICENOW_TASK_FIELDS` | Task fields to fetch (optional; has a default) |
| `SERVICENOW_SEARCH_MAX_RECORDS` | Maximum incidents per search (default 5000) |
| `SERVICENOW_PAGE_SIZE` | Records per request (default 500) |
| `SERVICENOW_TIMEOUT_MS` | Per-request timeout (default 60000) |
| `AWS_BEDROCK_ENDPOINT` | Optional Bedrock-compatible HTTP proxy endpoint for intent classification and diagnostic fallback |
| `AWS_BEDROCK_API_KEY` | Optional bearer token for the configured Bedrock-compatible proxy |
| `AWS_BEDROCK_MODEL_ID` | Model identifier sent to that proxy |
| `AWS_REGION` | Region value sent to that proxy |
| `PORT` | API port on `127.0.0.1` (default 3001) |
| `RCA_BACKEND_URL` | Local RCA FastAPI sidecar URL (default `http://127.0.0.1:8001`) |
| `JIRA_BASE_URL` | Jira Cloud site URL, such as `https://your-domain.atlassian.net` |
| `JIRA_EMAIL` | Email for the Jira account that owns the API token |
| `JIRA_API_TOKEN` | Jira API token; read only by the Python backend and never sent to the browser |
| `JIRA_BOARD_ID` | Numeric Jira board ID whose Story issues are counted |
| `JIRA_TIMEOUT_MS` | Jira request timeout in milliseconds (default 15000) |
| `JIRA_BACKEND_URL` | Local Jira Python API URL (default `http://127.0.0.1:8002`) |
| `JIRA_BACKEND_PORT` | Local Jira Python API port (default `8002`) |

The Jira toggle in the header is off by default. Configure the Jira values in
`.env`, start the services, then turn the toggle on to fetch and display the
count of `Story` issues on the configured board. Dashboard refresh updates that
count while Jira is enabled. `npm run dev` and `npm start` launch the Jira
Python backend alongside the Express API.

The default incident and task API endpoints point to
`https://manulifetest.service-now.com`. Set `SERVICENOW_BASE_URL` or
`SERVICENOW_TASK_URL` only when a different instance is required. The RCA
backend reads the root `.env` first, then permits RCA-specific overrides in
`RCA\backend\.env` and `RCA\backend\.env.<environment>`.

## Incident RCA

Open **Incident RCA** from the dashboard or navigate directly to
`#incident-rca`. The S3OPS UI calls the Express route
`/api/incident-rca/*`; Express forwards it to the local FastAPI sidecar under
`/api/*`. This keeps the existing Ticket Intelligence and Self-Service API
paths independent from the RCA backend.

The workflow preserves the original RCA implementation:

1. Fetch the source incident by number from ServiceNowTest.
2. Fetch recently solved incidents for the same operational context.
3. Chunk and embed temporary candidate evidence.
4. Rank and select the top three similar incidents.
5. Generate root-cause, confidence, resolution, validation and action guidance.
6. Store Helpful/Not Helpful feedback for later runs.

The **Search 50 incidents** action runs the same workflow with an extended
ServiceNow candidate window. RCA output is evidence-assisted; recommendations
must be validated before any production change. No RCA action writes to or
changes ServiceNow records.

Production runs the RCA sidecar separately with:

```shell
RCA\scripts\start-backend.bat prod
npm run build
npm start
```

## Ticket Intelligence Hub flow

1. **Choose a source.** Nothing is fetched automatically.
   - **Fetch from ServiceNow:** enter a start date, an end date, and an assignment group. You can pick one of 39 groups or "All of the above". You can also filter by state.
   - **Upload Incident Excel:** upload a `.xlsx`, `.xlsm` or `.csv` file (up to 25 MB and 20,000 rows). Columns are mapped automatically.
   - You can also look up a single incident by number.
2. **Review the incidents** in an Excel-like grid. You can search, filter per column, sort, and page through results.
3. **Run Agent** to generate the 12 analysis tabs. Each tab is an Excel-like grid.
4. **Export Excel** to download the 12-sheet workbook (`Ticket_Intelligence_Analysis_YYYYMMDD.xlsx`).

The agent rules come from `server/context/TICKET_INTELLIGENCE_HUB_CONTEXT.md` and are implemented in `server/lib/ticketAgent.js`. The tabs cover:

- quality scoring
- T0–T5 automation tiers and ROI (assumes $45/hr and a 30-minute handle time)
- intent taxonomy
- domain rollup
- monthly trend
- resolution playbook
- per-L2 group detail
- chronic issues
- SLA risk
- column coverage
- MTTR (12th tab): Incident, Priority, Created Time, Resolved Time, MTTR;
  followed by Average MTTR by Priority

MTTR counts only **US business-calendar time between Created Time and Resolved
Time**: 24-hour support Monday-Friday in `America/New_York` (US Eastern,
daylight-saving aware). Saturdays, Sundays, and all 11 nationwide US federal
holidays are excluded. Saturday holidays are observed Friday; Sunday holidays
Monday, including observance across year boundaries. No additional company
closures or individual leave periods are configured. State holidays, regional
Inauguration Day, and one-off executive closures are not included.

Durations use days, hours, minutes, seconds (for example `1d 2h 3m 4s`); one day
means 24 counted support hours. Eligible time is summed before truncating to
whole seconds. Intervals entirely outside support time show `0d 0h 0m 0s`.
For example, Friday 17:00 to an ordinary Monday 09:00 Eastern counts 16 hours.
The calendar supports dates from January 1, 1971 Eastern; earlier creation
dates show an explicit calendar-range error. Historical holiday changes,
including Juneteenth starting in 2021, are respected.

MTTR timestamp sources depend on the input:

- **ServiceNow:** Created Time uses actual record creation (`sys_created_on`),
  not Opened. Resolved Time uses Resolved, falling back to Closed only when
  Resolved is missing.
- **Excel/CSV uploads:** Created Time uses only **Date and Time when Incident was
  assigned**; Resolved Time uses only **Date and Time when Incident was
  resolved**. Header matching ignores case and normalizes whitespace and
  punctuation. These are MTTR-only mappings: generic Created, Opened, Resolved,
  and Closed columns continue to serve the other analyses. Missing required
  columns, blank values, or invalid values show errors identifying the required
  header; MTTR never falls back to generic timestamps for uploaded files.

MTTR **Priority** uses ServiceNow's raw priority (`4` -> `P4`) or, for uploads,
only the **Severity** column (`4-low`, `4-mod`, and `4` -> `P4`; `3-high` ->
`P3`). An uploaded Priority column is not a fallback for missing/invalid Severity.
These MTTR-specific rules do not change generic priority mappings elsewhere.
Missing or invalid priority values show an explicit error in Priority.

The **Average MTTR by Priority** table contains exactly P1, P2, P3, P4 with
Incident Count and Average MTTR. It averages eligible business-calendar
milliseconds before formatting the mean as days/hours/minutes/seconds. Each
valid row counts, including duplicate incident numbers and zero durations.
P5 and rows with priority or MTTR errors remain visible in the incident table
but are excluded from averages. Empty groups show count 0 and N/A. Averages
cover the complete analyzed dataset, independent of grid filtering/pagination.
Both tables are exported on the same MTTR worksheet, not separate sheets.

Timestamps in this tab and its exported sheet are shown in UTC with seconds;
timezone-free input is interpreted as UTC. Every incident is retained, including
rows with missing/invalid timestamps or resolution before assignment/creation.
Reupload files and rerun the agent to apply updated upload mappings; rerunning
an already loaded dataset retains its previously ingested timestamp/Severity sources.

Incident lists and agent results are held in server memory for 2 hours.

## Incident Response (LCS POC)

Opening Incident Response (including `#incident-response`) automatically starts:

**Input -> Intent Agent -> Log Analysis Agent -> GitHub Agent -> Code Modification Agent -> Communication Agent -> SNOW Agent**

Input, intent, log analysis, local GitHub Agent source lookup and Code Modification
execute in this phase. Communication and SNOW Agents remain placeholders.
**Original PROC/JCL files and logs are unchanged; only Override Library output
files are created. No ServiceNow writes, JCL execution or deployments occur.**
Runs are held in server memory, not persisted across restarts; generated files
remain on disk.

The fixed, read-only POC inputs are:

- Codebase instead of a GitHub repository: `SThreeOps\LCS\LCS - codebase`.
- Log root: `SThreeOps\LCS\Logs`.
- ServiceNow assignment group: `MGD-LIFE-LCS-IPCRA-USA`.
- First incident to process for this POC: `INC08841255`. All scoped incidents are
  still fetched and displayed. The priority incident is attempted first, then
  processing continues with the others, including if its processing fails.
  If it is absent from the scoped results, the UI warns and processes the others.
- Open incidents: `active=true` and opened on the current ServiceNow date,
  from `beginningOfToday()` through `endOfToday()`. Every page is fetched,
  independently of `SERVICENOW_SEARCH_MAX_RECORDS`. Inconsistent or incomplete
  retrieval fails instead of passing partial results downstream.

Intent selects short descriptions containing `COMM` as a case-insensitive
substring, then extracts the value immediately after `Job Name:`. For example,
`Job Name: PWGW0$02 FAILED` yields `PWGW0$02`.

Log Analysis selects the direct-child regular `.txt` file with the newest
modification time in `<log root>\<job name>`; filenames do not determine recency.
Tied newest timestamps are errors. It reads the fixed-width Job Step Stats
Return Code column and requires the exact value **`ABEND (S888)/(9080)`**. Either
code alone or text elsewhere in the log does not qualify.

- For a qualifying row, GitHub Agent treats **Step Name as the PROC name** and
  **Proc Step as the failing statement label**. It finds
  `PROC\<Step Name>.prc` and the complete `//<Proc Step>` statement.
- Only when Step Name is blank, use the Job Name from the selected log's
  `%Job Name:` header to find `JCL\<Job Name>.jcl`. A nonblank but missing PROC
  does not fall back to JCL.
- Code Modification creates `Override Library\<JOB_NAME>.jcl` as a complete
  non-submitted JCL. It copies the original job card, continuation lines,
  JOBPARM/control preamble and other statements before the matching PROC
  invocation, omits the original full-PROC EXEC, resolves PROC defaults plus
  invocation overrides, and appends the failed-step-to-EOF PROC body inline.
  Applicable execution keywords are carried onto inline EXEC steps; a JCL
  continuation is generated when the keyword cannot fit in column 71.
  Unresolved symbols, duplicate invocations and unsupported parameter syntax are
  explicit per-incident errors.
- It analyzes the full PROC/JCL from the restart boundary
  and matches GDG producers/consumers by base dataset and disposition. A `(+1)`
  created before the failed step and reused later as input becomes `(0)`. New
  output generations created in the failed or later steps remain `(+1)`, as do
  consumers of those new outputs. Unknown roles are retained and reported rather
  than guessed. Comments, in-stream data, unrelated values, PDS members and other
  offsets remain unchanged, with original line endings and sequence columns.
- Multiple qualifying rows for one member use the earliest matching source step
  so one output covers all those steps. Different members produce separate files.
  Existing identical output is reused; differing output is an explicit conflict
  and is never overwritten. New files are created exclusively, with cleanup of
  only that incident's newly created outputs if a write fails.
- A valid log without a match stops that incident only and displays:
  **This incident is not related to SQL Exception error. Please look into it.**
- Missing/ambiguous/unsafe job names, missing job folders, no TXT files,
  unreadable logs, missing/invalid Return Code tables, and other data failures
  skip only the affected incident, retaining its error details, and processing
  continues with the next incident. These failures are never classified as
  non-SQL results. Source lookup, policy and output errors likewise skip only that
  incident. Runs and affected stages report **Completed with errors** if any
  incidents fail; successful outputs remain available.
- A failure to retrieve the complete incident list still stops the entire run
  because there is no verified input list to process.

This is marker-based routing, not a deeper SQL root-cause diagnosis. Stopping a
workflow never closes its ServiceNow ticket. The UI offers retry after failure;
reopening the workbench starts a fresh run. Overlapping starts share the in-flight
run. There is no background schedule. After fetching all incidents, process each
one end-to-end before starting the next, continuing through the entire list.
The UI shows the last agent, source selection, output files, prior-GDG update
count, resolved PROC parameter count and an expandable process explanation for
each incident. The explanation shows the selected log/job JCL, invocation line,
exact ABEND evidence, restart boundary, changed versus
retained GDG references, and the reason processing stopped or continued without
displaying raw log or source content.

GitHub Agent and Code Modification Agent re-read and validate
[`INCIDENT_RESPONSE_GITHUB_RULES.md`](./server/context/INCIDENT_RESPONSE_GITHUB_RULES.md)
and
[`INCIDENT_RESPONSE_CODE_MODIFICATION_RULES.md`](./server/context/INCIDENT_RESPONSE_CODE_MODIFICATION_RULES.md)
for each eligible incident and record policy hashes. Missing or invalid rules
skip the incident with an explicit error; there is no cached-policy fallback.

The API uses `POST /api/incident-response/run` to start and
`GET /api/incident-response/workflow` to poll; GET never starts processing.

## Incident Resolution (agent-spec workflow)

**Incident Resolution** is a separate dashboard workbench (`#incident-resolution`).
The existing **Incident Response (LCS POC)** page and its workflow remain
separate and unchanged by this feature.
The primary workflow specification is
[`server/context/incident_resolution_agent.md`](./server/context/incident_resolution_agent.md).

1. Choose an opened-date range, then load active incidents for the same fixed
   assignment group as Incident Response: `MGD-LIFE-LCS-IPCRA-USA`.
2. Select an incident. Before investigation starts, the workbench asks what
   issue to investigate and sends that analyst-provided context with the
   ServiceNow short and full descriptions.
3. The workflow resolves an intent from `server/data/incident_metadata.xlsx`
   using incident mappings, intent aliases and literal matches. If usable
   intent metadata is not available, it requests diagnostic fallback from the
   configured Bedrock-compatible endpoint.
4. Triage publishes the available SOP and similar-incident evidence. The
   analyst reviews each metadata or AI diagnostic step and explicitly marks it
   executed, confirmed, ruled out, or skipped. The investigation view renders
   a collapsible hypothesis tree with diagnostic steps, findings, root cause,
   confidence when available, and approved resolution actions. A four-phase
   progress bar and collapsible evidence cards track the run.
5. The proposed resolution is shown before any action. Only an explicit
   **Approve resolution** response can advance it. Configured batch scripts are
   limited to `.bat` files under `server/data/mock_scripts`; the directory must
   contain the configured script. Timeouts do not approve a resolution.
6. After approval, an optional ServiceNow work-note/close-note update runs for
   ServiceNow-sourced incidents. Temporary mitigation prompts the analyst
   before attempting a ServiceNow Problem Record. The final summary and
   knowledge-save prompt are streamed to the page.

The browser receives per-incident workflow events through Server-Sent Events
(`GET /api/incident-resolution/events`). Workflow state is held in server memory
and is lost on server restart. Diagnostic SQL and log commands are presented
for analyst review; S3OPS does not execute them against database or production
systems. ServiceNow live mode and credentials are required for the incident
queue and ServiceNow writes. The Bedrock integration in this repository is an
optional generic HTTP proxy adapter, not a directly signed AWS Bedrock SDK
client. JIRA, change-calendar and CMDB lookups are not configured; no external
JIRA issue or incident mock-data fallback is created.

## Self-Service Hub (task intake)

The primary view is a sequential workflow:

**Data Retrieval Agent -> Reconciliation Agent -> Decision Agent -> ServiceNow Agent**

Data Retrieval, cleaning-only Reconciliation and proposed-action Decision Agent
are implemented. The ServiceNow Agent is implemented but writes are off by default
(see below); Data Retrieval, Reconciliation and Decision never write to ServiceNow.

The server automatically runs Data Retrieval at **09:00 on the fourth business
day of every month** (server-local time). Business days are Monday-Friday; no
holiday calendar is configured. The fixed filters are:

- Start: the 1st of the previous month.
- End: the fourth business day of the current month, inclusive.
- Assignment group: `FINMGD-REQUEST-R-USA`.
- Application: `1099PRO`.
- State: open (`active=true`) at execution time.

The query's end-of-day boundary includes only records available at the time the
09:00 job executes, not records created later that day. Align the ServiceNow
service account's time zone with the server for identical date boundaries.

Rules are read and validated on **every execution** from
[`server/context/SELF_SERVICE_DATA_RETRIEVAL_RULES.md`](./server/context/SELF_SERVICE_DATA_RETRIEVAL_RULES.md).
The JSON policy in that file drives the schedule and fixed selection; the prose
documents matching, errors, persistence and stage dependencies.

Keep the API running (one process). Checks run every minute without an open
browser. A missed current-month run catches up on startup; historical months are
not replayed. Failures retry after 15 minutes; the UI also offers a manual retry.
Manual runs cannot bypass the due time or override fixed filters. Completed
task snapshots are not re-fetched. Truncated results fail the stage and block handoff.

### Three inputs and cleaning

1. The scheduled job retrieves tasks with **34 columns**, including the requested
   catalog and requested-for fields. It reads extension fields from `sc_task` /
   `incident_task` after selecting tasks through `task`. Repeated Active and Short
   description labels are qualified so values are not overwritten.
2. Upload the monthly **User List CSV** inside Data Retrieval. Required headers:
   `User Name`, `FULL NAME`, `Access`, `User ID` (any order). Header matching normalizes
   Unicode formatting, casing, whitespace and punctuation: `Username`, `Full_Name`
   and `UserID` are accepted. UTF-8, comma/semicolon/tab separated, including Excel
   `sep=` hints and empty trailing columns, at most 25 MB / 20,000 rows. Duplicate
   normalized headers and extra nonempty columns are rejected. User values and
   leading zeroes stay unchanged as text.
3. Retrieve active `sys_user` records whose employee numbers match a CSV User Name
   or a retrieved task Employee number. **This scope is an assumption pending
   confirmation**, not an entire application/company roster or FINMGD group
   membership.

Without a CSV, retrieval waits at **Waiting for User List CSV**. Once all three
inputs are available, Reconciliation runs automatically. It trims only leading
and trailing whitespace from CSV User Name and task/active-user Employee number.
It preserves casing, internal spaces, other fields, duplicate rows and original
snapshots. Matching is performed only in the subsequent Decision Agent.

There are three searchable/filterable views and three independent, one-sheet
Excel downloads: Active user list, Uploaded user list, and ServiceNow tasks.
Exports contain all cleaned rows, regardless of UI filters. Replacing the CSV
refreshes active users and reruns cleaning using the same monthly task snapshot.
Each period requires its own CSV. Interrupted/failed cleaning can be retried
without fetching tasks again; downstream actions remain blocked.

### Decision Agent and two Excel files

Successful cleaning automatically runs Decision Agent. Existing cleaned periods
can use **Run Decision Agent**; failures have an independent retry. Rules are
re-read and validated on every decision run from
[`server/context/SELF_SERVICE_DECISION_RULES.md`](./server/context/SELF_SERVICE_DECISION_RULES.md).

Match task Employee number to monthly access-list User Name, and check active-user
Employee number. Comparisons trim edges and ignore case, while retaining leading
zeroes, internal spaces and punctuation. Names and User ID are not matching keys.

- **Case 1:** absent from monthly access list. Export
  `Self_Service_User_Not_Found.xlsx` (one sheet), proposing request closure with
  exactly **User not found in the access list.** No access removal is required.
- **Found users:** export `Self_Service_Found_Users.xlsx` with exactly two sheets:
  **Inactive Users**, then **Active Users Access Removal**. Both include User Name,
  Full Name, Access and User ID plus task/request identifiers, assignment details,
  organization status, status basis, proposed action and review notes.
- Absence from the complete scoped active-user snapshot is **inferred inactive**,
  not HR-confirmed. Prepare that list only. For active users, report each matching
  Access value from the CSV as a proposed removal target. Preserve duplicate
  access rows and task associations. Multiple matches require entitlement review;
  never guess which access a free-text request targets.
- Blank task Employee numbers or missing Access on active-user matches go into
  **Needs review**, visible separately and excluded from actionable Excel files.
  Summary counts are tasks; tables can expand into multiple access rows per task.

The UI provides searchable/filterable case views and two independent downloads.
Files contain every case row, regardless of UI filters; empty sheets retain their
headers. Replacing the CSV or rerunning cleaning invalidates prior decisions.
Results and the Decision policy hash persist with the period. **All actions are
proposals only; ServiceNow Agent never runs.**

Reconciliation loads and validates
[`server/context/SELF_SERVICE_RECONCILIATION_RULES.md`](./server/context/SELF_SERVICE_RECONCILIATION_RULES.md)
on every run and records its hash. **Associated Release** and **Orch flow for Task**
remain blank with an explicit warning: their exact source fields could not be
verified with this account. Other unavailable source values remain blank.

### ServiceNow Agent (production writes, dual approval)

All of its logic lives in
[`server/context/SELF_SERVICE_SERVICENOW_AGENT_RULES.md`](./server/context/SELF_SERVICE_SERVICENOW_AGENT_RULES.md)
(re-read and validated on every status load and action; no restart for edits). It
controls `writesEnabled`, the assignment group/user, incident text and extra
fields, the incident states that count as completed, and the task close
state/comment.

Two incidents per run: one for users not found in the access list (Case 1) and one
listing all found users, inactive and active (Cases 2 and 3). Flow per incident:
1. **Create incident** - needs two approvals in the UI (review checkbox plus typing `CREATE INCIDENT`).
2. **Check incident status** - read-only; reports whether the incident is completed.
3. **Close tasks** - only after the incident is completed (Case 1 can skip that via
   `requireIncidentCompletion`); needs two approvals (checkbox plus `CLOSE <n> TASKS`).
   Already-closed tasks are skipped and results are saved per task.

Endpoints: `POST /api/self-service/servicenow/:kind/incident`, `.../incident/check`,
`.../close` with `:kind` = `notFound` or `found`; write bodies carry
`{ "approvals": { "reviewed": true, "phrase": "..." } }`, enforced server-side.

Run status, rule-file hashes, uploaded rows, raw inputs and cleaned results persist atomically in
`server/runtime/self-service-retrieval.json` (gitignored). Restrict access to this
operational-data file. Interrupted runs become failed after restart. Multiple API
instances sharing this file are unsupported. Corrupt state prevents startup
instead of silently discarding completion history.

The UI shows the four agent boxes, schedule, fixed criteria, failures and the
latest retrieved tasks in the searchable/filterable grid. The existing manual
filter form remains under **Optional manual task search**, separate from the
scheduled workflow; it does not change policy or complete an agent stage.

The `/api/now/table/task` endpoint retrieves catalog tasks (`sc_task`) and incident tasks (`incident_task`), not service requests. A case-insensitive ServiceNow `LIKE` query matches the application on task or parent short descriptions. All sibling tasks of matching parents are then included, even when their own descriptions do not mention the application. All returned tasks must satisfy the selected task-opened dates, assignment groups and active/closed state. The grid displays the parent incident/RITM reference; current 1099PRO catalog tasks use RITM parents. Results are capped at `SERVICENOW_SEARCH_MAX_RECORDS` (default 5000); an explicit warning appears if matching or related-task discovery is incomplete.

## API

- `GET /api/health`: server status.
- `GET /api/servicenow/status`: connectivity check. This drives the header ServiceNow pill.
- `GET /api/incident-resolution/options`: returns the shared Incident Response assignment group.
- `GET /api/incident-resolution/incidents?startDate=...&endDate=...`: retrieves the same active, group-scoped, opened-date-filtered incident list as Incident Response.
- `POST /api/incident-resolution/select`: verifies and starts an investigation for a queue incident.
- `GET /api/incident-resolution/events?ticketId=...`: streams workflow events for one ticket.
- `GET /api/incident-resolution/status/:ticketId`: returns the in-memory run status and summary.
- `POST /api/incident-resolution/feedback`: submits ticket-scoped diagnostic, resolution, verification or Problem Record feedback.
- `POST /api/incident-resolution/knowledge/save`: saves reviewed hypotheses, steps and resolution details to the metadata workbook.
- `GET /api/assignment-groups`: the hardcoded assignment groups and state options.
- `POST /api/incidents/search`: fetches incidents from ServiceNow. Body: `{ startDate, endDate, group, state }`. Returns a dataset.
- `POST /api/incidents/upload`: uploads an Excel or CSV file as the raw body, with an `X-File-Name` header. Returns a dataset.
- `GET /api/incidents/:number`: looks up a single incident.
- `GET /api/tasks/options`: the Self-Service Hub groups, applications and state options.
- `POST /api/tasks/search`: fetches tasks and matching-parent siblings. Body: `{ startDate, endDate, group, state, application }`.
- `GET /api/self-service/workflow`: monthly schedule, four stage statuses and persisted latest results.
- `POST /api/self-service/retrieval/run`: runs/retries the due current-month retrieval with the Markdown policy (no filter overrides).
- `POST /api/self-service/user-list`: uploads the four-column CSV as a raw body with URI-encoded `X-File-Name`; resumes retrieval and cleaning if tasks are available.
- `POST /api/self-service/reconciliation/run`: retries cleaning after all current inputs are retrieved.
- `GET /api/self-service/reconciliation/export/:dataset`: downloads one cleaned input (`activeUsers`, `userList` or `tasks`) as Excel; requires successful Reconciliation.
- `POST /api/self-service/decision/run`: runs/retries Decision Agent after current Reconciliation completes.
- `GET /api/self-service/decision/export/:workbook`: downloads Case 1 (`notFound`, one sheet) or found users (`found`, two sheets); requires current successful decisions.
- `POST /api/agent/run`: runs the agent. Body: `{ datasetId }`. Returns the 12 sheets.
- `GET /api/agent/export/:datasetId`: downloads the `.xlsx` workbook.

## Structure

- `server/`: Express app, routes, config, ServiceNow client, dataset store, and the agent and Excel libraries (`server/lib/`).
- `src/api/`: frontend fetch, upload, and download helpers.
- `src/components/`: shared header and SVG icons.
- `src/features/dashboard/`: dashboard metrics, catalog, and welcome banner.
- `src/features/ticket-intelligence/`: the hub flow, `DataGrid`, and incident lookup.
- `src/features/self-service/`: Self-Service Hub task intake.
- `src/features/incident-resolution/`: agent-spec incident-resolution workbench.
- `src/data/`: the workbench catalog.
- `tests/`: catalog, agent, ServiceNow client, and API tests.
