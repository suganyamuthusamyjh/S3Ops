# RCA Project Full Architecture Report

## 1. Executive Summary

This project is a full-stack RCA (Root Cause Analysis) assistant that:

1. Fetches incidents from ServiceNow when credentials are configured.
2. Falls back to local JSON incidents when ServiceNow is unavailable.
3. Builds a historical retrieval index from resolved incidents.
4. Uses hybrid retrieval (BM25 + vector search in ChromaDB).
5. Produces RCA output with confidence scoring and an explainability trace.
6. Captures user feedback to influence confidence.

The system is no longer a simple prototype path. It has:

- Source fallback logic.
- Reindex endpoints.
- Scheduled nightly reindex.
- Debug visibility into chunks.
- Frontend trace display for user trust.

---

## 2. Tech Stack

## Backend

- Language: Python
- API framework: FastAPI
- ASGI server: Uvicorn
- Data validation: Pydantic v2
- Settings management: pydantic-settings
- HTTP client: httpx
- Vector database: ChromaDB (persistent local mode)
- Keyword retrieval: custom BM25 implementation
- Dense embeddings: sentence-transformers model (with deterministic fallback)
- Feedback store: SQLite (sqlite3)

## Frontend

- Language: TypeScript
- Framework: React
- Build tool: Vite
- Styling: plain CSS
- HTTP: browser fetch API

## Data sources

- ServiceNow Incident Table API
- Local files:
  - data/incidents/dummy_incidents.json
  - data/historical/resolved_incidents.json
  - root data.json for real historical bootstrap

---

## 3. Project Structure and Responsibilities

### Backend API bootstrap

- backend/app/main.py
  - Creates FastAPI app.
  - Registers routers.
  - Adds CORS middleware.
  - Starts optional nightly scheduler for reindex.

### Dependency container and lifecycle

- backend/app/dependencies.py
  - Central container for all services.
  - On startup, calls refresh_retrieval_index(reason="startup").
  - Exposes refresh_retrieval_index() and refresh_status().

### Configuration

- backend/app/config.py
  - Loads environment from backend/.env.
  - Defines ServiceNow fields/query/limits.
  - Defines chunking and retrieval tuning.
  - Defines scheduler and admin reindex flags.

### Data loading

- backend/app/services/data_loader.py
  - Loads incidents from ServiceNow when enabled.
  - Falls back to local incidents file when needed.
  - Maps ServiceNow payload into internal Incident schema.
  - Supports random_incident().

### Retrieval indexing/search

- backend/app/services/chunking_service.py
- backend/app/services/embedding_service.py
- backend/app/services/bm25_service.py
- backend/app/services/hybrid_search_service.py
- backend/app/db/vector_store.py
- backend/app/services/reranker_service.py

### RCA generation and confidence

- backend/app/services/multi_agent_rca.py
- backend/app/services/confidence_engine.py

### Feedback

- backend/app/db/feedback_store.py
- backend/app/routes/feedback.py

### Frontend orchestration

- frontend/src/App.tsx
- frontend/src/services/api.ts
- frontend/src/components/IncidentSearch.tsx
- frontend/src/components/IncidentDetailPanel.tsx
- frontend/src/components/RCAResultPanel.tsx

---

## 4. End-to-End Runtime Flow

```mermaid
flowchart TD
    A[User enters incident ID in UI] --> B[GET /api/incidents/{id}]
    B --> C[Incident shown in IncidentDetailPanel]
    C --> D[User clicks Run RCA]
    D --> E[POST /api/rca/run]
    E --> F[Build query from title + symptoms]
    F --> G[Strict hybrid search by CI/category/priority]
    G --> H[Top evidence chunk selection]
    H --> I[RCA generation service]
    I --> J[Confidence scoring]
    J --> K[Store workflow in memory]
    K --> L[GET /api/rca/{workflow_id}]
    L --> M[UI shows root cause, resolution, confidence, trace]
```

---

## 5. Frontend Behavior

## 5.1 Incident fetch

1. User enters incident ID.
2. frontend/src/services/api.ts calls GET /api/incidents/{incident_id}.
3. Response is rendered in IncidentDetailPanel.
4. Panel includes Work Notes and Comments fields for source transparency.

## 5.2 Run RCA

1. User clicks Run RCA button.
2. frontend calls POST /api/rca/run.
3. Backend returns workflow_id.
4. frontend calls GET /api/rca/{workflow_id}.
5. RCAResultPanel renders:
   - Root cause
   - Resolution
   - Confidence and breakdown
   - Action items
   - Validation steps
   - Workflow notes
   - Full RCA processing trace (step-by-step details)

