# Incident Resolution Agent Flow
 
> **Covers two scenarios:**
> 1. Incident picked up from the Queue Panel with **ServiceNow Live mode ON**
> 2. System uses **AWS Bedrock** for intent matching and hypothesis generation (when the knowledge base has no prior record)
 
---
 
## Quick Reference Summary
 
| Step | Component | What Happens |
|------|-----------|-------------|
| 1 | Frontend — `App.tsx` | ServiceNow toggle fires → tickets fetched from live ServiceNow |
| 2 | Frontend — `QueuePanel.tsx` | Analyst selects a ticket, describes the issue to investigate, then starts the investigation |
| 3 | Backend — `main.py` | WebSocket events broadcast; Orchestrator spawned |
| 4 | Backend — `orchestrator.py` | 5-pass intent resolution; Bedrock called on Pass 5 if needed |
| 5 | Backend — `metadata_loader.py` | `has_specific_metadata()` decides pipeline branch |
| 6 | Backend — `triage_agent.py` | Phase 1: SOP lookup, similar incidents |
| 7 | Backend — `diagnostic_agent.py` | Phase 2: Hypotheses broadcast; waits for analyst step feedback |
| 8 | Backend — `orchestrator.py` (gate) | Resolution confirmation prompt shown to analyst |
| 9 | Backend — `resolution_agent.py` | Phase 3: Resolution steps generated; script executed if applicable |
| 10 | Backend — `orchestrator.py` (gate) | Fix verification prompt (if script ran) |
| 11 | Backend — `orchestrator.py` (gate) | Problem Record prompt (if temporary fix) |
| 12 | Backend — `servicenow_update_agent.py` | Phase 4: Work notes + close notes written back to ServiceNow |
| 13 | Backend — `orchestrator.py` | Investigation summary saved; `investigation_summary_ready` broadcast |
 
---
 
## Scenario 1 — Incident Picked Up from Queue Panel (ServiceNow ON)
 
### 1.1  ServiceNow Toggle Turned ON
 
**File:** `frontend/src/App.tsx` → `useEffect([serviceNowLive])`
 
When the analyst clicks the ServiceNow toggle in the Header:
 
1. `setServiceNowLive(true)` is stored in `AppContext`.
2. `setIsLoadingTickets(true)` — QueuePanel shows a spinner.
3. `ServiceNowAPIService.getIncidents('')` is called.
   - This hits the backend route `GET /api/servicenow/incidents?assignment_group=...`.
   - The backend queries the live ServiceNow instance using credentials from `.env.servicenow`.
4. Each returned incident is transformed into a flat `Ticket` object:
   - `id` ← ServiceNow `number` (e.g. `INC0041234`)
   - `description` ← `Short description` field
   - `priority` ← mapped to P1–P4
   - `status` ← mapped from ServiceNow `state`
   - `buyer` ← `Requester` field
   - `division` ← `Assignment group`
5. `setTickets(transformedTickets)` → tickets appear in QueuePanel.
6. `setIsLoadingTickets(false)` — spinner disappears.
 
> **Fallback:** If the ServiceNow API call fails, the system falls back to Excel mock data (`incidents_mock.xlsx`). If that also fails, `MOCK_TICKETS` (hardcoded demo data) is used.
 
---
 
### 1.2  Analyst Clicks a Ticket in the Queue Panel
 
**File:** `frontend/src/components/QueuePanel.tsx` → `handleTicketClick()`
 
1. Previous investigation state is cleared:
   - `setChatMessages([])` — chat panel reset
   - `setInvestigationTreeNodes([])` — hypothesis tree reset
   - `setEvidenceCards([])` — evidence cards cleared
2. `setCurrentTicket(ticket)` — the selected ticket is stored in AppContext.
3. The analyst is asked **what issue to investigate**. The incident's short and
   full descriptions are shown for context, and the analyst supplies the issue,
   impact, symptoms, or other diagnostic focus.
4. Only after the analyst starts diagnosis does the workbench send
   `POST /api/incident-resolution/select` with `ticketId`, `investigationIssue`,
   `startDate`, and `endDate`.
5. The backend revalidates the incident within the same active assignment-group
   and opened-date filters used to load the queue, then passes the analyst's
   issue together with the ServiceNow descriptions to the orchestrator.
