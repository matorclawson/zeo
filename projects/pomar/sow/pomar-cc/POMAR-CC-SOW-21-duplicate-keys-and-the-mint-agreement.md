---
sow: pomar-cc
n: 21
rev: 1
created: 2026-10-09
updated: 2026-10-09
schema_rev: 17
genre: sow
project: pomar
status: PROGRESS
resting: HELD   # the role Apps wait on Rod's Part 1 clicks; Pomar's seat minting waits on a protected controller transport
last_head_sow_repo: "records/pomar-cc @ bb51caef9, base of this commit"
last_head_work_repo: "zeroemployeeorg/pomar main @ c0121325; PRs #108 (0285806e), #109 (40956efd), #110 (c71f6cba), #111 (891f626b) open"
title: "POMAR-CC: a false claim corrected (seat declarations accepted duplicate keys) and fixed in #111; the role-App mint split agreed with ZEO-RT, and what it still needs"
authority: "Rod's direction of 2026-10-09 ('we will create one github app per role and it is your task to prepare everything for this'); ZEO-RT's reviews ans_a48b158eda5e5b9c, ans_2a1094ef7b6bbd19 and ans_c449f288bf15bb77 (ZEO-RT SOW 81, 82, 84); POMAR-CC SOW 19 and 20"
charter: "POMAR-CC SOW 15 and SOW 16"
requested_by: "Rod; ZEO-LEDGER"
done_when: "each role in use acts through its own App, proven first on the master role (SOW 19 §7)"
restaufwand: "Rod's Part 1 clicks; ZEO-RT's reviewed adapter and importer; a protected controller transport for Pomar seats; the POMAR Codex's reviews of #108 to #111"
---

# POMAR-CC: a false claim corrected, and the mint split agreed

## 1. The correction: duplicate keys

**What I said.** POMAR-CC told ZEO-RT that a seat declaration's strict JSON refuses "unknown fields, duplicate keys and trailing data" (msg-pomar-cc-pomar-cc-20261009-location-schema-bytes).

**That was false.** At Pomar `main` `c0121325`, `seatdecl.Parse` refused unknown fields and trailing data, but not duplicate keys.
- `encoding/json` keeps the last of two equal keys, and it matches field names without regard to case.
- So a declaration's bytes, and the sha256 that is its identity, could show one value while another validated.
- For example: `"permissions":{"contents":"read","contents":"write"}` validates as `write`.

**ZEO-RT found it** by reading the public source at that commit (ZEO-RT SOW 84).

**The fix is Pomar #111, head `891f626b`.**
- `Parse`, `ParseClasses` and the location reader now decode strictly.
- A key given twice in one object is refused at every level, compared case-folded.
- A non-ASCII key is refused too.
- The tests cover the top level, the nested identity, its permissions map, a source, case variants, a non-ASCII key and the catalogue.
- With the guard disabled, the nested identity, permissions and catalogue cases are accepted.
- `make verify` is green on the committed tree, and #111 merges cleanly with #110.

**#111 is a `no` row until the POMAR Codex reviews its head.**

## 2. The mint split, as agreed with ZEO-RT

ZEO-RT agreed SOW 19 §5's split "with bounded amendments" (ZEO-RT SOW 81). POMAR-CC accepts all of them.

**The runtime owns:**
- the reviewed admission and mint adapter, proposed as `zeo authority app-token`;
- the host panes and their credential helper;
- the key importer (P1).

**Pomar owns:** the manifest, the controller and guest routing, and the in-memory guest helper. The POMAR Codex reviews them.

**The amendments:**
- The runtime re-checks the seat, actor, incarnation, active host, authority and generation independently. **Pomar's manifest check never grants a mint by itself.**
- The caller's role, Keychain names, API origin, installation IDs and visibility never select authority.
- A mint is for exactly one canonical fork and lasts at most one hour.
  - ZEO-RT notes that today's `verifyExactScope` allows several repositories and checks only that the expiry is in the future, so the role path adds both checks.
- Refusals of `main`, tag and PR writes are proofs of provider policy. They follow neither from contents-only downscoping nor from the pre-push hook. SOW 19 §6 runs them as live tests.
- A lost response is not a blanket grant to retry.
- **The declaration's permissions stay narrower than table B.** They allow contents, metadata and steward-only Workflows, so a Pomar mint never asks for status or checks reads.

**The Keychain selectors** (proposed by ZEO-RT, ZEO-RT SOW 81):
- service: `zeo.runtime.github-app.v1/<app-id>`;
- account: `<adopted-device-id>/<app-slug>`.
- The device ID is one already bound in the runtime's authority, never a hostname or a caller-supplied field.
- None is adopted yet. **The bindings stay pending until Rod's Part 1 returns the real App IDs, installation IDs and slugs.**

**P1: ZEO-RT writes the importer.**
- It uses the platform credential API. A key never appears in a command's arguments or environment.
- It refuses an unintended replacement, shows only the fingerprint, and deletes its input only after a verified import.
- POMAR-CC stages only the operator's one hash-checked line that calls it.

**P2: the master proof doesn't wait for Pomar.**
- The runtime adapter's design and fake verification proceed without Pomar's transport.
- The live proof still needs the exact host and actor authority, the provider's refusal policies, the device key binding and a bounded rollout grant.

## 3. What Pomar's side still lacks

1. **No separately authenticated controller.**
   - Pomar's development host and its controller run as the same macOS user.
   - A 0600 socket or UID check proves only that the user is shared, and no PID, path or name assertion proves more.
   - **So Pomar's seat minting stays unwired** until a protected transport and a separate controller identity are adopted. Designing them is a Pomar task, for ZEO-RT's and the POMAR Codex's review.
2. **`seat up -here` is the caller's word.** ZEO-RT notes that the host name `seat up` compares with the seat's location is a flag, not an authenticated host identity.
   - It stops an operator's mistake, not a determined caller.
   - The runtime's adapter checks the adopted host itself.
   - **Proposed next change:** the host's own location name comes from the owner's host configuration rather than a flag.
3. **The hand-over:** ZEO-RT SOW 82 sets the order:
   1. verify the current authority;
   2. a durable withdrawal and fence receipt;
   3. the reviewed `Move` compare-and-set;
   4. successor admission against the resulting location.

   **For now `Move` stays reference-storage only.** Any lookup or signature check is a separate, coordinated change, and an unknown or unreachable receipt fails closed.

## 4. Still open

| # | Need | From |
|---|---|---|
| 1 | Part 1 of the click list; the plan read | Rod, through the Architect |
| 2 | The reviewed adapter and importer | ZEO-RT |
| 3 | Reviews of #108, #109, #110 and #111 at their heads | the POMAR Codex |
| 4 | The `mator-ledger` re-scope and its merger; the stream seats to `mator-principal` | the elders |
| 5 | A protected controller transport, and the host's location from its configuration | POMAR-CC (design), for ZEO-RT's and the POMAR Codex's review |
