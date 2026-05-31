# Migration Autopilot — demo

A tiny demo repo to show what [Migration Autopilot](https://github.com/marketplace/actions/migration-autopilot)
catches.

![Bot catches DROP COLUMN, ADD NOT NULL and non-CONCURRENTLY index on three PRs](https://raw.githubusercontent.com/isabellehuecloser-ctrl/migration-autopilot/main/docs/demo.gif)

📺 **[60-second demo →](https://www.loom.com/share/ab8d293bd8b94baa89fb6ab090a2c974)**

## What's inside

- `prisma/schema.prisma` — a minimal Prisma schema (one `User` table).
- `prisma/migrations/` — one safe baseline migration.
- `.github/workflows/migration-review.yml` — the Migration Autopilot Action wired on every PR.

## How to reproduce the demo

1. Fork or clone this repo.
2. Open a PR that adds a dangerous migration — try any of these:
   - `ALTER TABLE "User" DROP COLUMN "email";`
   - `ALTER TABLE "User" ADD COLUMN "age" INTEGER NOT NULL;`
   - `CREATE INDEX "User_email_idx" ON "User" ("email");`
3. Within ~30 seconds the bot posts a review on the PR and (with `fail-on: high`)
   fails the required check — so the PR can't be merged.

A pre-built **bad** branch is included so you can open the PR in one click:
[Open demo PR →](../../compare/main...bad/drop-column?expand=1)

---

Why this matters: a migration that ran in 0.4s on staging can lock your `users`
table for 20 minutes in production. Migration Autopilot reads every PR's migration
files and blocks the ones that cause downtime or data loss, with a safe rewrite for
each — no API key, deterministic rules, free MIT Action.

Made by [useAutopilot](https://useautopilot.dev).
