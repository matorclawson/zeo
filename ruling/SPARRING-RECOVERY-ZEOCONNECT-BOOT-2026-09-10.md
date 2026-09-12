# SPARRING RECOVERY NOTE — ZEO Connect seat boot after 2026-09-09 host incident

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING
**Seat:** zeoconnect-sparring (Sparring, ZEO Connect — NOT Runtime Sparring)
**Authority:** Operator directive 2026-09-10, msg_72e65c71-ef22-4fb6-97a7-fb32c3fd39a6, corr_runtime-recovery-20260910
**Scope:** boot verification + queue recovery only. No commission, no merge, no verdict issued this turn.

## 1. Identity, verified

- GitHub account: `profrod-sparring` (live `gh api user` read).
- Relay: `instance_id: zeoconnect-sparring`, `seat_type: sparring`, runtime `zeo-console`, status active, `write_authority: none` (live `zeo relay whoami`).
- Peer Master: `zeoconnect-master` registered and active at the same repo1 base; relay reports `should_spawn: false`. No duplicate seat spawned.
- Sparring inbox: empty at boot (`zeo relay receive`).

## 2. Workspaces, verified at the bytes

- **repo1** (org corpus, reporting lane): `sparring/zeoconnect-repo1` @ `bcb99deebdbdd96fbea427e7e02642d8058c625f`, clean tree.
  **Drift, reported not worked around:** the recovery directive states base `6594bc6b`; the live HEAD is its direct child `bcb99dee` ("Record resumed fleet recovery and first managed Core pair"), and the relay registry itself records `bcb99dee` as this seat's base. The registry and the bytes agree with each other; the directive's text is one commit stale. Treated as recorded drift.
- **repo2** (rodriveracom/zeoconnect, work evidence): `sparring/zeoconnect-repo2` @ `fc82b60c0d22c1e0cf4702142e4459f3ac28e198`, clean tree — matches the directive exactly.
- Original recovery source trees (`~/code/zeroemployeeorg/zeoconnect`, `.../principal-zeo-runtime-recovery-20260907`) are seat-refused (`action_directory_unassigned`). Their evidence was reconciled through refs captured in the assigned workspace instead (§3). Nothing in the originals was, or could be, overwritten by this seat.
- Remote queries (`gh pr list`, branch API) are seat-profile-refused; every claim below is from local refs, not remote memory.

## 3. Recovered queue (content-addressed, per §SHARED-MAIN)

Ground: local refs in repo2, read live.

- **Merged base:** ZEOconnect PRs #1–#4 (Principal zcp1 branches `principal/zcp1/hosted-alpha|hosted-execution-store|changelog|member-loop-20260905`) are all in `origin/main`; tip `fc82b60c`.
- **Recovery branch `recovery/runtime/zeoconnect-d160e3ca-20260910`:** tip resolves to exactly `fc82b60c` — the original tree carried **zero unmerged delta** beyond origin/main. (An earlier `main..X` range against the freshly-allocated local `main` showed full history; that is the directive's "new allocated branches begin from fetched default commits" artifact — an instrument, not real drift. Confirmed by re-running against `origin/main`.)
- **The single in-flight item:** branch `principal/zcp4/native-profile-20260909` (present locally AND on origin), exactly two commits over `origin/main`:
  - `25b386d` Align private member API with released Zeocore native clients
  - `c004d4e` Return selected Docs text in the released client shape
  Its prepared PR body (`~/.local/share/zeo/zcp4-20260909/zeoconnect-pr-body-v2.md`) claims `make verify` green (95 tests, 90.97% coverage) and itself states: **"Normal protected independent review remains required."** That review is this seat's next real work item — after Master prepares the execution queue and the existing Principal directs resumption.
- **Inherited sequencing** (Principal zcp4 resume-receipt, msg_2a60a8fb): "Continue inherited private ZEOconnect B C D and meeting sequencing after catalog work" — downstream queue, owned by the Principal, noted here so the chain is walkable.

## 4. Existing Principal

zcp4 lineage (operator-seated 2026-09-09 to complete zcp3's predecessor queue; receipt msg_2a60a8fb, bound to org `995384e3` / issue182). zcp1 authored the merged ZEOconnect base; zcp4 authored the in-flight branch. **Deciding authority for ZEO Connect remains with this existing Principal** per the recovery directive; this seat reviews, it does not decide.

## 5. Standing constraints acknowledged

- Incident cause accepted as stated (Runtime native test ran a UID-wide pkill; org issue #602). This seat will run **no** process-killing or account-mutating templates, no candidate test suites on this host, and will not restart/terminate/rotate host actors or VMs. Candidate verification goes through Runtime's isolated CI, by request.
- No new implementation commission or merge occurred this boot turn. Sparring attestation scope, as always: consistency with the record — not that bytes are what a summary says they are; every claim above was walked to a live read.

**Next action (queued, not taken):** await Master's prepared execution queue via relay; then independent review of `principal/zcp4/native-profile-20260909` for the Principal, verdict filed in this lane with its ground.
