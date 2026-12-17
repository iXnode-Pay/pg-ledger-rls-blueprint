-- Always lock in this order inside one transaction:
-- order, upstream account, merchant balance, agent balance, limit, rollup, outbox task.
-- This demo only has order and balance, and it still takes them in that order.
-- Entries are inserted. Balances are updated. Entries are never updated.

BEGIN;
SELECT order_id
  FROM demo_order
 WHERE tenant_id = current_setting('app.tenant_id')::uuid
   AND order_id = '33333333-3333-3333-3333-333333333333'
   FOR UPDATE;

SELECT available_cents
  FROM demo_balance
 WHERE tenant_id = current_setting('app.tenant_id')::uuid
   FOR UPDATE;

INSERT INTO demo_entry (tenant_id, order_id, amount_cents)
VALUES (current_setting('app.tenant_id')::uuid, '33333333-3333-3333-3333-333333333333', 10000);

UPDATE demo_balance
   SET available_cents = available_cents + 10000
 WHERE tenant_id = current_setting('app.tenant_id')::uuid;
COMMIT;
