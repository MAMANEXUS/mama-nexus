-- MAMA NEXUS marketplace extension. Run after db/schema.sql.
CREATE TABLE IF NOT EXISTS customer_accounts(
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), full_name TEXT NOT NULL, email TEXT NOT NULL UNIQUE,
 password_hash TEXT NOT NULL, role TEXT NOT NULL CHECK(role IN ('buyer','seller','affiliate','admin')),
 status TEXT NOT NULL DEFAULT 'active' CHECK(status IN ('active','pending','suspended')),
 avatar_url TEXT, created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(), updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS seller_profiles(
 user_id UUID PRIMARY KEY REFERENCES customer_accounts(id) ON DELETE CASCADE,
 store_name TEXT NOT NULL, country TEXT NOT NULL, business_email TEXT NOT NULL,
 phone TEXT, description TEXT NOT NULL DEFAULT '',
 verification_status TEXT NOT NULL DEFAULT 'pending' CHECK(verification_status IN ('pending','in_review','verified','rejected')),
 commission_rate NUMERIC(5,2) NOT NULL DEFAULT 10 CHECK(commission_rate BETWEEN 0 AND 50),
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS affiliate_profiles(
 user_id UUID PRIMARY KEY REFERENCES customer_accounts(id) ON DELETE CASCADE,
 affiliate_code TEXT NOT NULL UNIQUE, payout_contact TEXT NOT NULL,
 verification_status TEXT NOT NULL DEFAULT 'pending' CHECK(verification_status IN ('pending','approved','rejected','suspended')),
 commission_rate NUMERIC(5,2) NOT NULL DEFAULT 5 CHECK(commission_rate BETWEEN 0 AND 50),
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
ALTER TABLE products ADD COLUMN IF NOT EXISTS seller_id UUID REFERENCES customer_accounts(id);
ALTER TABLE products ADD COLUMN IF NOT EXISTS image_url TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS compare_at_price NUMERIC(14,2);
ALTER TABLE products ADD COLUMN IF NOT EXISTS category_slug TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS brand TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS origin_country TEXT;
ALTER TABLE products ADD COLUMN IF NOT EXISTS featured BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS rating NUMERIC(2,1) NOT NULL DEFAULT 0;
ALTER TABLE products ADD COLUMN IF NOT EXISTS review_count INTEGER NOT NULL DEFAULT 0;
ALTER TABLE products ADD COLUMN IF NOT EXISTS updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW();
CREATE TABLE IF NOT EXISTS marketplace_orders(
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), buyer_id UUID NOT NULL REFERENCES customer_accounts(id),
 affiliate_id UUID REFERENCES customer_accounts(id), order_number TEXT NOT NULL UNIQUE,
 subtotal NUMERIC(14,2) NOT NULL, currency CHAR(3) NOT NULL DEFAULT 'AOA',
 status TEXT NOT NULL DEFAULT 'pending_payment' CHECK(status IN ('pending_payment','paid','processing','shipped','delivered','cancelled','refunded')),
 payment_provider TEXT, payment_reference TEXT, shipping_address JSONB NOT NULL DEFAULT '{}'::jsonb,
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(), updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS marketplace_order_items(
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), order_id UUID NOT NULL REFERENCES marketplace_orders(id) ON DELETE CASCADE,
 product_id UUID REFERENCES products(id), seller_id UUID REFERENCES customer_accounts(id),
 product_name TEXT NOT NULL, unit_price NUMERIC(14,2) NOT NULL, quantity INTEGER NOT NULL CHECK(quantity>0),
 line_total NUMERIC(14,2) NOT NULL, created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS affiliate_clicks(
 id BIGSERIAL PRIMARY KEY, affiliate_id UUID NOT NULL REFERENCES customer_accounts(id),
 product_id UUID REFERENCES products(id), clicked_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS affiliate_commissions(
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(), order_id UUID NOT NULL REFERENCES marketplace_orders(id),
 affiliate_id UUID NOT NULL REFERENCES customer_accounts(id), amount NUMERIC(14,2) NOT NULL,
 currency CHAR(3) NOT NULL DEFAULT 'AOA',
 status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','approved','paid','reversed')),
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(), UNIQUE(order_id,affiliate_id)
);
CREATE INDEX IF NOT EXISTS marketplace_products_public_idx ON products(status,department,category_slug);
CREATE INDEX IF NOT EXISTS marketplace_orders_buyer_idx ON marketplace_orders(buyer_id,created_at DESC);
CREATE INDEX IF NOT EXISTS affiliate_commissions_user_idx ON affiliate_commissions(affiliate_id,status);
