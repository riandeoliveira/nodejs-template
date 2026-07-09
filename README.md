# NodeJS Template

[![English](https://img.shields.io/badge/lang-English-informational)](README.md)
[![Português](https://img.shields.io/badge/lang-Portugu%C3%AAs-lightgrey)](README.pt-br.md)

Minimal **Node.js 24 + TypeScript** starter — framework-free, ready to become an API, a bot or a CLI. Ships only the essentials already configured (ESM, Biome, Docker, CI) so you can skip the setup on every new project.

## ✨ Stack

- **Node 24** (LTS) + strict **TypeScript**, ESM (`nodenext`, imports with `.js`)
- **pnpm** via corepack
- **Biome** — lint + format in a single tool
- **zod** — `.env` validation that fails explicitly at boot
- **Docker** multi-stage → distroless final image
- **Husky** — `pre-push` runs lint + typecheck and blocks pushing to `main` without a version bump
- **GitHub Actions** — automatic release when the version is bumped on `main`

## 📦 Requirements

- Node **24+** (there's an `.nvmrc`; run `nvm use`)
- pnpm via corepack: `corepack enable`

## 🚀 Getting started

```bash
pnpm install
cp .env.example .env   # adjust the variables
pnpm dev               # watch mode with tsx
```

The app validates the `.env` at boot (`src/config/env.ts`) and exits with an error if anything is missing.

## 📜 Scripts

| Script           | What it does                                               |
| ---------------- | ---------------------------------------------------------- |
| `pnpm dev`       | Runs in watch mode with `tsx` (no build)                   |
| `pnpm build`     | Compiles the TS (`tsc`) and resolves aliases (`tsc-alias`) |
| `pnpm start`     | Runs the build (`node dist/main.js`)                       |
| `pnpm typecheck` | Type-checks only, emitting no files                        |
| `pnpm check`     | Lint + format with Biome (`--write`)                       |

## 🐳 Docker

```bash
docker build -t my-app .
docker run --rm --env-file .env my-app
# or, with compose:
docker compose up --build
```

The final image is **distroless** (no shell/apt) — lean and with a small CVE surface. The `docker-compose.yml` already ships the app service; `ports` and a database example come commented out for you to enable per project.

## 📁 Structure

```
src/
├── config/     # env validated with zod, and other configs
├── main.ts     # entrypoint
└── ...         # domain folders, as the project grows
```

## 🔧 After cloning (checklist)

- [ ] Run `./bootstrap.sh "My New Project"` — renames the project, resets git history and tags `v0.1.0` (the script then deletes itself)
- [ ] Adjust the env schema in `src/config/env.ts` and `.env.example`
- [ ] Rewrite this README's description for the actual project
- [ ] Uncomment `ports`/database in compose if it's a server
