-- Run after 01 and 02, as a role that is not the table owner.
-- Expect the second select to return zero rows.

INSERT INTO demo_tenant (tenant_id) VALUES
  ('11111111-1111-1111-1111-111111111111'),
  ('22222222-2222-2222-2222-222222222222');

SET app.tenant_id = '11111111-1111-1111-1111-111111111111';
INSERT INTO demo_balance (tenant_id, available_cents)
VALUES ('11111111-1111-1111-1111-111111111111', 0);

SET app.tenant_id = '22222222-2222-2222-2222-222222222222';
SELECT count(*) AS should_be_zero FROM demo_balance;
