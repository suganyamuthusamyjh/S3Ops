# RCA Agent PoC

This repository contains a local proof of concept for Root Cause Analysis (RCA):

- Frontend: React + Vite
- Backend: FastAPI
- Retrieval: BM25 + vector hybrid search over historical incidents
- RCA workflow: multi-agent pattern with optional Azure OpenAI, falling back to an exact-match resolution from the most similar incident when no key is configured
- Data source: ServiceNow API (when configured) with fallback to local mock data

## Quick Start

## 0) Configure environment (recommended)

Create backend env file from template and fill ServiceNow credentials only if you want live data:

```powershell
cd c:\MySpace\RCA\backend
copy .env.example .env
```

Behavior:
- If `SERVICENOW_BASE_URL`, `SERVICENOW_USERNAME`, and `SERVICENOW_PASSWORD` are set, backend fetches live incidents from ServiceNow.
- If ServiceNow config is missing or request fails, backend falls back to mock incidents in `data/incidents/dummy_incidents.json`.
- For historical ingestion, backend prefers first 10 incidents from root `data.json` (real export) when available, otherwise uses `data/historical/resolved_incidents.json`.
- Retrieval index is rebuilt at startup and then nightly (UTC) when scheduler is enabled.

## 1) Generate dummy data

```powershell
cd c:\MySpace\RCA
python scripts\generate_dummy_data.py
```

## 2) Start backend

```powershell
cd c:\MySpace\RCA\backend
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8001
```

## 3) Start frontend

```powershell
cd c:\MySpace\RCA\frontend
npm install
npm run dev
```

Open http://localhost:5173 and search for `INC00001`.

## Frontend ↔ backend connection (dev / prod)

The browser calls `VITE_API_BASE_URL` (default `/api`, same-origin). That path is forwarded to `BACKEND_URL`:
- locally by the Vite dev proxy (`npm run dev`)
- on IIS by a URL Rewrite reverse-proxy rule in `web.config`, which is **generated on every build** from the same `.env` file

| File | Used by |
| --- | --- |
| `frontend/.env` | shared defaults (documented keys) |
| `frontend/.env.dev` | `npm run dev`, `npm run build:dev` |
| `frontend/.env.prod` | `npm run build:prod` (= `npm run build`) |
| `backend/.env` + `backend/.env.<APP_ENV>` | backend; `APP_ENV` is set by PM2 `--env dev\|prod` |

`BACKEND_URL` in `frontend/.env.<mode>` must match `HOST`/`PORT` in `backend/.env.<mode>` (default `127.0.0.1:8001`).

## Deploy on Windows Server (IIS + PM2)

### One-time server setup
1. Install IIS, [URL Rewrite](https://www.iis.net/downloads/microsoft/url-rewrite) and [Application Request Routing (ARR)](https://www.iis.net/downloads/microsoft/application-request-routing).
2. Enable the ARR proxy and raise its timeout (RCA runs can take > 30 s). Elevated prompt:
   ```powershell
   & "$env:windir\system32\inetsrv\appcmd.exe" set config -section:system.webServer/proxy /enabled:"True" /timeout:"00:05:00" /preserveHostHeader:"True" /commit:apphost
   ```
3. Install Node.js and PM2: `npm install -g pm2`. Set a machine-wide `PM2_HOME` so the scheduled task and your console share the same PM2 daemon:
   ```powershell
   [Environment]::SetEnvironmentVariable("PM2_HOME", "C:\ProgramData\pm2", "Machine")
   ```
4. Backend venv and env:
   ```powershell
   cd <repo>\backend
   python -m venv .venv
   .\.venv\Scripts\pip install -r requirements.txt
   copy .env.example .env.prod   # fill in prod values (HOST/PORT, ServiceNow, Azure OpenAI ...)
   ```

### Frontend
```powershell
cd <repo>\frontend
npm ci
npm run build:prod   # or build:dev for the DEV server
```
Point the IIS site (or application) physical path at `frontend\dist`, or copy `dist\*` there. `dist\web.config` contains:
- `ReverseProxy-Backend-API`: `/api/*` → `BACKEND_URL` + `BACKEND_API_PREFIX`
- `SPA-Fallback`: page refreshes / deep links serve `index.html`

To change the backend target, edit `BACKEND_URL` in `.env.prod` and rebuild; IIS picks up the new `web.config` automatically (no manual URL Rewrite edits). For an IIS sub-application (e.g. `/rca`), set `APP_BASE_PATH=/rca/` and `VITE_API_BASE_URL=/rca/api`.

### Backend via PM2 + Task Scheduler
`scripts\start-backend.bat [dev|prod]` (default `prod`) runs `pm2 startOrRestart backend\ecosystem.config.js --env <env>` and `pm2 save`. Logs: `scripts\logs\start-backend.log`, `backend\logs\pm2-*.log`.

Create the scheduled task (elevated prompt, adjust the path):
```powershell
schtasks /Create /TN "RCA Backend" /SC ONSTART /RU SYSTEM /RL HIGHEST /F /TR "\"C:\MySpace\RCA\scripts\start-backend.bat\" prod"
schtasks /Run /TN "RCA Backend"
```
Check with `pm2 list` / `pm2 logs rca-backend`. Stop with `scripts\stop-backend.bat`. If the task account cannot find pm2, set `PM2_CMD` (e.g. `C:\Users\<user>\AppData\Roaming\npm\pm2.cmd`) as a machine environment variable, or install pm2 with a global npm prefix such as `C:\ProgramData\npm`.

## Reindex operations

Manual reindex endpoint (admin):

```text
POST /api/admin/reindex
```

Reindex status endpoint:

```text
GET /api/admin/reindex/status
```

Nightly schedule is controlled by:
- `SCHEDULED_REINDEX_ENABLED`
- `SCHEDULED_REINDEX_HOUR_UTC`
- `SCHEDULED_REINDEX_MINUTE_UTC`