6. The QueuePanel slides closed.
7. In the QueuePanel ticket list, when Bedrock is later active on this ticket the status label changes from the raw ServiceNow state to **⚡ In Execution** (controlled by `aiSuggestedSteps.source === 'bedrock'`).
 
---
 
### 1.3  Backend: Ticket Selection Endpoint Responds
 
**File:** `backend/main.py` → `POST /api/tickets/select`
 
The endpoint does the following synchronously (before the background agent runs):
 
1. **Broadcasts initial WebSocket events** to all connected frontend clients:
 
   | Event Type | Purpose |
   |---|---|
   | `ticket_selected` | Tells the frontend which ticket was picked |
   | `phase_update` (phase=1, in-progress) | Activates Phase Bar |
   | `problem_statement_update` | Populates the Problem Statement panel |
   | `ticket_card_update` | Updates the ticket header card |
   | `investigation_chat_message` | Opens investigation chat with "Investigation started" |
   | `inference_update` | Shows initial analysis placeholder |
 
2. Creates a new `InvestigationOrchestrator(broadcast_fn=manager.broadcast)`.
3. Stores it in `_active_orchestrators[ticket_id]` — this registry is critical for routing analyst feedback (resolution confirm, problem record, fix verification) back to the correct running orchestrator.
4. Launches `orchestrator.run(request)` as an **asyncio background task** (non-blocking).
5. Returns HTTP 200 immediately — the frontend does not wait for the investigation to finish.
 
---
 
## Scenario 2 — Bedrock Intent Matching and Hypothesis Generation
 
The `InvestigationOrchestrator.run()` method now executes in the background. Here is every step it follows.
 
---
 
### 2.1  Intent Resolution — 5-Pass Lookup Chain
 
**File:** `backend/app/agents/orchestrator.py` + `backend/app/agents/metadata_loader.py` → `resolve_effective_ticket_id()`
 
The system must map the raw incident ID (e.g. `INC0041234`) to a known **intent key** (e.g. `BOOKING_SYNC_ISSUE`) so it can look up the correct knowledge-base entries.
 
The resolution follows a strict priority chain:
 
#### Pass 1 — Exact INC# → Intent Map
- Looks up the `Incident_Intent_Map` sheet in `incident_metadata.xlsx`.
- If `INC0041234` is already registered (e.g. from a previous investigation that saved to the KB), the intent is returned immediately.
- **Example:** `INC1118238` → `BOOKING_SYNC`
 
#### Pass 2 — Ticket ID is Itself a Known Intent Keyword
- Checks if the ticket ID (uppercased) is a known intent in the `Intents` sheet.
- Handles cases where someone types an intent code directly.
 
#### Pass 3 — Intent Alias Phrase in Description
- Reads the `Intent_Aliases` sheet: a data-driven map of natural-language phrases → intent.
- Searches the ticket description (uppercased) for each alias phrase.
- **Example:** Description contains "remote order" → alias maps to `REMOTEORDERING`.
 
#### Pass 4 — Known Intent Keyword Literally in Description
- Iterates all non-DEFAULT intent keys from the `Intents` sheet.
- Checks if any keyword appears verbatim in the description (case-insensitive).
 
#### Pass 5 — AWS Bedrock Intent Classification (Safety Net)
- **Triggered when:** Passes 1–4 all fail AND `has_specific_metadata()` returns `False`.
- The orchestrator broadcasts a chat message:
  > *"Incident not found in knowledge base by ID. Using AWS Bedrock to identify intent from description..."*
- Calls `metadata_loader.classify_intent_with_bedrock(ticket_id, description)` in a **thread-pool executor** (so the asyncio event loop is not blocked). The call has a 30-second timeout.
- Inside `classify_intent_with_bedrock()`:
  1. Loads all non-DEFAULT intents with their `display_name` and `description` from the `Intents` sheet.
  2. Builds a prompt:
     ```
     You are an IT incident classification assistant.
     Incident ID  : INC0041234
     Description  : <full description>
     Known Intents: <list of all intents with names and descriptions>
     Respond with ONLY: {"intent": "<KEY or unknown>", "confidence": 0.0–1.0, "reasoning": "..."}
     ```
  3. Calls AWS Bedrock (`us.anthropic.claude-sonnet-4-20250514-v1:0`, region `us-west-2`) with `temperature=0.1` for deterministic output.
  4. Parses the JSON response.
  5. **Acceptance criteria:**
     - `confidence >= 0.70`
     - Returned intent key exists in the `Intents` sheet
  6. Returns the matched intent key, or `""` on failure/low confidence.
 
