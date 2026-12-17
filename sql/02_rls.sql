-- Each request sets the tenant before touching rows.
-- The table owner is also subject to the policy.

ALTER TABLE demo_order ENABLE ROW LEVEL SECURITY;
ALTER TABLE demo_order FORCE ROW LEVEL SECURITY;
ALTER TABLE demo_entry ENABLE ROW LEVEL SECURITY;
ALTER TABLE demo_entry FORCE ROW LEVEL SECURITY;
ALTER TABLE demo_balance ENABLE ROW LEVEL SECURITY;
ALTER TABLE demo_balance FORCE ROW LEVEL SECURITY;

CREATE POLICY demo_order_tenant ON demo_order
  USING (tenant_id = current_setting('app.tenant_id')::uuid)
  WITH CHECK (tenant_id = current_setting('app.tenant_id')::uuid);

CREATE POLICY demo_entry_tenant ON demo_entry
  USING (tenant_id = current_setting('app.tenant_id')::uuid)
  WITH CHECK (tenant_id = current_setting('app.tenant_id')::uuid);

CREATE POLICY demo_balance_tenant ON demo_balance
  USING (tenant_id = current_setting('app.tenant_id')::uuid)
  WITH CHECK (tenant_id = current_setting('app.tenant_id')::uuid);
