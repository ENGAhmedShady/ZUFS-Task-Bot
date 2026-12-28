# ♔ ZUFS-Task-Bot

> **A 24/7 serverless Discord task, submission, grading, and XP management bot built for [ZUFS Racing Team](https://github.com/ENGAhmedShady) (Formula Student).**

[![Version](https://img.shields.io/badge/Version-v0.8%20Live-0EA5E9?style=flat-square)](#)
[![Status](https://img.shields.io/badge/Status-Active%2024%2F7-22C55E?style=flat-square)](#)
[![Cloudflare Workers](https://img.shields.io/badge/Cloudflare%20Workers-JavaScript-F38020?style=flat-square&logo=cloudflare&logoColor=white)](#tech-stack)
[![Cloudflare D1](https://img.shields.io/badge/Database-Cloudflare%20D1%20(SQLite)-0F172A?style=flat-square)](#tech-stack)
[![Discord Bot](https://img.shields.io/badge/Platform-Discord-5865F2?style=flat-square&logo=discord&logoColor=white)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-F59E0B?style=flat-square)](./LICENSE)

---

## Why ZUFS-Task-Bot?

Managing a Formula Student engineering team across dozens of spreadsheets gets messy fast—deadlines slip, files get lost, and handovers between seasons break down.

**ZUFS-Task-Bot** gives the team one clean, automated way to **manage its own database** and **keep track of time, deadlines, and tasks directly inside Discord—without juggling spreadsheets**:

- **Clean Team Database:** Every subteam runs on its own isolated **Cloudflare D1 (SQLite)** database—zero lost work, zero mixed records, and instant handover to future Boards.
- **Effortless Time & Task Tracking:** Create instant or scheduled tasks months ahead with human-friendly shortcuts (`24h`, `7d`, `2d 12h`, `tomorrow 18:00`, `25/12`), automatic **24h & 2h deadline reminders**, and built-in late-submission rules.
- **Private Grading & Fair Growth:** Board members review submissions with interactive buttons and send private DM feedback, while the built-in XP engine (Chess Ranks: **Pawn → Grandmaster**) rewards early, high-quality work.
- **Always Online (24/7 Serverless):** Hosted on Cloudflare Workers + Durable Objects + Cron Triggers—no local machine to keep running and no data lost between seasons.

---

## Core Features (`v0.8 — Live`)

- **Multi-Subteam Isolation:** One bot serving multiple subteams (Electrical, Body & Chassis, and easily expandable to all subteams), each with dedicated channels and its own D1 database.
- **Task Lifecycle:** `/task_create`, `/task_edit`, `/task_status`, `/end`, `/scheduled`, `/task_cancel`, `/task_delete`.
- **Member Workflow:** `/tasks`, `/submit` *(with Google Drive link validation)*, `/feedback`, `/rank`, `/leaderboard`, `/zafs-help`.
- **Automated Deadlines & Late Policy:** Automatic **24h** and **2h** thread reminders; late submissions are still accepted after deadlines with ratings automatically capped at **8/10**.
- **Board Review & XP Engine:** `/pending`, interactive feedback buttons, private DM delivery, `+15` submit XP, `+10` early bonus (`>24h`), `+15` per rating point, `/xp_add`, `/xp_punish`, `/level_reset`.
- **24/7 Presence:** Always-online status via Cloudflare Durable Objects.

---

## Tech Stack

```text
Discord Interactions & Gateway
       │
       ├──► Cloudflare Workers (JavaScript) ──► Slash commands, modals, buttons
       ├──► Cloudflare D1 (SQLite)          ──► Isolated database per subteam
       ├──► Cloudflare Durable Objects      ──► 24/7 Gateway presence
       └──► Cloudflare Cron Triggers        ──► 1-minute reminder & schedule engine
```

---

## Repository Structure

```text
ZUFS-Task-Bot/
├── src/worker.js        # Cloudflare Worker entrypoint (secrets read strictly from env)
├── schema.sql           # Reusable D1 SQLite schema for onboarding new subteams
├── config.example.json  # Template for mapping subteams, channels, and roles
├── ROADMAP.md           # Live v0.8 summary & upcoming v0.9 / v1.0 updates
├── CONTRIBUTING.md      # Quick guide for future ZUFS developers
└── .gitignore           # Blocks tokens, local secrets (.dev.vars / .env), and temp files
```

---

## Security & Setup

> **Security First:** Bot tokens, public keys, and live channel IDs are **never** stored in this repository. All credentials live strictly in **Cloudflare Worker Secrets**.

1. Create an isolated D1 database for each subteam and initialize it with [`schema.sql`](./schema.sql):
   ```bash
   npx wrangler d1 execute <SUBTEAM_DB_NAME> --file=./schema.sql
   ```
2. Copy `config.example.json` to `config.json` (git-ignored) and fill in your server's channel and role IDs.
3. Store Discord credentials securely as Cloudflare Secrets (never commit them):
   ```bash
   npx wrangler secret put DISCORD_TOKEN
   npx wrangler secret put DISCORD_PUBLIC_KEY
   npx wrangler secret put DISCORD_APPLICATION_ID
   ```
4. Deploy with `npx wrangler deploy`.

---

## Roadmap

See [`ROADMAP.md`](./ROADMAP.md) for planned **v0.9 → v1.0** upgrades (all subteams onboarding, `/missing` tracker, Google Sheets board export, weekly digests, and `/season_reset`).

---

*Built for **ZUFS Racing Team (Zagazig University Formula Student)** by [Ahmed Shady](https://github.com/ENGAhmedShady).*
