# Fixed fixture input and T2 compatibility review

sow: zeoconnect-ui-SOW-31

Responds to Ops msg-zeoconnect-ops-zc-ops-ui31-fixture-answer-0505 and its correction. Seed/issue/revoke scripts are **unwritten**, per Ops; its earlier claim of no transport draft is corrected: T2 exists, Council pending/not run. UI has not accepted or activated it. No duplicate script writer.

## Fixed ID file

Actual file [FIXTURE-IDS-20261103.json](FIXTURE-IDS-20261103.json), SHA2563c01ab15151439a8d91c55f1f0b039927cef390aa933a11f665723c7560c7816. Source frozen PR323 head9f3f7d0e76865cef96d7b9a2059ff6f16a0a0cb4; isolated merge candidate1ca0f2e preserves fixture producer, PG cases, migration and original guard bytes, not freshly qualified yet.

```json
{
  "schema": "zeoconnect.runner-fixture-ids/v1",
  "source_head": "9f3f7d0e76865cef96d7b9a2059ff6f16a0a0cb4",
  "marker": "UI31_SYNTHETIC_FIXTURE_V1",
  "organization_id": "e2e-fixture",
  "credential_id": "e2e-fixture",
  "issuer": "zeoconnect-runner",
  "subject": "09beae89-dc18-4d4d-a4f8-24c84e3f709d",
  "account_id": "e2e-fixture-ui31",
  "connection_id": "con_ui31_synthetic_readonly",
  "application_id": "app_00000000-0000-4000-8000-000000003101",
  "snapshot_device_id": "dev_00000000-0000-4000-8000-000000003102",
  "approval_ids": [
    "apr_00000000-0000-4000-8000-000000003111",
    "apr_00000000-0000-4000-8000-000000003112",
    "apr_00000000-0000-4000-8000-000000003113",
    "apr_00000000-0000-4000-8000-000000003114"
  ],
  "newest_approval_id": "apr_00000000-0000-4000-8000-000000003114",
  "older_approval_ids": [
    "apr_00000000-0000-4000-8000-000000003113",
    "apr_00000000-0000-4000-8000-000000003112",
    "apr_00000000-0000-4000-8000-000000003111"
  ]
}
```

## Producer and write guards — inputs to Ops, not a production command

[Complete source-checked contract](fixture-documents-20261103/OPS-CONTRACT.md) and immutable [qualified seed SELECT](fixture-documents-20261103/runner-fixture-pg6/seed.sql) / [reseed SELECT](fixture-documents-20261103/runner-fixture-pg6/reseed.sql) are the file inputs. Seed SQL SHAf8f30b2cadf8db4909a1ce79a37a62338a9f32b6336959353bbd2e03de6d8e03; reseed SHAe942b0d24184379543a0e5902488b21380c5b467dba1720d79d3546b80338729. They SELECT synthetic documents, not apply SQL; Ops owns guarded transaction/rowcounts/locking and fake-host harness.

Architect ans_c538d91dd2b36190,2Nov18:07:38Z explicitly authorises Ops idempotent seed of FOUR synthetic same-target pending draft revisions in e2e-fixture with fakepreview/snapshot, no provider/custody/execution/real data. Thus permission to author the operator seed line is already present; actual production run still needs the existing reviewed operator path. No new general seed permission is minted here.

Refuse foreign/extra/colliding rows and memberships, including revoked foreign membership. Fixed issuer/subject has exactly one total membership, active owner in e2e-fixture. Connection is revoked display-only, no credential/execution grant. Reseed changes only expires_at and document.expires_at together on exact marker/org/IDs still pending and undecided; preserve issued_at/preview/snapshot/digest/status/decisions. Never resurrect approved/refused/consumed records. Credential key is64lowercase ASCII hex without newline, sha256 of the64UTF8characters, not decoded32bytes; runtime key only at admitted uid503/0600/no-symlink path, never a model read. Administrative revoke retains audit rows and revokes only this issuer/subject's read_only sessions, not the ordinary human revoke path.

## T2 MUST resolve: HTTP listener versus HTTPS client

Read exact caddy_runner_transport_v1.sh SHA30e2f1ce35258d3c10a933ceb72067cbdb952d81f471b5fce8e1c165338f53f6. Generated site at line143 is http://{$ZEOCONNECT_TAILNET_IPV4}:8443; line201 self-test also uses HTTP. Current committed scripts/runner_journey.cjs line11 LOGIN is https://broker.connect.zeo.ac:8443/_runner/signin and login() uses node:https. Therefore this exact T2 draft and current runner cannot complete login: client starts TLS against a plaintext listener. Static protocol contradiction, no network login or secret read used to reproduce it. Harness45/45+23/23 does not cover the real allowed-peer client protocol.

Preserve current HTTPS requirement pending owning Ops/Connect and Architect/Council resolution. Either supply matching reviewed TLS hostname/certificate transport or explicitly amend the transport/client contract and qualify the amended path; UI does not switch to plaintext, disable TLS verification or bypass peer proof. Tailnet tcp8443 grant, public deny, real TCP peer/header overwrite and allowed-peer first-hop proof remain requirements. Current main handler checks request.client.host and exactly one X-ZEO-Runner-Peer against configured runner host; assertions alone are not transport evidence.

Next Ops artifact: seed/issue/revoke lines+fake-host harness using these exact inputs, and corrected selected transport through its existing review path. UI supplies the final four-field journey binding only from an actual installed release/fixture event; no binding or success is fabricated.
