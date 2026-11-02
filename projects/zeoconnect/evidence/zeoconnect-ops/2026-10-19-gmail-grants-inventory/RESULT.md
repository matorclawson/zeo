sow: zeoconnect-ops-SOW-11

# gmail_grants_inventory_v4: run result (once, 2026-10-19 04:11:32Z, page: Architect ans_79f91c120141d737 "run the reviewed line once"; council ADEQUATE ans_f6c337f856876a05)

Script sha256 9e44b4cf8d0fc52a671ba468339bf5d5010945b607e6d013b617eb66098b5fb2 (commit e3465e36a). Read-only; no issuer, subject, address or token printed. Opaque ids only.

```
probe OK: the CLI route answers
snapshot: 2026-10-19 04:11:32Z
google connections by status: active=1 revoked=1
app_grant: application=app_ee68bb5a-a3fc-42d4-a593-92db7b1818b8 name=zeofetch connection=con_64ceb7cf-b67a-4b31-9d83-57aa9dc37dbe operation=google.gmail.labels.list state=allowed revision=1 app_revoked=false grants_expire=2027-01-16 20:15:52Z invokable=true
app_grant: application=app_ee68bb5a-a3fc-42d4-a593-92db7b1818b8 name=zeofetch connection=con_64ceb7cf-b67a-4b31-9d83-57aa9dc37dbe operation=google.gmail.messages.read_page state=allowed revision=1 app_revoked=false grants_expire=2027-01-16 20:15:52Z invokable=true
device_reach: device=dev_206f6283-8553-4188-8540-5f09e1ef84f9 application=app_ee68bb5a-a3fc-42d4-a593-92db7b1818b8 connection=con_64ceb7cf-b67a-4b31-9d83-57aa9dc37dbe grant_revoked=false refresh_expires=2026-11-17 20:54:16Z
RESULT GMAIL-GRANTS OK
```

NOT covered: operations allowed only by the env allowlist ZEOCONNECT_BROKER_ALLOWED_OPERATIONS in broker.env; each caller's declared source/version (zeoconnect-integrations declared it runs no live Gmail caller, ans_ae11953e2ccf9298).

History: v2 failed (query did not run); v3 probe OK, grants query failed; root cause my SQL token `pg_catalog.current_user`; fixed in v4.
