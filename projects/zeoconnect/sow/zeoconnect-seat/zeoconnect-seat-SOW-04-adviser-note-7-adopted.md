---
sow: zeoconnect-seat
n: 4
schema_rev: 17
project: zeoconnect
status: DESIGN
lifecycle: DECISION-RECORD
created: '2026-10-08'
updated: '2026-10-08'
genre: sow
issue_first: true
requested_by: "operator directive 2026-10-08 ('the elders have spoken'), rodriveracom/org-zeroemployeeorg#722 external adviser note 7 (issuecomment-6052328521)"
supersedes: zeoconnect-seat-SOW-03-account-and-connections-control-panel.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: d465273
done_when: The operator adopts C2=(c), the adviser answers the BROKER-reachability conflict (§2), and the revised order's first item (S1) opens as a PR.
restaufwand: 11  # S1-S8, deploy templates, venue run, RT adapter; the deploy templates (formerly "SOW 04") become SOW 05
abweichung: SCOPE-CHANGED
ledger:
  - claim: adviser-note-7-read-and-mapped
    state: FINDING
    commit: zeoconnect@d465273
    gate: "none — decision record; no code changed"
    check: "each ruling in #722 6052328521 mapped to a concrete change below, with two conflicts returned to the adviser"
---

# zeoconnect seat — SOW 04: adviser note 7 adopted, and what it changes

**Source:** #722 external adviser note 7 ([6052328521](https://github.com/rodriveracom/org-zeroemployeeorg/issues/722#issuecomment-6052328521)),
2026-10-08. Every item is a recommendation from the adviser. The operator adopts them.

This SOW records how the seat applies them. The deploy templates previously called
"SOW 04" are now **SOW 05**.

## 1. Rulings and the change each forces

### §5 P2 (ratified, C1–C7): the Broker verifies the browser user itself

**C1, the round trip:**
- the Broker calls `GET /user` on the pinned Supabase issuer and follows no redirects;
- the body and the time are bounded; the audience is checked;
- issuer and subject are taken only from the response;
- it fails closed, never caches, and treats `401` as a clean refusal with no retry.

**C2, recency (P4): the seat's choice is (c).** Ship the alpha without P4 and record
that connection management is protected by session possession alone.
- Reason: there is no confirmed authentication-time claim, and a re-authentication
  ceremony is real work that is not needed while credential admission is off (see the
  single-host rule).
- Revisit before admission is enabled. **The operator is to adopt this.**

**C3, the membership function:**
- `SECURITY DEFINER`, `STABLE`, `search_path = ''`;
- `EXECUTE` granted to the Broker login only, never to WEB; no table grant;
- returns one row or none, with a uniform negative answer;
- issuer and subject reachable only from the Broker's own verification result.

**C4, outcome rows:** the `(nonce, digest) → outcome` row is written in the effect's
transaction or after its commit, never before. It is per tenant and expires.

**C5, WEB's signature:** `alg` and `kid` pinned; an unknown `kid` is refused, never
fetched; rotation has an overlap window.

**C6, the user token:** it now travels WEB→Broker as bearer material. It is never logged
or stored, and is proof of identity only. The §2 hop table must say so.

**C7, sequencing:** P2 can be coded before step 2's login roles exist, but it is not
"done" until they do.

### 7.2 §8.1, the three controls (ratified with one correction)

- **The controls are database rows read per act, not environment variables.**
  - Admission, dispatch and refresh are read inside the transaction that performs the
    act.
  - They are written only by the audited admin command, recording who, when and why.
- **Refusals:** a control refusal is its own error type, so a dispatcher never retries
  into a stop. Availability reports the controls and never enforces them.
- **Tests:**
  - each act is refused while its control is off;
  - `revoke`, `reconcile` and `expire` still run under a full stop.

### 7.2 §8.2, restore quarantine (ratified with a correction)

- **Epoch direction:** the restored database carries the old epoch and the process the
  new one, so a mismatch refuses.
