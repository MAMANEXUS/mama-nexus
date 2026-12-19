-- Follow-up scheduling and call quality notes for the MAMA NEXUS Call Center.
-- Run after 007_call_center_goals.sql.
ALTER TABLE leads ADD COLUMN IF NOT EXISTS callback_at TIMESTAMPTZ;
ALTER TABLE leads ADD COLUMN IF NOT EXISTS call_notes TEXT NOT NULL DEFAULT '';
CREATE INDEX IF NOT EXISTS leads_callback_queue_idx ON leads(callback_at,call_status) WHERE callback_at IS NOT NULL;