## 5.3 Feedback

1. User clicks Helpful/Not Helpful.
2. frontend calls POST /api/feedback.
3. SQLite stores response for incident-level helpful ratio.

---

## 6. Data Ingestion and Source Fallback Logic

Implemented in backend/app/services/data_loader.py.

### 6.1 Primary mode: ServiceNow enabled

Condition:

- servicenow_base_url, servicenow_username, servicenow_password are all present.

Behavior:

1. Calls ServiceNow endpoint.
2. Maps each row into internal Incident.
3. Sets current incidents map from returned rows.
4. Uses the first N rows (bootstrap_real_data_limit) as historical ingestion list.
5. Marks data_source as servicenow.

### 6.2 Fallback mode

If ServiceNow call fails or credentials are absent:

1. Loads active incidents from data/incidents/dummy_incidents.json.
2. If prefer_real_data_bootstrap=true and root data.json exists:
   - reads data.json result list,
   - maps to Incident,
   - takes first bootstrap_real_data_limit as historical list,
   - marks source local-real-data.
3. Otherwise historical incidents come from data/historical/resolved_incidents.json.

---

## 7. Which Incident Fields Are Used Behind the Scenes

### 7.1 Source fields from ServiceNow

Configured by servicenow_fields in backend/app/config.py, including:

- number, sys_id
- short_description, description
- close_notes, work_notes, comments
- category, subcategory
- priority, severity
- opened_at, resolved_at, closed_at
- cmdb_ci
- u_root_cause, u_cause_what_caused_the_symptoms, u_itil_root_cause_category
- u_number_customer_impacted
- assignment_group

### 7.2 Internal normalized Incident fields

- incident_id
- title
- description
- symptoms
- ci_name
- category
- priority
- created_date
- resolved_date
- resolution
- root_cause
- work_notes
- comments
- service_now_id
- tags
- affected_users_count

---

## 8. Chunking Design

Implemented in backend/app/services/chunking_service.py.

### 8.1 Knowledge text template

Each historical incident is transformed into text blocks:

1. Symptoms
2. Description
3. CI
4. Category
5. RCA
6. Resolution
7. Work Notes
8. Comments

### 8.2 Splitting algorithm

1. If text length <= chunk_size, store one chunk.
2. Otherwise split by non-empty lines.
3. If a line exceeds chunk_size, split by words.
4. Apply overlap:
   - take tail of previous chunk (overlap chars),
   - prepend to current chunk,
   - clip to chunk_size if needed.

Each chunk has:

- chunk_id = incident_id-index
- incident_id
- text
- order
- metadata (ci_name, category, priority)

### 8.3 Current incident chunking for explainability

During RCA run, the selected current incident is also chunked (for trace/explanation only), and preview details are exposed in RCA trace.

---

## 9. Storage in ChromaDB

Implemented in backend/app/db/vector_store.py.

### 9.1 Stored payload per chunk

- ids: chunk_id
- documents: chunk text
- embeddings: dense vector
- metadatas: ci_name, category, priority, incident_id

### 9.2 Modes

- Chroma persistent mode when dependency is available.
- In-memory fallback when Chroma import or operations fail.

### 9.3 Reset/rebuild behavior

- reset() clears in-memory records.
- Attempts to delete and recreate Chroma collection.
- Includes resilience path to recreate collection if transient NotFound appears.

---

## 10. Hybrid Retrieval Pipeline

Implemented in backend/app/services/hybrid_search_service.py.

### 10.1 Ingestion

For each historical chunk:

1. Generate embedding vector.
2. Upsert vector/doc/metadata to Chroma.
3. Keep chunk_map in memory.
4. Add (chunk_id, text) to BM25 corpus.

Then BM25 is fit on all chunk texts.

### 10.2 Search

Given query:

1. BM25Service.query -> keyword scores.
2. EmbeddingService.embed(query) -> query vector.
3. VectorStore.query -> vector similarity candidates.
4. Merge BM25 and vector candidates by chunk_id.
5. Apply metadata filters if provided (ci_name/category/priority).
6. Rerank merged candidates using token-overlap reranker.
7. Return top_k_rerank RetrievalItem list.

### 10.3 Locking

Search and ingest/rebuild are protected by RLock to avoid inconsistent state during reindex.

---

## 11. Algorithms and Scoring Details

## 11.1 BM25 keyword ranking

Implemented manually in backend/app/services/bm25_service.py.

For token t in document d:

- idf = log(((N - n_t + 0.5) / (n_t + 0.5)) + 1)
- score contribution = idf * ((tf * (k1 + 1)) / (tf + k1 * (1 - b + b * |d|/avgdl)))

Where:

- N = total docs
- n_t = docs containing token t
- tf = token frequency in doc
- |d| = doc length
- avgdl = average doc length
- k1=1.5, b=0.75 in current defaults

## 11.2 Vector similarity

- Embeddings from sentence-transformers model all-MiniLM-L6-v2.
- Query to Chroma returns distance.
- Converted to score = 1 / (1 + distance).

## 11.3 Final rerank

- Token overlap fraction between query tokens and candidate tokens.
- Keeps top_k_rerank.

## 11.4 Confidence scoring

Implemented in backend/app/services/confidence_engine.py:

- confidence = 0.4*similarity + 0.3*coverage + 0.2*agent_consensus + 0.1*feedback_impact

All terms are bounded to [0,1].

---

## 12. RCA Generation Behind the Scenes

Implemented in backend/app/services/multi_agent_rca.py and backend/app/routes/rca.py.

## 12.1 Retrieval gating strategy

1. Build query from incident title + symptoms.
2. Strict search by incident ci_name/category/priority.
3. Broaden search only when strict filters cannot be formed from metadata.
4. Prefer no-evidence output over unrelated evidence.

## 12.2 Evidence extraction

From retrieved chunk text, tries to parse:

- lines matching RCA:
- lines matching Resolution:

These seed fallback root cause and resolution.

## 12.3 Generation provider

- Optional Azure OpenAI chat completion (used only when API key, endpoint, and deployment are all configured) for hypothesis text and multi-note resolution merging.
- When Azure OpenAI is not configured, no merging is attempted: the exact resolution text from the single most-similar historical incident is shown instead, reformatted into readable paragraphs, alongside a "LLM key is missing" notice.

## 12.4 Workflow trace

Each RCA output includes trace steps containing:

- Incident identity and metadata.
- Query string used.
- Current incident chunk count/preview.
- Strict retrieval filters and top candidates.
- Broad retrieval details (or skip reason).
- Selected evidence chunk ids.
- Feedback ratio used.
- Final confidence and output preview.

This is displayed directly in frontend RCA panel.

---

## 13. Reindex and Scheduler Operations

### 13.1 Manual operations

- POST /api/admin/reindex
- GET /api/admin/reindex/status

### 13.2 Startup behavior

On container creation:

- reload source incidents,
- rebuild vector and BM25 index,
- cache status metadata.

### 13.3 Nightly scheduler

Configured in backend/app/main.py:

- runs at scheduled_reindex_hour_utc and scheduled_reindex_minute_utc,
- calls refresh_retrieval_index(reason="scheduler").

---

## 14. Explainability and User Trust Features

Current trust features:

1. Incident details panel shows source text, work notes, comments.
2. RCA panel shows confidence breakdown dimensions.
3. RCA panel shows full step-by-step trace with structured details.
4. Debug chunks endpoint shows stored chunk text and optional embedding preview.

Helpful APIs:

- GET /api/debug/chunks
- POST /api/admin/reindex
- GET /api/admin/reindex/status
- POST /api/rca/run
- GET /api/rca/{workflow_id}

---

## 15. Known Gaps and Production Recommendations

1. work_notes/comments from incident table can be partial in many ServiceNow setups.
   - For full journal history, add sys_journal_field ingestion and merge.
2. No authentication on admin endpoints yet.
   - Add API key/JWT and role-based restrictions before internet exposure.
3. No external durable workflow store for RCA outputs.
   - Currently in-memory workflows are lost on restart.
4. Optional stronger reranker can improve precision.
   - Current reranker is lexical overlap only.
5. Add observability metrics.
   - latency per step, empty evidence rate, reindex duration, retrieval hit quality.

---

## 16. Quick Operational Checklist

1. Configure backend/.env with ServiceNow credentials.
2. Ensure SERVICENOW_FIELDS includes work_notes and comments.
3. Start backend and frontend.
4. Trigger POST /api/admin/reindex once after field/config changes.
5. Validate with:
   - GET /api/admin/reindex/status
   - GET /api/debug/chunks
6. Run RCA from UI and inspect RCA Processing Trace.

---

## 17. Final Mental Model

This project behaves like a retrieval-augmented RCA assistant:

- Incidents are operational input.
- Historical incidents are transformed into chunk-level memory.
- Chroma + BM25 retrieve similar evidence.
- RCA text generation is grounded by retrieved evidence and guarded by strict filtering.
- Confidence and trace provide transparency to build user trust.
