# Edge rules for a signed payment API

Use these on a zone you control. The host name in public docs stays `pay.example.com`.

1. Skip the managed body scan for `POST` requests whose path starts with `/api/v1/`. The body is a signed payload. Scanning it causes false blocks.
2. Block `POST /api/v1/*` when any of these headers is missing or empty: `X-App-Id`, `X-Timestamp`, `X-Nonce`, `X-Sign`.
3. Do not put a real origin address, account id, or live rule id in this file.