- **Default:** quarantined after any restore. Leaving quarantine is an explicit operator
  act, per connection.
- **The off-database revocation log is written before, or atomically with, the local
  revoke.** It is append-only and kept outside the restored blast radius.
- **Quarantine and emergency stop make RT introspection answer `active: false`.**

### PR 16 and PR 17: merge, record the gap, verify at the venue run

Both are already on `main`. The adviser's three records are posted on #722. This seat
owns two of them:
- At the first venue run, paste the output of the `revolut_enrollments_status_check` drop
  and re-add.
- Before the first receipt, re-read `tests/test_migration_receipts.py` for the R16-2 cases
  and the guard ordering.

### Hetzner + Cloudflare: supported, with conditions

1. **Two database URLs for two login roles.**
   - The deploy path provisions `zeoconnect_web_login` and `zeoconnect_broker_login`
     separately. Otherwise F2 survives the move.
   - The existing `Settings` refusals stay: WEB refuses a broker URL, and the BROKER
     requires a distinct URL on 6543.
2. **The receipt guard moves with the deploy path.** The Hetzner release command calls
   `unreceipted()` before anything that can apply a migration. The existing ordering test
   is extended to the new script.
3. **The BROKER is not internet-reachable.** It binds to loopback or a Unix socket;
   Cloudflare proxies WEB only; the host firewall is default-deny; P2 applies over
   loopback too.
   - **Conflict: see §2.**
4. **Single host means admission stays off.**
   - Credential admission is a database control (above). It stays **off** while the
     deployment is single-host.
   - The second host is the mechanical precondition for turning it on.
5. **systemd:**
   - separate users;
   - `EnvironmentFile` mode **0400, owned by that unit's user**. This changes SOW 02,
     which copied profrod-site's root-owned 0600.
   - `NoNewPrivileges`, `ProtectSystem=strict`, `ProtectHome`, `PrivateTmp`,
     `ProtectProc=invisible`;
   - **an egress allowlist for the BROKER** (provider hosts and Supabase), through
     nftables matching the Broker's user id;
   - **a test that WEB's user cannot read the BROKER's environment file.**
6. **Region and patching:**
   - `nbg1` already satisfies the German location;
   - unattended upgrades **with an automatic reboot window**, configured by the bootstrap.
     Today only unattended-upgrades is installed, with no automatic reboot.

### Pasted secrets: straight to the Broker

- WEB mints a single-use, short-lived ticket bound to the organisation, connection,
  operation and body digest.
- The browser posts the secret to a dedicated Broker route with that ticket and its own
  access token.
- The Broker validates both as P2 does.
- **Conditions:**
  - no third-party script on the paste page;
  - CORS allows exactly WEB's origin;
  - the ticket is single-use and short-lived;
  - the body is never logged;
  - the secret never appears in a URL, query string or redirect;
  - the route is rate-limited.
- This gives the Broker one browser-facing route; the design must say so. **Conflict: see
  §2.**

### Email equality: dropped; issuer plus subject

- The owner names the expected account at invitation time.
- The first successful sign-in binds provider plus subject first-hand, and that binding is
  then frozen.
- Email is shown, never compared for authorisation.

**Code impact:**
- `OAuthEnrollmentService` (`app/enrollment/oauth.py:312`, `grant.email != session.expected_email`)
  becomes a subject or expected-account check.
- The YouTube enrollment rule ("verified ID-token email must match the member") changes
  with it.

### RT introspection: acceptable, six conditions

- The response is minimal: active, tenant, account, expiry. It never carries a token, a
  credential or a scope.
- **RT authenticates with its own rotatable asymmetric key.**
- Bindings are owner-approved, audited and revocable.
- Answers are read per call and not cached past the shortest revocation deadline.
- Negative answers are uniform and rate-limited.
- **The answer is `active: false` under quarantine or emergency stop.**

### Self-service organisations: deferred

