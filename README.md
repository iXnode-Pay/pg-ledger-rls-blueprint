# pg-ledger-rls-blueprint

一套可以在自己的 PostgreSQL 里看懂的账本样板。它不是线上账本，也没有选道和扣点。

样板表达四件事：

- 金额用整数分，流水表只允许插入，不允许改和删。
- 订单按 `created_at` 一个月一张分区。按单号查找先走 `demo_order_lookup`，再用里面的时间打开对应月份。
- 每张业务表打开强制行级安全。请求先执行 `SET app.tenant_id`，策略只放行这个租户的行。
- 同一笔事务里先锁订单，再锁余额，然后插入流水、更新余额。注释里写了完整顺序：订单、上游、商户、代理、限额、汇总、待发任务。这个库只有订单和余额两张可锁的表。

`edge-defense/` 里的 Caddy 和 Cloudflare 说明只用 `pay.example.com` 和 `admin.example.com`。交易接口不扫正文，缺少 `X-App-Id`、`X-Timestamp`、`X-Nonce`、`X-Sign` 就在边缘拦住。

## 看文件是否齐全

需要 Node.js 20 或更新版本。这条命令不连接数据库。

```bash
node examples/demo.mjs
```

要看租户隔离，把 `sql/01_tables.sql`、`sql/02_rls.sql`、`sql/04_rls_isolation_test.sql` 按这个顺序放到你自己的 PostgreSQL 18 上，用一个非表主角色执行。第二个租户的查询应返回 0 行。

## 正式系统

独享库和定制部署不在这个仓库里。联系方式见 https://ixnode-pay.github.io/ixnode-platform-overview/ 。换号只改那一页。
