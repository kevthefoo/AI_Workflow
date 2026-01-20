-- DB_SCHEMA.sql — StrictTask (SQLite)
-- Hard contract for the database schema. Any change requires explicit user approval.

PRAGMA foreign_keys = ON;

-- Tasks table
CREATE TABLE IF NOT EXISTS tasks (
  id TEXT PRIMARY KEY,                   -- UUID v4
  title TEXT NOT NULL,                   -- 1..100 chars (enforced at app layer)
  description TEXT,                      -- optional, <= 500 chars (enforced at app layer)
  completed INTEGER NOT NULL DEFAULT 0,  -- boolean (0/1)
  created_at TEXT NOT NULL               -- ISO8601 string
);

-- Optional: useful index for listing (newest first)
CREATE INDEX IF NOT EXISTS idx_tasks_created_at ON tasks(created_at);

-- Optional: index for filtering completed tasks (if ever needed; not used unless specified)
CREATE INDEX IF NOT EXISTS idx_tasks_completed ON tasks(completed);
