-- Mandatory electronic acceptance evidence for new account registrations.
-- Additive only: existing user, session and business records are not modified.
CREATE TABLE IF NOT EXISTS jd_legal_acceptances (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES jd_users(id),
  business_id TEXT NOT NULL REFERENCES jd_businesses(id),
  terms_version TEXT NOT NULL,
  privacy_version TEXT NOT NULL,
  terms_hash TEXT NOT NULL,
  privacy_hash TEXT NOT NULL,
  accepted_at TEXT NOT NULL,
  acceptance_method TEXT NOT NULL CHECK (acceptance_method = 'signup_checkbox'),
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  UNIQUE(user_id, terms_version, privacy_version)
);
CREATE INDEX IF NOT EXISTS idx_jd_legal_acceptances_user
  ON jd_legal_acceptances(user_id, accepted_at);
CREATE INDEX IF NOT EXISTS idx_jd_legal_acceptances_business
  ON jd_legal_acceptances(business_id, accepted_at);