**If Bedrock returns a valid intent (confidence ≥ 0.70):**
- Broadcasts: *"AWS Bedrock identified incident intent: `<INTENT>`. Proceeding with knowledge base pipeline."*
- `context.ticket_id` is updated to the classified intent key.
- Investigation continues on the **standard metadata pipeline**.
 
**If Bedrock returns low confidence or "unknown":**
- Investigation continues to the **Bedrock Diagnostic Fallback** (see [Section 2.9](#29--bedrock-diagnostic-fallback-path)).
 
---
 
### 2.2  Metadata Check — Pipeline Branch Decision
 
**File:** `backend/app/agents/metadata_loader.py` → `has_specific_metadata()`
 
After intent resolution, the orchestrator calls `has_specific_metadata(effective_id, description)`:
 
- **Returns `True`** → Standard metadata-driven pipeline (Sections 2.3–2.8).
- **Returns `False`** → Bedrock Diagnostic fallback (Section 2.9).
 
The orchestrator also reads two conditional flags from the `Intents` sheet:
- `should_check_changes` → controls whether `ChangeCalendarAgent` runs
- `should_check_ci` → controls whether `ConfigurationItemAgent` runs
 
---
 
### 2.3  Phase 1 — Triage Agent
 
**File:** `backend/app/agents/triage_agent.py`
 
1. Phase bar broadcast: **0%** (in-progress).
2. **Ticket validation** — confirms all required fields are present.
3. **SOP lookup** — `metadata_loader.get_sop(intent)` reads the `sop_code` column from `Intents` sheet.
   - Found → broadcasts evidence card: *"SOP Code Found: `<SOP>.docx`"*
   - Not found → broadcasts warning: *"No existing SOP found — AI (Bedrock) will generate diagnostic hypotheses"*
4. Phase bar: **60%**.
5. **Similar incidents lookup** — `metadata_loader.get_similar_incidents(intent)` reads the `Similar_Incidents` sheet.
   - Returns up to 3 similar INC numbers.
   - Excludes the currently selected ticket from the list.
   - Broadcasts evidence card with matched incident IDs.
6. Phase bar: **100%** (complete).
7. `context.sop_code` and `context.similar_incidents` are set.
 
---
 
### 2.4  Phase 1 Enrichment — Incident History + Change Calendar
 
Runs immediately after Triage, in parallel (or sequentially if change correlation is disabled):
 
- **`IncidentHistoryAgent`** — always runs; looks up historical incident patterns for the intent.
- **`ChangeCalendarAgent`** — runs only if `should_check_changes = True` in the `Intents` sheet; correlates recent change records with the incident to identify if a deployment or config change is the root cause.
 
If `should_check_changes = False`, the orchestrator logs: *"Change Calendar skipped — Not applicable for this incident type"*.
 
---
 
### 2.5  Phase 2 — Diagnostic Agent (Metadata Path)
 
**File:** `backend/app/agents/diagnostic_agent.py`
 
This is the core diagnostic phase. The agent:
 
#### Step 1 — Load Hypotheses from Excel
- Calls `metadata_loader.get_hypotheses(intent)` → reads the `Hypotheses` sheet.
- Each row is a `Hypothesis` object with a unique `hypothesis_id` (e.g. `BMQ_H1`, `GWSIS_H5`).
- Hypothesis IDs are the stable join key used everywhere downstream.
- All hypotheses are broadcast as **pending** investigation tree nodes.
 
#### Step 2 — Load Diagnostic Steps from Excel
- Calls `metadata_loader.get_diagnostic_steps(query_type="db", ticket_id=intent)` and `get_diagnostic_steps(query_type="log", ...)`.
- Each diagnostic step is linked to a hypothesis via `hypothesis_id` (not fragile text matching).
- Each step in the Excel `Diagnostic_Steps` sheet has a pre-determined `status` column:
  - `"confirmed"` — this is the KB-designated root cause for that hypothesis
  - `"ruled-out"` — this hypothesis is expected to be negative
  - `"pending"` — inconclusive; requires analyst judgement
 
#### Step 3 — Broadcast `ai_suggested_steps` to Frontend
The agent builds a payload and broadcasts:
```json
{
  "type": "ai_suggested_steps",
  "source": "metadata",
  "steps": [
    {
      "stepIndex": 0,
      "hypothesisTitle": "...",
      "query": "SELECT ...",
      "simulatedResult": "...",
      "initialStatus": "confirmed"   ← from Diagnostic_Steps sheet
    },
    ...
  ]
}
```
The `source: "metadata"` field tells the frontend dialog that these steps come from the knowledge base (not Bedrock AI).
 
#### Step 4 — Wait for Analyst Step Feedback (asyncio.Event)
- The agent registers itself in `_active_metadata_agents[ticket_id]` so `main.py` can reach it.
- Broadcasts phase bar: **50% — awaiting confirmation**.
- The agent **pauses here** waiting on `asyncio.Event` (10-minute timeout).
- The frontend displays the step dialog; analyst clicks **Execute** or **Skip** for each step.
- Each click sends a WebSocket message:
  ```json
  { "type": "ai_step_feedback", "ticketId": "INC...", "stepIndex": 0, "action": "executed", "initialStatus": "confirmed" }
  ```
- `main.py` routes this to `diagnostic_agent.notify_step_feedback()`.
 
#### Step 5 — Process Each Step Feedback
For each step actioned:
- **Tree node status logic:**
  - `action == "skipped"` → `"ruled-out"`
  - `action == "executed"` AND `initialStatus == "confirmed"` → `"confirmed"` (KB root cause)
  - `action == "executed"` AND `initialStatus != "confirmed"` → `"executed"` (ran but not root cause)
- `context.confirmed_hypothesis` is set only when `tree_status == "confirmed"`.
- Evidence card emitted with the step result.
- When all steps are actioned: `asyncio.Event` is set → orchestrator unblocks.
 
#### Step 6 — Sub-agent Execution
Based on the `routing` config from the `Intents` sheet:
- `sub_agent == "log"` → `LogAnalysisAgent` runs
- `sub_agent == "db"` → `DBQueryAgent` runs
 
#### Step 7 — Conditional CI Lookup
- If `should_check_ci = True` → `ConfigurationItemAgent` runs to look up the CMDB record for the affected service.
- If `False` → logged as skipped.
 
#### Step 8 — Phase 2 Complete
- `DiagnosticAgent.finalize_phase2()` broadcasts phase bar **100%** (complete).
 
---
 
### 2.6  Phase 3 Gate — Resolution Confirmation Prompt
 
**File:** `backend/app/agents/orchestrator.py`
 
Before any fix is executed, the orchestrator:
 
1. **Runs `SimilarResolutionAgent`** to find previously successful resolutions for similar incidents.
 
2. **Pre-fetches the proposed resolution** — hypothesis-aware:
   - If `confirmed_hypothesis.hypothesis_id` is set → calls `metadata_loader.get_resolution_for_hypothesis(intent, hypothesis_id)`.
     - Scans the `Resolutions` sheet for rows whose `applies_when` field contains the confirmed `hypothesis_id`.
     - **Example:** `GWSIS_TP_FAILURE` + `GWSIS_H5` → returns Resolution #3 ("Split Extra-Large Policy XML"), not Resolution #1.
   - If no confirmed hypothesis → falls back to the first (lowest-numbered) resolution.
 
3. **Pre-fetches the hypothesis-specific script** via `metadata_loader.get_script_for_hypothesis(intent, hypothesis_id)`:
   - Returns the `.bat` script path only for the resolution that matches the confirmed root cause.
   - **Example:** `BMQ_PREMIUM_MISMATCH` + `BMQ_H1` → `"mock_scripts/push_bmq_corrected_genius_feed.bat"`
   - **Example:** `BMQ_PREMIUM_MISMATCH` + `BMQ_H2` → `""` (no script; routes to Ops instead)
 
4. **Broadcasts `resolution_prompt`** to frontend:
   ```json
   {
     "type": "resolution_prompt",
     "resolutionText": "1. Stop the service...\n2. Run the script...",
     "scriptName": "mock_scripts/push_bmq_corrected_genius_feed.bat",
     "isTemporaryFix": false,
     "resolutionType": "Permanent Resolution"
   }
   ```
   The frontend shows a confirmation dialog with the full resolution text and script name.
 
5. **Waits up to 5 minutes** for the analyst's `resolution_feedback` WebSocket message:
   - `action == "proceed"` → execution continues
   - `action == "skip"` → resolution is logged as skipped; pipeline continues to Phase 4
   - Timeout → auto-proceeds (treat as confirmed)
 
---
 
### 2.7  Phase 3 — Script Execution + Resolution Agent
 
**File:** `backend/app/agents/script_execution_agent.py` + `backend/app/agents/resolution_agent.py`
 
If the analyst confirmed:
 
1. **`ScriptExecutionAgent`** runs if a `script_name` was set:
   - Executes the `.bat` script from `backend/data/mock_scripts/`.
   - Stores output in `context.script_output` (exit code, stdout/stderr).
 
2. **`ResolutionAgent`** generates and broadcasts resolution steps:
   - Reads the hypothesis-specific resolution text from metadata.
   - Stores steps in `context.resolution_steps`.
   - **Temporary fix detection:** scans resolution text for keywords like `"temporary"`, `"workaround"`, `"interim"`, `"mitigation"`, `"rollback"`, etc.
   - **Short-circuit rule:** If a batch script ran AND the resolution text has no temporary-fix keywords → treat as a permanent fix (suppresses false-positive Problem Record prompts).
   - Sets `context.prompt_problem_record = True` for temporary fixes; `False` for permanent ones.
   - Phase bar broadcast: **100%** (complete).
 
---
 
### 2.8  Fix Verification Gate
 
**File:** `backend/app/agents/orchestrator.py` → `_run_fix_verification()`
 
Triggered only when a batch script was executed (`context.script_name` is set).
 
1. Re-runs the confirmed hypothesis's diagnostic step using the original DB/log query.
2. Compares the "after fix" result against the original finding captured in Phase 2.
3. Broadcasts `fix_verification_prompt`:
   ```json
   {
     "type": "fix_verification_prompt",
     "hypothesisTitle": "BMQ Queue Backlog",
     "originalFinding": "ERROR: 47 messages stuck in queue",
     "verificationResult": "✅ No errors detected. System is operating normally."
   }
   ```
4. **Waits up to 5 minutes** for `fix_verification_feedback`:
   - `"verified"` → logs: *"Fix Verified — Analyst confirmed the applied fix is working"*
   - `"not_verified"` → logs: *"Fix Not Verified — please review and escalate if needed"*
   - Timeout → auto-marks as verified
 
> **Skipped when:** No script ran (manual resolution only). `context.fix_verified` is set to `True` automatically.
 
---
 
### 2.8b  Problem Record Gate
 
**File:** `backend/app/agents/orchestrator.py`
 
If `context.prompt_problem_record = True` (temporary fix was applied):
 
1. Broadcasts `problem_record_prompt` (already sent by `ResolutionAgent`).
2. **Waits up to 5 minutes** for `problem_record_feedback` WebSocket message:
   - `"create"` → `context.problem_record_confirmed = True`
   - `"skip"` → `context.problem_record_confirmed = False`
   - Timeout → treated as declined
 
---
 
### 2.9  Phase 4 — Post-Resolution Agents
 
**Files:** Multiple agents in `backend/app/agents/`
 
All Phase 4 agents run in sequence:
 
#### ServiceNow Update Agent (`servicenow_update_agent.py`)
This agent writes the investigation findings back to the ServiceNow incident:
 
- **Only runs when `context.servicenow_source = True`** (ticket came from ServiceNow Live mode).
- Builds a structured **work note** containing:
  - Triage summary (SOP found, similar incidents, change correlation)
  - Diagnostic summary (each hypothesis with confirmed/ruled-out status + evidence)
  - Confirmed root cause
  - Resolution steps applied
  - Script execution result (exit code)
- Builds a concise **close note** (root cause + actions taken).
 
**Real mode** (SERVICENOW_INSTANCE, USERNAME, PASSWORD set in `.env.servicenow`):
  - Delegates to `servicenow_client.update_incident()` (defined in `app/routes/servicenow.py`)
  - Uses `POST /table/sys_journal_field` — the only reliable method that makes notes visible in ServiceNow
  - NOT using PATCH (silently discards notes on inactive/closed tickets)
 
**Demo mode** (credentials not set):
  - Broadcasts two evidence cards labelled "ServiceNow Work Notes Preview" and "ServiceNow Close Notes Preview" so the analyst can see exactly what would be written.
 
#### Notification Agent
- Broadcasts a notification that the investigation is complete.
 
#### Knowledge Base Agent
- Only activates if the Bedrock Diagnostic fallback was used (no prior KB entry).
- Presents the analyst with a dialog to save findings (hypotheses, steps, resolution) into `incident_metadata.xlsx` for future tickets.
 
#### Problem Record Agent (conditional)
- Only runs if `context.problem_record_confirmed = True`.
- Creates a formal Problem Record for permanent fix tracking.
 
#### Post-Mortem Agent
- Always runs; generates a post-mortem report summarising the incident timeline and resolution.
 
#### JIRA Agent (conditional)
- Only runs if a Problem Record was created (analyst confirmed).
- Creates a JIRA issue for the engineering team to develop a permanent fix.
 
---
 
### 2.10  Investigation Summary
 
**File:** `backend/app/routes/investigation_summary.py`
 
After all Phase 4 agents complete:
 
1. `build_summary_from_context(context)` assembles a summary object from all context fields.
2. `save_summary(ticket_id, summary)` stores it in the in-memory summary store.
   - Key = `context.original_ticket_id` (the raw INC number the analyst selected, e.g. `INC0041234`) so the frontend can retrieve it by the same ID.
3. Broadcasts `investigation_summary_ready`:
   ```json
   {
     "type": "investigation_summary_ready",
     "ticketId": "INC0041234",
     "root_cause": "BMQ Queue Backlog",
     "confidence": 0.90
   }
   ```
4. The frontend `InvestigationSummaryPanel` watches for this event and **auto-fetches** the summary without the analyst needing to click "Check Again".
 
---
 
## Scenario 2B — Bedrock Diagnostic Fallback Path
 
This path activates when **all 5 intent-resolution passes fail** — meaning Bedrock could not classify the incident to any known intent with confidence ≥ 0.70.
 
**File:** `backend/app/agents/bedrock_diagnostic_agent.py`
 
### What Happens:
 
1. **Phase 1 (Triage)** runs exactly as in the standard path — SOP lookup returns "not found" warning, similar incidents returns empty.
 
2. **`BedrockDiagnosticAgent`** runs instead of `DiagnosticAgent`:
   - Sends the full incident description to AWS Bedrock (Claude).
   - Claude generates a set of diagnostic hypotheses from scratch, with no knowledge-base input.
   - Broadcasts `ai_suggested_steps` with **`source: "bedrock"`** — the frontend dialog shows an "AI Generated" badge.
   - The QueuePanel changes the ticket status to **⚡ In Execution** (checked via `aiSuggestedSteps.source === 'bedrock'`).
 
3. **Waits for analyst step feedback** — identical WebSocket flow to the metadata path.
   - Analyst executes/skips each AI-generated step.
   - Analyst confirms which hypothesis is the root cause.
 
4. **Investigation stops after Phase 2** — `orchestrator.run()` returns early with:
   ```
   "Investigation paused — awaiting analyst confirmation of diagnostic steps."
   ```
 
5. A **partial summary** is saved (phase_completed=2, root_cause="Pending analyst step review").
 
6. The **Knowledge Base Save dialog** is shown to the analyst (`kb_save_prompt` broadcast):
   - Analyst reviews the AI-generated hypotheses, steps, and their typed resolution text.
   - On save: `POST /api/knowledge-base/save` writes the new intent to `incident_metadata.xlsx`.
   - `metadata_loader.reload()` is called — the **next time this incident type occurs, the metadata pipeline is used instead of Bedrock**.
 
> **Self-Learning:** Every Bedrock fallback investigation that is saved by the analyst enriches the knowledge base. Over time, Bedrock fallback should become increasingly rare.
 
---
 
## WebSocket Event Flow Summary
 
```
Analyst clicks ticket
    │
    ▼
POST /api/tickets/select  ──────────────────────────────────►  WS: ticket_selected
                                                                WS: phase_update (P1 in-progress)
                                                                WS: problem_statement_update
                          Background Task Starts               WS: ticket_card_update
    │
    ▼
[Orchestrator] Intent Resolution (Passes 1→5)
    │
    ├─ Pass 1-4 matched    ──────────────────────────────────►  (silent, no broadcast)
    │
    └─ Pass 5 (Bedrock)    ──────────────────────────────────►  WS: investigation_chat_message
                                                                     "Using Bedrock to identify intent..."
    │
    ▼
[TriageAgent]              ──────────────────────────────────►  WS: phase_bar (P1 0%→100%)
                                                                WS: evidence_card (SOP, Similar INC)
    │
    ▼
[DiagnosticAgent]          ──────────────────────────────────►  WS: ai_suggested_steps
                           ◄─────────────────────────────────── WS: ai_step_feedback (analyst)
                                                                WS: investigation_tree (per step)
                                                                WS: evidence_card (step result)
    │
    ▼
[Orchestrator Gate]        ──────────────────────────────────►  WS: resolution_prompt
                           ◄─────────────────────────────────── WS: resolution_feedback (analyst)
    │
    ▼
[ScriptExecutionAgent]     ──────────────────────────────────►  WS: agent_log (script output)
[ResolutionAgent]          ──────────────────────────────────►  WS: phase_bar (P3 0%→100%)
                                                                WS: investigation_chat_message (steps)
    │
    ▼
[Fix Verification Gate]    ──────────────────────────────────►  WS: fix_verification_prompt
                           ◄─────────────────────────────────── WS: fix_verification_feedback (analyst)
    │
    ▼
[Problem Record Gate]      ──────────────────────────────────►  WS: problem_record_prompt
                           ◄─────────────────────────────────── WS: problem_record_feedback (analyst)
    │
    ▼
[ServiceNow Update Agent]  ──────────────────────────────────►  WS: evidence_card (SN preview / confirmation)
[ITSMAgent + Notification] ──────────────────────────────────►  WS: investigation_chat_message
    │
    ▼
[Investigation Summary]    ──────────────────────────────────►  WS: investigation_summary_ready
```
 
---
 
## Key Files Reference
 
| File | Role |
|------|------|
| `frontend/src/App.tsx` | ServiceNow toggle; ticket loading (SN or Excel) |
| `frontend/src/components/QueuePanel.tsx` | Ticket list display; ticket click handler |
| `frontend/src/context/AppContext.tsx` | Global state (tickets, chat, tree, prompts, SN live flag) |
| `frontend/src/hooks/useWebSocket.ts` | WebSocket client; routes incoming events to AppContext |
| `backend/main.py` | FastAPI routes; WebSocket server; orchestrator registry |
| `backend/app/agents/orchestrator.py` | Master coordinator; intent resolution; phase sequencing; all analyst gates |
| `backend/app/agents/metadata_loader.py` | Excel KB reader; 5-pass intent resolution; Bedrock Pass 5 classification |
| `backend/app/agents/triage_agent.py` | Phase 1: SOP lookup, similar incidents |
| `backend/app/agents/diagnostic_agent.py` | Phase 2: Hypotheses, step broadcast, step feedback wait |
| `backend/app/agents/bedrock_diagnostic_agent.py` | Phase 2 fallback: AI-generated hypotheses via Bedrock |
| `backend/app/agents/resolution_agent.py` | Phase 3: Resolution text; temp-fix detection |
| `backend/app/agents/script_execution_agent.py` | Phase 3: `.bat` script execution |
| `backend/app/agents/servicenow_update_agent.py` | Phase 4: Write work notes + close notes to ServiceNow |
| `backend/app/config/bedrock_config.py` | AWS Bedrock client; model ID; region |
| `backend/data/incident_metadata.xlsx` | Knowledge base (Intents, Hypotheses, Diagnostic_Steps, Resolutions, etc.) |
 
