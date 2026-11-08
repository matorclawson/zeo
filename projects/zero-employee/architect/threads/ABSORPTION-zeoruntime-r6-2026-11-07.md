# Absorption report: external council zeoruntime R6 (defects 6 and 7, org identity registry)

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

From: the Architect (verification fork), read-only. Return: `zeoruntime-council-r6-20261107.zip`, sha256 ddbfd6b8f3b71d6fe22f375037b63a37e3d9b08d796e8dde59631612f37ba83b. A copy is in external-council-zeoruntime-return-20261107/.
- **It answers:** our R5 reply (7f74d425, included unchanged under architect-review-r5/).
- **Candidate:** a595ea7637a631f99d150030182d5d4889869097. Incremental base: 61eeb2d0.

Nothing was pushed, installed, or run as root. No account, image, seat, mail or operator page was touched. The zip was extracted into its own empty folder, and Python ran with -I. Evidence is in zeoruntime-r6-review-20261107/ (repro/ and catalogue/).

## 1. Provenance and replay: exact and clean

- **Checksums:** all 3,566 SHA256SUMS lines pass. CANDIDATE.json claims: native_qualified false, pilot_accepted false, deployed false, production_inventory_imported false, provider_login pending_zeoconnect_protocol.
- **Cumulative patch** (sha256 bd2107ca…) on canonical 532d43af, and **R6 incremental** (sha256 7860887a…) on 61eeb2d0: both apply cleanly.
  - Both give tree `e951a1eaedc29187e9c2356eccd3a0c7c8be38f7`.
  - `diff -r` against the shipped zeoruntime-src is empty.
  - All 3,289 paths match in bytes and modes.
- **Bundle:** verifies with complete history. HEAD is exactly a595ea76, tree e951a1ea, and 61eeb2d0 is an ancestor. The history is still rooted at the parentless import 902fe9a8.
- **Canonical main:** `rodriveracom/zero-employee` main is still 532d43af, read with `git ls-remote` and fetched into a scratch clone.
  - GitHub reports the canonical name as `rodriveracom/zeoruntime`; zero-employee redirects to it.
- **Replay onto canonical history:** clean. In a scratch worktree, `git cherry-pick 902fe9a8..a595ea76` onto 532d43af applies all 10 commits with no conflict.
  - The result is scratch head `75416f565dffd54363a526bbcac51e123a64159a`, tree e951a1ea, identical to the candidate.
  - Its merge base with canonical main is 532d43af.
  - Authors are kept. The committer is the scratch identity, so the hashes differ from the bundle.
  - The real landing should be the same replay done by the PR author.

## 2. Gate (Mac mini, non-root, private 0700 TMPDIR, GOTOOLCHAIN=local, GOPROXY=off, the cached Messenger module, no pin change), on the replayed head

- **`gmake verify RELEASE_BASE=refs/canon/main`: exit 2.** 108 packages ok, and the tree was clean after.
  - The only failures are the two pre-existing sow-mirror selftests: `cmd/zeo TestOrgToolsMirrorSelftestIsWired` and `internal/sowmirror TestOriginalEightSelftestCases`.
  - These are the same two failures as on 532d43af, R4 and R5. **No new failure.**
- **Stages after verify-go:**
  - **verify-release-fragment: exit 0, against the real canonical merge base.** This closes the R5 note.
  - check-test-host-safety exit 0 (ADVISORY lines only), verify-no-python exit 0, verify-large-files exit 0.
- **General CLI integration test** `TestSeatUsersAdministrativeDispatchIsRefused` (-race): PASS.
- **Focused race:** exit 0, with 93 top-level and 132 subtests passing. All 33 skips need root.
- **Vet:** exit 0, including cmd/zeo. The Linux arm64 build passes.

## 3. Defects 6 and 7 and the nit on this head (repro/defects-6-7-8-and-catalogue.txt)

- **Defect 6: fixed.**
  - Real dscl re-checked read-only: `dscl . -read /Users/rodbot ZeoNoSuchKeyProbeR6` → rc 0, stdout 0 bytes, stderr `No such key: …`.
  - With a fake that answers the same way, plus a full-record read showing a GeneratedUID and no such key, `exactAttribute(…"PrimaryGroupID","69001")` returns nil and issues exactly one `-create`.
  - The full-record GeneratedUID line shape matches real dscl on this Mac (staff, everyone, rodbot, _zs-zeocouncil, sharepoint group).
