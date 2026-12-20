-- MAMA NEXUS sales automation and call-centre queue.
-- Run after 004_order_expiry.sql.
ALTER TABLE leads ADD COLUMN IF NOT EXISTS product_id UUID REFERENCES products(id) ON DELETE SET NULL;
ALTER TABLE leads ADD COLUMN IF NOT EXISTS address TEXT NOT NULL DEFAULT '';
ALTER TABLE leads ADD COLUMN IF NOT EXISTS preferred_call_at TIMESTAMPTZ;
ALTER TABLE leads ADD COLUMN IF NOT EXISTS contact_consent_at TIMESTAMPTZ;
ALTER TABLE leads ADD COLUMN IF NOT EXISTS channel TEXT NOT NULL DEFAULT 'website' CHECK(channel IN ('website','whatsapp','phone','manual'));
ALTER TABLE leads ADD COLUMN IF NOT EXISTS call_status TEXT NOT NULL DEFAULT 'pending' CHECK(call_status IN ('pending','scheduled','called','no_answer','callback','completed'));
ALTER TABLE leads ADD COLUMN IF NOT EXISTS assigned_to UUID REFERENCES admin_users(id) ON DELETE SET NULL;
ALTER TABLE leads ADD COLUMN IF NOT EXISTS updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW();
CREATE INDEX IF NOT EXISTS leads_call_queue_idx ON leads(call_status,preferred_call_at,created_at DESC);
CREATE INDEX IF NOT EXISTS leads_product_idx ON leads(product_id,created_at DESC);
