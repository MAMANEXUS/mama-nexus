-- Expire unpaid orders and release reserved stock after 30 minutes.
ALTER TABLE marketplace_orders
 ADD COLUMN IF NOT EXISTS expires_at TIMESTAMPTZ;

UPDATE marketplace_orders
 SET expires_at = created_at + INTERVAL '30 minutes'
 WHERE status = 'pending_payment' AND expires_at IS NULL;

CREATE INDEX IF NOT EXISTS marketplace_orders_expiry_idx
 ON marketplace_orders(expires_at)
 WHERE status = 'pending_payment';
