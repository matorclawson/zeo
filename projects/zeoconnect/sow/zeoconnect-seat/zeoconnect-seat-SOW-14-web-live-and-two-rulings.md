---
sow: zeoconnect-seat
n: 14
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-10-12'
updated: '2026-10-12'
genre: sow
issue_first: false
requested_by: "the operator: 'go push and deploy now!' (in session), and 'Go: push and deploy' relayed by the Architect (msg-architect-20261012T010818Z-b065f0), for WEB only; the operator's rulings on the billed class and service-user grant custody (ans_88bc5db936fb79ae)"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: dad7a178a8a84134e176157782923ff3bb3112f4
done_when: "1.3.0 is frozen and built; WEB has an operator membership; the Broker is deployed only as the 1.4 build after the proof stages"
restaufwand: 5
ledger:
  - claim: zeoconnect-web-live
    state: DONE
    commit: rodriveracom/zeoconnect@dad7a178a8a84134e176157782923ff3bb3112f4
    gate: "the operator's go, WEB only"
    check: "this record's readbacks"
  - claim: zeoconnect-billed-class
    state: RULED-APPROVED
    commit: rodriveracom/zeoconnect@dad7a178a8a84134e176157782923ff3bb3112f4
    gate: "the 1.3.0 freeze PR"
    check: "projects/zeoconnect/design/contract-proposals/1.3.0-billed-image-generation-draft-8.md"
---

# zeoconnect seat: SOW 14. WEB live at connect.zeo.ac, and two operator rulings

## 1. WEB is live (2026-10-12)

This is the first production deploy, a named transition (SOW 12 §5). It covers WEB only, with no Broker and no key (the Architect, `ans_1ff211b05dd5b560`).

**Release:** `0.1.0a1` from zeoconnect main `dad7a178a8a84134e176157782923ff3bb3112f4`.
- **Install:** a wheel plus a hash-locked requirements file, installed with `pip --require-hashes` into `/srv/zeoconnect/releases/0.1.0a1-dad7a178a8a8`, root-owned and read-only. `current` points to it.
- **Manifest:** `release.json` records the wheel's and requirements' sha256.
- **Hashes:** wheel `7f2e5f49e3fe6796fd7ebfa1843d5e31a8608f67f08ff6eda8c0b51cef1b6a17`, requirements `cc3deaea920154de2acd97dec3bee344cf9fac91ec7b6c10c3fc553096b08017`.

**Steps, in order:**
1. The receipts and production-version guard (`scripts/deploy_hetzner.py`) passed.
2. `supabase db push` applied the 24 receipted migrations to `zeoconnect-production`, which had none.
3. The two vault signing secrets were generated inside Postgres: session `58cf1539-01dd-4746-97e3-91a00641efa2`, authorization `4f47a264-0520-48a2-9fd6-178920f7c3ca`. These are references, not values.
4. `zeoconnect_web_login` was given login, with a password generated in memory and never printed. It is not superuser and has no `bypassrls`.
5. `/etc/zeoconnect/web.env` was written over SSH stdin, mode 0400, owner `zeoconnect-web`, with 10 keys, including admission off and both providers on.
6. Caddy runs with the reviewed Caddyfile, byte-identical to `deploy/hetzner/Caddyfile`. `zeoconnect-web` and `caddy` are enabled at boot. `zeoconnect-broker` is disabled.

**Two fixes:**
- **(a)** The host lacked `python3.14-venv`, which was installed.
- **(b)** Cloudflare zone `zeo.ac` had `tls_client_auth` (the Authenticated Origin Pulls toggle) **off**, while `origin_tls_client_auth/settings` reported it enabled.
  - A packet capture showed Cloudflare completing TLS without a client certificate, so Caddy refused it as designed, and Cloudflare reported 520.
  - Setting `tls_client_auth` to on fixed it, as SOW 02 designs. Other hosts are unaffected, because the certificate is only offered when an origin asks.

**Readbacks**, from outside, through Cloudflare, about 01:30 UTC:

| Check | Result |
|---|---|
| `GET /` | 200 `{service: zeoconnect, status: alpha}` |
| `GET /healthz` | 200 `{status: ok, database: supabase}`, after the runtime-identity gate confirmed `zeoconnect_web_login` |
| Google sign-in | `/signin/start` gives 303 to the project's `/auth/v1/authorize`, then 302 to `accounts.google.com` with the operator's client id |
| GitHub sign-in | the same, then 302 to `github.com/login/oauth/authorize` with the operator's client id |
| Broker routes on WEB | `/v1/connections`, `/v1/device/authorizations`, `/v1/operations/…:invoke` and `/v1/github/topology` all give 404 |
| `broker.connect.zeo.ac` (tailnet) | 502 |
| Broker service | inactive and disabled; nothing on port 8200; `broker.env` empty |

**Next for WEB:** a person needs an organisation membership before the control panel is usable. That is the Architect's and the operator's to direct.

## 2. The operator's rulings (2026-10-12, about 01:21 UTC, via the Architect, `ans_88bc5db936fb79ae`)

- **Q5, paid provider calls through a budget:** "Approve (Recommended)".
  - The billed class, 1.3.0 draft 8 (org `5335416a`, sha256 `72cf8aeb…`), freezes and is built.
  - LLM chat, draft 8 (sha256 `26fa4090…`), follows.
  - "Cut it now" still holds: no product uses it until it runs as its own `zs-` service user and the class has its door draft.
- **Q6, a service user's grant:** "Named file (Recommended)".
  - The grant goes in a 0600 file inside a 0700 directory owned by the service user, under `client-access-one-command-proposal.md` §9 and §2.
  - It is opt-in, never a fallback from a failed Keychain read, and qualified by RT on the real account.
  - zeocore builds the backend, and has been told.

## 3. Next

1. The 1.3.0 freeze PR, zeoconnect's next PR.
2. 1.4.1 draft 3 (the `mator-pr` corrections, RT's P1 and P2, the Architect's three lows).
3. The `mator-pr` source in the recording double, after 1.4.1 freezes.
