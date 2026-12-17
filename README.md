# Gastar landing

**The public site of [Gastar](https://github.com/MValles02/gastar-app), personal finance for Argentina.** It presents the app, links to it and holds its privacy policy and terms.

[gastar.app](https://gastar.app) · [Open the app](https://web.gastar.app) · [App repo](https://github.com/MValles02/gastar-app) · [Docs](#docs)

[![CI](https://github.com/MValles02/gastar-app-landing/actions/workflows/ci.yml/badge.svg)](https://github.com/MValles02/gastar-app-landing/actions/workflows/ci.yml)

<p align="center">
  <a href="https://gastar.app"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/app/inicio-dark.webp"><img src="assets/app/inicio-light.webp" width="260" alt="Inicio, the app screen the landing shows first"></picture></a>
  <a href="https://gastar.app"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/app/pendientes-dark.webp"><img src="assets/app/pendientes-light.webp" width="260" alt="Pendientes, where imported movements wait for approval"></picture></a>
</p>

## What it is

- **Three pages:** the home page, [`/privacidad/`](https://gastar.app/privacidad/) and [`/terminos/`](https://gastar.app/terminos/), in Spanish (Argentina).
- **No framework and no build:** plain HTML, one stylesheet and one optional script. The nav and footer live once in `partials/` and nginx includes them in every page.
- **Light and dark** themes that follow the device, and no cookies, analytics or trackers.

## Stack

nginx in a Docker image pinned by digest; Prettier, ESLint, TypeScript and Playwright for checks only.

## Run locally

Needs Docker.

```sh
docker build -t gastar-landing .
docker run --rm -p 8080:80 gastar-landing    # http://localhost:8080
```

Open the pages through nginx: the shared nav and footer don't show when an HTML file is opened directly. Checks need Node 24+ and pnpm: `pnpm install`, then `pnpm lint`, `pnpm typecheck` and `pnpm test:e2e` (Playwright against the built image).

## Docs

| Doc                              | What it covers                                                   |
| -------------------------------- | ---------------------------------------------------------------- |
| [Deployment](docs/deployment.md) | Production environment, secrets and variables, Dokploy, rollback |
| [Workflow](docs/WORKFLOW.md)     | Branches, pull requests, CI and releases                         |
| [AGENTS.md](AGENTS.md)           | Rules for contributors and coding agents                         |

## Security

Report vulnerabilities privately through a [GitHub security advisory](https://github.com/MValles02/gastar-app-landing/security/advisories/new), never as a public issue.