- **Defect 7: fixed.**
  - Setup: a fake directory with only the group `_zs_qual_69001` (reserved GUID), no user, and both rows `creating`.
  - `removeRegistered` treats the user as absent, which needs a successful non-empty namespace list. It deletes only `/Groups/_zs_qual_69001` after the GUID check, leaves `staff` and `rodbot` untouched, empties the rows, and tombstones both GUIDs.
  - The cleanup gate no longer calls a full `Account()`. `group_created`/`user_created` are journalled from inside `provisionAccount` through `accountEffect`.
- **Nit:** fixed. imageCleanup returns `ErrRefused` for an invalid UUID (qualification_mutation.go diff).

## 4. Identity registry review (user_registry.go 766 lines, cli.go, controller.go, qualification_mutation.go, user-registry.md)

**Can anything delete or alter an existing account that is not a reserved disposable one?** By reading, no.
- Deletion exists only in `deleteQualificationRecord`. It requires the name prefix `_zs_qual_`, a successful namespace listing, and a GeneratedUID equal to the reserved GUID.
- Its callers, `removeRegistered` and `CleanupTestIdentity`, add more requirements: class `test`, not protected, name `_zs_qual_<uid>`, and uid 69000-69999.
- `registeredCreate` refuses `existing` and protected records.
- Mutations occur only through `provisionAccount`, and only for seat or test reservations. The collision checks there are unchanged.
- One residual: if a reviewed catalogue labelled a live account's exact name and GUID as a `seat` record, `provisionAccount` would complete that record's missing attributes. Validation cannot see that, because it does not compare against live accounts. The catalogue review and the pre-install audit are the guard. Recorded as an observation for the council.

**Is audit truly read-only?** Yes.
- `AuditUsers` reads org-identities.json and users.json, and runs `dscl -list/-read`, `scutil --get LocalHostName` and `system_profiler`. It takes no lock and writes nothing. The CLI only encodes the report.
- Behavioural evidence: our ENG emulation ran the candidate's `AuditUsers` through an ssh proxy that fails on any command other than those reads, and it completed.
- users-plan reads only its draft. org-chart reads (audit, registry, Account readback).
- `zeo seat users users-install` and `users-cleanup` print `seat.read_only_surface` and exit 20.

**Defects found** (in the R6 response draft):
- **Defect 8, high: identity state trips the legacy fence.**
  - `users-install` creates `/private/var/db/zeo-seat-access` (StateRoot) and writes org-identities.json, users.json and users.lock there.
  - Step B now also locks and journals there.
  - `authorizeLegacyAt` (legacy.go) treats any non-empty StateRoot without registry.json as `seat.registry_missing_with_retained_authority`, and refuses **every** legacy launch and wake.
  - Repro `TestZZDefect8IdentityStateTripsLegacyFence`: a scratch root with only users.json → `seat.registry_missing_with_retained_authority` for an unregistered seat.
  - **Today's exposure is nil:** the installed `/Users/rodbot/.local/bin/zeo` (a7bf4aa6…) has 0 occurrences of the fence string, while an R5/R6 build has 1. But once identities are installed, any R4+ zeo build installed on the Mac mini stops all 50 legacy seats.
  - Because users.json tombstones are permanent by design, the folder can never return to empty.
- **Defect 9, low: audit cannot check a draft catalogue.**
  - `audit` reads only the installed catalogue (no `--draft` mode). The "fresh read-only audits from BOTH machines before accepting the first catalogue" that the council's own docs require is impossible with the shipped tool.
  - A missing catalogue reports `DRIFT` with an empty differences list, not a distinct not-installed state. Repro: `zeo-seat-access audit --host-uuid D472…` → `lstat …/org-identities.json: no such file or directory`, `RESULT USER-REGISTRY DRIFT`, exit 20.
- **Observation: each run consumes its reservation.** A test reservation is tombstoned whenever its rows are removed, even if a record was never created. A second step B run needs catalogue revision 2 with a new pair (69002). This is documented in user-registry.md; we record it so the operator knows a failed run means a new revision.

## 5. Catalogue import (unrun): `org-identities-r1.json`, sha256 fea9d8334ec07e766af33a3a577a53774b5ff60a4d595ad57ef03d0c8fdc02bf

