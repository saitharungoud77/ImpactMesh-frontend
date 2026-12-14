# ImpactMesh AI · Frontend

Repo `ImpactMesh-frontend`; the API is in the `ImpactMesh-backend` repo. Project overview: `OVERVIEW.md`
(written when both parts were one repo, so its paths start with `backend/` or `frontend/`); notes: `context/`.

React 19 + TypeScript + Vite + Tailwind. Discover is public; every other page needs sign-in. All data comes from
the backend through `/api`, which the Vite dev server forwards to the backend.

## Needs

- Node 20+
- The backend running (see the `ImpactMesh-backend` repo's README)

## Set up (first time, from this repo's folder)

```powershell
npm ci
Copy-Item .env.example .env   # only if .env is missing
```

## Settings (`.env`)

| Setting | What it is |
|---|---|
| `VITE_PROXY_TARGET` | The backend address the dev server forwards `/api` to (default `http://127.0.0.1:8000`) |

No secrets belong here: anything starting with `VITE_` can end up in the browser. `.env` is not committed;
`.env.example` is the template.

## Run (from this repo's folder)

```powershell
npm run dev        # http://localhost:5173
```

## Checks

```powershell
npm run lint       # oxlint
npm run build      # type-check + production build into dist/
```

## Layout

```
src/
├── pages/                 one file per route: Discover, Login, Connect, Data Quality (/pipelines),
│                          Command Center, Live Investigation, Report, Fix & Validate, Monitoring,
│                          History, Settings, Users
├── components/
│   ├── layout/            AppShell, TopNav, SettingsMenu, AlertsBell, AuthProvider, RequireAuth
│   ├── shared/            GlassCard, StatusPill, CodeBlock, PageHeader, ...
│   └── features/<page>/   page-specific pieces (auth/MeshArt, fix/ApproveBox, pipelines/QualityReport, ...)
├── hooks/                 useAsync, useAuth, useInvestigation (live events), useTheme
├── lib/                   api.ts (client + token), auth.ts, authApi.ts, pipelinesApi.ts, types
└── styles/                tokens.css (dark + light), components.css, login.css
```

## On AWS

Terraform in `terraform/`: AWS Amplify Hosting (HTTPS, `/api/*` forwarded to the backend); publish with
pushes to `main` deploy it through `.github/workflows/frontend.yml` (or `terraform/deploy.ps1` by hand). See `terraform/README.md`.
