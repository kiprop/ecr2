-- Each person chooses how ECR emails them: every reminder, the weekly summary only, or none (bell only).
ALTER TABLE users ADD COLUMN IF NOT EXISTS email_pref TEXT NOT NULL DEFAULT 'all';
ALTER TABLE users DROP CONSTRAINT IF EXISTS users_email_pref_check;
ALTER TABLE users ADD CONSTRAINT users_email_pref_check CHECK (email_pref IN ('all','digest','none'));
