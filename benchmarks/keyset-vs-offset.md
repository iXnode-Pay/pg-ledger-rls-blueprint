# Keyset pages stay flat

Offset paging reads and discards every skipped row. Asking for page 500 with 20 rows still walks about 10,000 rows.

Keyset paging remembers the last seen `(created_at, order_id)` and asks for the next rows after that pair. The cost stays close to the page size as the table grows.

```sql
SELECT order_id, created_at, amount_cents
  FROM demo_order
 WHERE tenant_id = current_setting('app.tenant_id')::uuid
   AND (created_at, order_id) < ('2026-12-17T00:00:00Z', '33333333-3333-3333-3333-333333333333')
 ORDER BY created_at DESC, order_id DESC
 LIMIT 20;
```

Point lookup of one order number uses `demo_order_lookup`, then opens the monthly partition with the stored `created_at`. It does not scan every month.
