-- Demo only. Amounts are integer cents. Ledger rows are insert-only.

CREATE TABLE demo_tenant (
  tenant_id uuid PRIMARY KEY
);

CREATE TABLE demo_order (
  tenant_id uuid NOT NULL REFERENCES demo_tenant (tenant_id),
  order_id uuid NOT NULL,
  created_at timestamptz NOT NULL,
  amount_cents bigint NOT NULL CHECK (amount_cents > 0),
  PRIMARY KEY (tenant_id, order_id, created_at)
) PARTITION BY RANGE (created_at);

CREATE TABLE demo_order_2026_12 PARTITION OF demo_order
  FOR VALUES FROM ('2026-12-01') TO ('2027-01-01');

CREATE TABLE demo_order_lookup (
  tenant_id uuid NOT NULL,
  order_no text NOT NULL,
  created_at timestamptz NOT NULL,
  PRIMARY KEY (tenant_id, order_no)
);

CREATE TABLE demo_entry (
  tenant_id uuid NOT NULL,
  entry_id bigint GENERATED ALWAYS AS IDENTITY,
  order_id uuid NOT NULL,
  amount_cents bigint NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (tenant_id, entry_id)
);

CREATE TABLE demo_balance (
  tenant_id uuid PRIMARY KEY REFERENCES demo_tenant (tenant_id),
  available_cents bigint NOT NULL
);

ALTER TABLE demo_balance SET (fillfactor = 70);

REVOKE UPDATE, DELETE ON demo_entry FROM PUBLIC;