This file's sha256 equals the candidate's canonical `Digest(jsonBytes(c))`. It passes the candidate's own decoder and `Validate()`, per `TestZZCatalogValidates`. `users-plan` would give next IDs service 461, seat 65100, test 69000.

- **Hosts:**
  - Mac-mini `D472ECF5-C8EC-50C9-B503-678EBC5DD8DE`;
  - ENG-UK-0006 `164D783C-F886-52B5-BCD7-4E8F08864C8C`, read over ssh.
- **33 records:**
  - All 31 USER-REGISTRY.tsv rows as class `existing`. Mac: 7 users and 3 groups. ENG: 13 users and 8 groups.
  - Each row's GUID was read live, read-only, with dscl on its own host, and every live ID equals the TSV.
  - The company's three ENG accounts, `security` 501, `securityteam` 401 and `itsupport` 402, are `protected: true`. Like every existing record they are observational only.
  - Empty or `?` since values became `unknown: not recorded at creation`.
  - The cross-host 501/502 overlaps use the candidate's explicit exception, and `rodbot` repeats as existing on both hosts.
- **One reservation:** `_zs_qual_69001`, Users and Groups, Mac-mini only, class test, UID=GID 69001, with user GUID `13DEBB5A-F63E-4670-9EEC-2D7F1235D4AA` and group GUID `B7F135FF-3644-4402-A6B0-F552E236A8B8`.
- **50 seats, planned and unbound** (no GUIDs, never installed):
  - They come from the 53-seat candidate registry REGISTRY-INPUT-53.json (sha256 8fb42081…). That is ORG-CHART.json's `registry_source`; the chart, sha256 243e4c91…, lists 54 observed seats.
  - inbox_id is the registry's mailbox_id; all are unique.
  - Repositories were read from each seat checkout's git remote (upstream, else origin) and normalised to GitHub's canonical `full_name`. matorclawson forks map to their parent.
  - Three are renamed on GitHub: `zeobroadcastingstudio`→`rodriveracom/dt-broadcastingstudio`, `zeroemployeeorg/zeocreator`→`ducktyper-ai/dt-creator`, and `zero-employee`/`zeoruntime`→`rodriveracom/zeoruntime`.
  - The ops seats use their subfolder checkouts: profrod-ops→profrod-site; rasa-ops→RasaHQ/rasa-community and rasa-community-resources; zeoconnect-ops→org-zeroemployeeorg. pomar-cc→zeroemployeeorg/pomar was read over ssh.
- **Omitted, 3 seats, with no repository resolvable:** `ducktyper-ops` (empty folder), `pomar` (ENG folder is not a git checkout), `zeo-rt-seats` (no folder, unoccupied).
  - Seat mappings are immutable once installed, so we did not guess. They can be added in revision 2 once reviewed.
- **Audit, candidate code, read-only, against this catalogue:** both hosts **OK, 0 differences** (repro/audit-mac.txt, audit-eng.txt).
  - Mac used real local dscl. ENG used the same reads over ssh BatchMode as rodbot.
  - The shipped `audit` cannot do this (defect 9), so the candidate's `AuditUsers` ran from a scratch test on a scratch root. The only change was a scratch bypass of the root-owner gate on those scratch files (repro/scratch-owner-bypass.diff); the comparison code is unchanged.
- **69001 live recheck at 22:14:57Z:** unused on both hosts. That covers user, group, any user's primary GID, processes, and any `_zs_qual_` record. `/private/var/db/zeo-seat-access` is absent on the Mac.

## 6. Operator scripts (prepared, NOT RUN)

Inputs are in zeoruntime-r6-stepb-20261107/:
- zeo-seat-access `3c6e8fe91682e215bed49ff9fb1274be7aa9392a7d0dc3dc37928281e0d226f0`
- seataccess.test `a7ef0d3f357351c6a05cc3da63e83eae30b6009a95f7098a0fa1673bd8697f53`

  Both are built `-trimpath` from replayed head 75416f56, tree e951a1ea.
- plan-69001.json `010d2e4ab84e99d3a1a8be2a3369a8570142ea2eb761372e990d521ef22a221e`. It passes the candidate's `NativeMutationPlan.validate`: Mac-mini, 69001/69001, implicit groups 12, 61, 100, 701 and 702.
- qualify-macos.sh `97054304c3817be0b374447b71ea60fb5d608eac478d596b14a6ef3df80d28ea`, the council's driver, unchanged since R5.
- org-identities-r1.json `fea9d833…`.

