# Contributing to ZUFS-Task-Bot

Thanks for helping maintain **ZUFS-Task-Bot** for future Formula Student seasons!

## Security Rule (Mandatory)
- **Never commit** Discord bot tokens, public keys, `.dev.vars`, `.env`, or live `config.json` files.
- Always configure secrets via `npx wrangler secret put <SECRET_NAME>` in Cloudflare Workers.

## Adding a New Subteam
1. Create a new isolated D1 database in Cloudflare (`npx wrangler d1 create zufs-<subteam>`).
2. Apply [`schema.sql`](./schema.sql) to the new database.
3. Bind the database in your local Wrangler config and register the subteam's 3 channels (`tasks`, `submissions`, `boardLogs`) following [`config.example.json`](./config.example.json).
4. Test `/task_create`, `/submit`, and `/pending` in the subteam's channels before rolling out.

## Submitting Changes
1. Create a feature branch (`git checkout -b feat/your-update`).
2. Keep documentation (`README.md`, `ROADMAP.md`) in sync when adding commands.
3. Double-check `git diff` to verify zero secrets or tokens are present before opening a Pull Request.
