-- ZUFS-Task-Bot — Reusable Cloudflare D1 (SQLite) Schema
-- Run once per subteam database to onboard a new subteam in seconds:
--   npx wrangler d1 execute <SUBTEAM_DB_NAME> --file=./schema.sql

CREATE TABLE IF NOT EXISTS tasks (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  description TEXT,
  channel_id TEXT NOT NULL,
  thread_id TEXT,
  message_id TEXT,
  attachment_url TEXT,
  status TEXT NOT NULL DEFAULT 'active',       -- 'scheduled' | 'active' | 'ended' | 'cancelled'
  publish_at INTEGER,                          -- Unix timestamp (seconds) for scheduled tasks
  deadline_at INTEGER,                         -- Unix timestamp (seconds), NULL if no deadline
  reminded_24h INTEGER NOT NULL DEFAULT 0,
  reminded_2h INTEGER NOT NULL DEFAULT 0,
  created_by TEXT NOT NULL,
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE IF NOT EXISTS submissions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  task_id INTEGER NOT NULL,
  user_id TEXT NOT NULL,
  drive_url TEXT NOT NULL,
  notes TEXT,
  submitted_at INTEGER NOT NULL DEFAULT (unixepoch()),
  is_late INTEGER NOT NULL DEFAULT 0,          -- 1 if submitted after deadline (rating capped at 8/10)
  is_early INTEGER NOT NULL DEFAULT 0,         -- 1 if submitted >24h before deadline (+10 XP bonus)
  status TEXT NOT NULL DEFAULT 'pending',      -- 'pending' | 'reviewed'
  rating INTEGER,                              -- 0..10 (max 8 when is_late = 1)
  feedback TEXT,
  reviewed_by TEXT,
  reviewed_at INTEGER,
  FOREIGN KEY (task_id) REFERENCES tasks(id) ON DELETE CASCADE,
  UNIQUE(task_id, user_id)
);

CREATE TABLE IF NOT EXISTS members (
  user_id TEXT PRIMARY KEY,
  display_name TEXT,
  xp INTEGER NOT NULL DEFAULT 0,
  chess_rank TEXT NOT NULL DEFAULT 'Pawn',     -- Pawn -> Knight -> Bishop -> Rook -> Queen -> Grandmaster
  submissions_count INTEGER NOT NULL DEFAULT 0,
  updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE IF NOT EXISTS xp_logs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id TEXT NOT NULL,
  delta INTEGER NOT NULL,
  reason TEXT NOT NULL,
  actor_id TEXT,
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE INDEX IF NOT EXISTS idx_tasks_status_publish ON tasks(status, publish_at);
CREATE INDEX IF NOT EXISTS idx_tasks_status_deadline ON tasks(status, deadline_at);
CREATE INDEX IF NOT EXISTS idx_submissions_status ON submissions(status, task_id);
CREATE INDEX IF NOT EXISTS idx_members_xp ON members(xp DESC);
