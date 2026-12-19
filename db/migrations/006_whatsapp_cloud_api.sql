-- WhatsApp Cloud API inbound inbox and delivery log.
-- Apply after 005_sales_automation.sql.
CREATE TABLE IF NOT EXISTS whatsapp_contacts(
 phone TEXT PRIMARY KEY,
 profile_name TEXT NOT NULL DEFAULT '',
 opted_out BOOLEAN NOT NULL DEFAULT FALSE,
 last_inbound_at TIMESTAMPTZ,
 updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS whatsapp_messages(
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 provider_message_id TEXT UNIQUE,
 phone TEXT NOT NULL,
 profile_name TEXT NOT NULL DEFAULT '',
 direction TEXT NOT NULL CHECK(direction IN ('inbound','outbound')),
 message_type TEXT NOT NULL DEFAULT 'text',
 body TEXT NOT NULL DEFAULT '',
 delivery_status TEXT NOT NULL DEFAULT 'received',
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS whatsapp_messages_phone_created_idx ON whatsapp_messages(phone,created_at DESC);
CREATE INDEX IF NOT EXISTS whatsapp_messages_status_created_idx ON whatsapp_messages(delivery_status,created_at DESC);
ALTER TABLE whatsapp_contacts ADD COLUMN IF NOT EXISTS conversation_state TEXT NOT NULL DEFAULT 'browse' CHECK(conversation_state IN ('browse','awaiting_name','awaiting_address','awaiting_consent'));
ALTER TABLE whatsapp_contacts ADD COLUMN IF NOT EXISTS selected_product_id UUID REFERENCES products(id) ON DELETE SET NULL;
ALTER TABLE whatsapp_contacts ADD COLUMN IF NOT EXISTS customer_name TEXT NOT NULL DEFAULT '';
ALTER TABLE whatsapp_contacts ADD COLUMN IF NOT EXISTS customer_address TEXT NOT NULL DEFAULT '';
