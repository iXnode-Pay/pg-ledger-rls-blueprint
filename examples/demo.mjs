import { readFileSync } from 'node:fs'

const checks = [
  ['sql/01_tables.sql', ['amount_cents bigint', 'PARTITION BY RANGE (created_at)', 'fillfactor = 70', 'REVOKE UPDATE, DELETE ON demo_entry']],
  ['sql/02_rls.sql', ['FORCE ROW LEVEL SECURITY', "current_setting('app.tenant_id')"]],
  ['sql/03_lock_order.sql', ['FROM demo_order', 'FROM demo_balance', 'INSERT INTO demo_entry']],
  ['sql/04_rls_isolation_test.sql', ['should_be_zero']],
  ['edge-defense/Caddyfile.split-plane.example', ['admin.example.com', 'pay.example.com']],
  ['edge-defense/cloudflare-rules.md', ['X-App-Id', 'X-Timestamp', 'X-Nonce', 'X-Sign']],
]

const missing = []
for (const [file, needles] of checks) {
  const text = readFileSync(file, 'utf8')
  const withoutLoopback = text.replaceAll('127.0.0.1', '')
  if (/(\d{1,3}\.){3}\d{1,3}/.test(withoutLoopback)) missing.push(`${file} contains an ip address`)
  for (const needle of needles) {
    if (!text.includes(needle)) missing.push(`${file} missing ${needle}`)
  }
}

const lock = readFileSync('sql/03_lock_order.sql', 'utf8')
if (lock.indexOf('FROM demo_order') > lock.indexOf('FROM demo_balance')) {
  missing.push('lock order reads the balance before the order')
}

console.log(missing.length ? missing.join('\n') : 'blueprint checks passed')
process.exit(missing.length ? 1 : 0)
