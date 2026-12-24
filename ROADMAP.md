# ♔ ZUFS-Task-Bot Roadmap

## `v0.8` — Live
- Multi-subteam serverless architecture (Cloudflare Workers + isolated D1 database per subteam)
- Full task lifecycle (`/task_create`, `/task_edit`, `/task_status`, `/end`, `/scheduled`, `/task_cancel`, `/task_delete`)
- Human-friendly time parser (`24h`, `7d`, `2d 12h`, `tomorrow 18:00`, `25/12`, `none`)
- Channel-locked member submissions with Google Drive validation
- Automatic 24h & 2h thread reminders + late-submission rating cap (`8/10`)
- Private DM grading, XP engine (`+15` submit, `+10` early, `+15/pt`), and Chess Ranks (`Pawn → Grandmaster`)
- 24/7 Discord Gateway presence via Durable Objects

---

## `v0.9` → `v1.0` — Planned Updates
- **All Subteams Onboarding:** Expand isolated D1 databases to Aero, Powertrain, Suspension, Media, Sponsorship, and remaining subteams.
- **Subteam Ping & Lead Roles:** Auto-ping subteam roles on new tasks and delegate subteam management to Subteam Leads.
- **Missing-Submission Tracker (`/missing`):** Instant list of members who haven't submitted before a deadline.
- **Google Sheets Export:** One-click sync of grades, completion rates, and XP leaderboards for Board meetings.
- **Weekly Board Digest:** Automated weekly summary of pending reviews and top performers.
- **Season Archive & Reset (`/season_reset`):** Snapshot end-of-season leaderboards before launching a new Formula Student season.