| Script | sha256 | Runs as |
|---|---|---|
| ZEORUNTIME-R6-USERS-INSTALL-2026-11-07.sh | 7344d8ca137caa0fdacb1382c5e42af0c46e0095e870e1a1d70bb5d48fcbfd16 | sudo |
| ZEORUNTIME-R6-STEPB-2026-11-07.sh | d39bb6649be13a4909ab636f11910746bef4647983bb21b43d0eb1c34b9e75c9 | sudo |
| ZEORUNTIME-R6-FINAL-AUDIT-2026-11-07.sh | 604cfd2cadeff100e59da7d45d75690a5c569503ff9333e4327fba0f103fbbdc | rodbot, no sudo |
| ZEORUNTIME-R6-USERS-CLEANUP-2026-11-07.sh (reconcile path, only if step B leaves records) | 4012a5ce22e145448d0554ed3c15d6ada0e0959088e1945f52a66e30c5fc5b62 | sudo |

What every script does:
- checks venue, host and UUID;
- checks each sha256 before and after copying into a new root 0755 folder under /private/var/db, with binaries at 0555 and the plan or catalogue at 0400 in a 0700 `w/`;
- reports any leftover without ever unmounting or deleting;
- copies its evidence to `run-*` beside the inputs;
- ends with exactly one `RESULT <TAG> OK|FAIL <reasons>` line.

Per script:
- **Install** refuses if StateRoot already exists. After installing, it checks the installed catalogue's hash and the audit.
- **Step B** additionally:
  - requires the installed catalogue to be exactly revision 1;
  - refuses if either 69001 GUID already appears in users.json (reservation used → revision 2);
  - rechecks 69001 live;
  - runs `qualify-macos.sh --mutations`;
  - requires every native claim, the post-cleanup `USER-REGISTRY OK`, no live test rows, and the final audit OK.

Tested as non-root: syntax checks pass; each script prints exactly one FAIL line (not-root, or no installed catalogue). With only the root check removed, install passes all prechecks up to the root-only mktemp.

**Order and hold:** Install, then Step B, then Final audit; Cleanup only on a step B FAIL with records left.
- **Defect 8 decides whether to run Install at all.** It is safe with today's installed zeo, but it plants the folder that will stop all 50 legacy seats as soon as any R4+ zeo build is installed on the Mac mini.
- Recommendation: hold Install and Step B until the council fixes defect 8. If the operator runs them anyway, record "no R4+ zeo on Mac-mini while StateRoot lacks registry.json" as a standing rule.

## 7. Next steps

| Step | What | Who |
|---|---|---|
| A | Done: provenance, canonical replay (clean), full gate, CLI integration, defects 6, 7 and the nit verified fixed. | Architect |
| B | Send defect 8 (high), defect 9 and the observations. Draft: RESPONSE-to-external-council-zeoruntime-r6-2026-11-07.md. | Coordinator reviews; council fixes |
| C | Catalogue r1 built and validated; both-host audit emulation OK. The 3 omitted seats need reviewed repositories for revision 2. | Architect, with seat owners |
| D | Install, Step B, audit and cleanup scripts prepared, unrun, held on defect 8. | Operator runs on the coordinator's go |
| E | Unchanged: guest C and D on Pomar; provider login waits on zeoconnect's protocol. | pomar seat with the council; zeoconnect |

**Commits:** none in any real repository. Scratch only: zr6/r with worktrees `land` (replayed head 75416f56), `p1`/`p2` (patch applications, uncommitted) and `v` (bundle head plus scratch tests and the owner-bypass patch, uncommitted).

## Addendum, 22:18Z: HOLD and answer packaged

Architect decision: users-install and step B v3 are HELD on defect 8 (identity state in /private/var/db/zeo-seat-access trips the legacy fence of any R4+ zeo build). Standing rule until fixed: no zeo build from this council line is installed on the Mac mini. Answer RESPONSE-to-external-council-zeoruntime-r6-2026-11-07.md set ACTIVE; zip 9b3dbbe3 (catalogue not included); operator sends as Do 327.
