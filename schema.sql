CREATE TABLE IF NOT EXISTS sessions (
  id TEXT PRIMARY KEY,
  shop TEXT NOT NULL,
  state TEXT NOT NULL,
  isOnline INTEGER NOT NULL DEFAULT 0,
  scope TEXT,
  expires TEXT,
  accessToken TEXT,
  userId TEXT,
  firstName TEXT,
  lastName TEXT,
  email TEXT,
  accountOwner INTEGER NOT NULL DEFAULT 0,
  locale TEXT,
  collaborator INTEGER DEFAULT 0,
  emailVerified INTEGER DEFAULT 0,
  refreshToken TEXT,
  refreshTokenExpires TEXT
);

CREATE TABLE IF NOT EXISTS refresh_locks (
  shop TEXT PRIMARY KEY,
  lock_id TEXT NOT NULL,
  expires_at_ms INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS processed_webhooks (
  webhook_id TEXT PRIMARY KEY,
  topic TEXT NOT NULL,
  shop TEXT NOT NULL,
  processed_at TEXT NOT NULL
);
