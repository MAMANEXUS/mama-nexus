-- Advertising manager for MAMA NEXUS. Run after 002_marketplace.sql.
CREATE TABLE IF NOT EXISTS advertisements(
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 title TEXT NOT NULL CHECK(length(title) BETWEEN 2 AND 120),
 image_url TEXT NOT NULL,
 target_url TEXT,
 placement TEXT NOT NULL CHECK(placement IN ('hero','wide','square')),
 status TEXT NOT NULL DEFAULT 'draft' CHECK(status IN ('draft','active','paused')),
 starts_at TIMESTAMPTZ,
 ends_at TIMESTAMPTZ,
 created_by UUID REFERENCES admin_users(id),
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
 updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
 CHECK(starts_at IS NULL OR ends_at IS NULL OR ends_at>starts_at)
);
CREATE INDEX IF NOT EXISTS advertisements_public_idx ON advertisements(status,placement,starts_at,ends_at);
