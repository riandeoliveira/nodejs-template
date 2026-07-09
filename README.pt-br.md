# NodeJS Template

[![English](https://img.shields.io/badge/lang-English-lightgrey)](README.md)
[![Português](https://img.shields.io/badge/lang-Portugu%C3%AAs-informational)](README.pt-br.md)

Starter mínimo de **Node.js 24 + TypeScript** — sem framework, pronto pra virar uma API, um bot ou um CLI. Traz só o essencial já configurado (ESM, Biome, Docker, CI) pra você pular o setup em cada projeto novo.

## ✨ Stack

- **Node 24** (LTS) + **TypeScript** estrito, ESM (`nodenext`, imports com `.js`)
- **pnpm** via corepack
- **Biome** — lint + format numa ferramenta só
- **zod** — validação do `.env` com falha explícita no boot
- **Docker** multi-stage → imagem final distroless
- **Husky** — `pre-push` roda lint + typecheck e bloqueia push na `main` sem bump de versão
- **GitHub Actions** — release automático ao subir a versão na `main`

## 📦 Requisitos

- Node **24+** (há um `.nvmrc`; rode `nvm use`)
- pnpm via corepack: `corepack enable`

## 🚀 Começando

```bash
pnpm install
cp .env.example .env   # ajuste as variáveis
pnpm dev               # modo watch com tsx
```

O app valida o `.env` no boot (`src/config/env.ts`) e encerra com erro se faltar algo.

## 📜 Scripts

| Script           | O que faz                                               |
| ---------------- | ------------------------------------------------------- |
| `pnpm dev`       | Roda em watch com `tsx` (sem build)                     |
| `pnpm build`     | Compila o TS (`tsc`) e resolve os aliases (`tsc-alias`) |
| `pnpm start`     | Roda o build (`node dist/main.js`)                      |
| `pnpm typecheck` | Só checa tipos, sem gerar arquivos                      |
| `pnpm check`     | Lint + format com Biome (`--write`)                     |

## 🐳 Docker

```bash
docker build -t meu-app .
docker run --rm --env-file .env meu-app
# ou, com o compose:
docker compose up --build
```

A imagem final é **distroless** (sem shell/apt) — enxuta e com pouca superfície de CVE. O `docker-compose.yml` já traz o serviço da app; `ports` e um exemplo de banco vêm comentados pra você habilitar por projeto.

## 📁 Estrutura

```
src/
├── config/     # env validado com zod, e outras configs
├── main.ts     # entrypoint
└── ...         # pastas de domínio, conforme o projeto
```

## 🔧 Ao clonar (checklist)

- [ ] Rode `./bootstrap.sh "Meu Novo Projeto"` — renomeia o projeto, reseta o histórico do git e cria a tag `v0.1.0` (o script se auto-deleta)
- [ ] Ajustar o schema de env em `src/config/env.ts` e o `.env.example`
- [ ] Reescrever a descrição deste README pro projeto de verdade
- [ ] Descomentar `ports`/banco no compose, se for um servidor