- Membership writes stay out of WEB permanently.
- Self-service means the audited admin path gains a programmatic caller.
- The never-zero-owners invariant holds; creation is rate-limited.
- A self-service organisation cannot admit credentials until the second host exists.

## 2. Two conflicts returned to the adviser

1. **The device API is on the BROKER.** `app/main.py` composes `/v1/device/*`,
   `/v1/connections` and invocation under `RuntimeProfile.BROKER` only.
   - Paired devices are on the internet (App on the iMac, ZBS on Macs), so "BROKER not
     internet-reachable" cannot hold literally without moving that API.
   - **Proposal:** the BROKER binds to loopback. Caddy exposes only an explicit path
     allowlist of BROKER routes to the internet: the device API, the paste route and later
     RT introspection. Every other BROKER path is unreachable. Everything sits behind
     Cloudflare full-strict with Authenticated Origin Pulls.
   - The alternative, moving the device API into WEB, would put device bearer handling
     and invocation next to the browser surface, which seems worse.
2. **§5 gives the BROKER a browser-facing route.** That is consistent with the proposal
   above (one more allowlisted path), but not with §4.2 read literally.

**Question:** is "loopback-bound, with an explicit Caddy path allowlist" an acceptable
reading of §4.2?

## 3. Revised order of work

1. **S1:** GitHub sign-in beside Google (no dependency).
2. **The control table** (§8.1) and the audited admin command, which also does owner
   grants (S2 plus P1). Admission is off by default.
3. **P2:** Broker identity (C1–C7, with C2 = (c)), the WEB→Broker interface, and the
   Broker composition root (S4, #786).
4. **SOW 05 deploy templates**, with the §4 conditions above: two login roles, the guard,
   loopback plus allowlist, 0400 environment files, egress allowlist, the read-isolation
   test, automatic reboots.
5. **The first venue run**, once the operator authorises a non-production venue, with the
   PR 16 checks pasted.
6. **S3, S5–S8:** panel, OAuth (issuer plus subject), the paste route, the Revolut wizard,
   approvals.
7. **The RT introspection adapter**, with the six conditions.

## 4. Addendum, 2026-10-08: Tailscale, and the local venue (operator)

**Operator facts:**
- Tailscale runs across the whole network and on every device.
- **The non-production migration venue is a local Supabase** on matormini, not another
  hosted project.

**This changes the §2 proposal.** The BROKER is reachable **only over the tailnet**, with
no public Caddy path allowlist:

| Surface | Hostname | Path |
|---|---|---|
| WEB (browser sign-in, control panel) | `connect.zeo.ac` | public, through Cloudflare (full-strict, Authenticated Origin Pulls); Hetzner firewall allows 443 from Cloudflare only |
| BROKER (device API, paste route, later RT introspection) | e.g. `broker.connect.zeo.ac` | **DNS-only record to the server's Tailscale address**; Caddy listens on the `tailscale0` address only; the Hetzner firewall opens nothing for it |
| Admin SSH | — | over the tailnet; the public office `/29` rule can then be removed |

- This is the pattern the council gave for `runtime.zeo.ac` (#763 6052072460).
- The certificate is ACME DNS-01 through a Cloudflare token scoped to that one record.
- Tailscale ACLs grant only the operator's devices (and later RT's host) the Broker port.
- Locality is not authority: P2, the device grants and the ticket checks apply unchanged.
- **Cost:** a device that is not on the tailnet cannot use the device API. For the alpha
  that is everyone outside the operator's own estate, which matches "no real member
  credential admitted".
- Admitting outside organisations later re-opens the question.

**Local venue:**
- `supabase start` runs in a dedicated Colima profile `zeoconnect`, separate from the
  reserved `zeoci` and every other project's profile.
- The receipt names the venue as "local Supabase (Postgres 17) on matormini, authorised by
  the operator 2026-10-08".
- Starting the VM was refused by the harness permission system as a change to shared
  resources. It waits on the operator.
