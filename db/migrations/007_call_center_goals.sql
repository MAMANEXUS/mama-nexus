CREATE TABLE IF NOT EXISTS call_center_operator_goals (
  operator_id UUID NOT NULL REFERENCES admin_users(id) ON DELETE CASCADE,
  month_start DATE NOT NULL,
  target_contacts INTEGER NOT NULL DEFAULT 0 CHECK (target_contacts >= 0),
  target_conversions INTEGER NOT NULL DEFAULT 0 CHECK (target_conversions >= 0),
  updated_by UUID REFERENCES admin_users(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (operator_id, month_start)
);
CREATE INDEX IF NOT EXISTS call_center_goals_month_idx
  ON call_center_operator_goals(month_start);
