# syntax=docker/dockerfile:1

# Debian (not Alpine): full ICU for Intl. Trixie aligns glibc with the runtime.
FROM node:24-trixie-slim AS base
ENV PNPM_HOME=/pnpm
ENV PATH=/pnpm:$PATH

# Disables the "prepare"/husky hook, which would break the build (no .git).
ENV HUSKY=0
RUN corepack enable
WORKDIR /app

# Installs ALL deps, compiles the TS and prunes the devDeps (--ignore-scripts so it
# doesn't re-trigger husky).
FROM base AS build
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile
COPY . .
RUN pnpm build
RUN pnpm prune --prod --ignore-scripts

# Final distroless image: just Node + libs, no shell/apt (less CVE). ENTRYPOINT is
# already `node`, so the CMD is only the script.
FROM gcr.io/distroless/nodejs24-debian13 AS runner
ENV NODE_ENV=production
WORKDIR /app

# package.json comes along: its "type": "module" makes Node treat the dist as ESM.
COPY --from=build /app/package.json ./
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/dist ./dist
CMD ["dist/main.js"]
