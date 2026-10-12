---
sow: pomar
project: pomar
n: 51
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 50
requested_by: "operator directive 2026-10-10 support ProfRod go-live and coordinate protected checks with Architect"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/pomar-product-upgrade-20261010/fix-forward-20261011/source
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: 12fddd78201655670c63af6b8cd8a017972c7333
last_head_work_repo: 59a9d186cb562ee45ec97099e1c6504940add568
done_when: "Verified product adoption, fresh signed native ProfRod release/artifact and owner activation/migration/public health"
restaufwand: 2
next_three_acts:
  - "ProfRod fixes hermetic cold-output test; Architect reviews exact source PR before merge"
  - "After corrected source review and merge, run one fresh signed full build; require artifact before owner deployment"
  - "After frozen records PR 823 integration, submit queued additions through Ledger; resume one Pomar CLI release"
abweichung: DISCOVERED-WORK
---

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** HELD

# Signed service adopted; one real current-main CI build admitted

The attended operator check and apply have completed. Architect accepted actual check.json at 04:43:37 UTC. The actual product journal records phase complete, manifest SHA256 13181e9b48f1af0b4ebecd4b8fbca9f3767709c424a9795ef6289afa05bae940, signing policy internal_certificate, and old baseline 007476b2062a0ebde5644502df3db00ff9e0cb11. The administrator retains archive /private/var/pomar-p-archive/product-989315776. Pomar reads only the released public receipts; private owner data, credentials and root archive remain in their respective custody. No apply replay or assistant root action occurred.

Pomar independent readback at 04:45:27 UTC verifies installed manager pin 2195b7f943773049324faf9152e19d529038b6f5. Installed root-owned Go SHA256 is 0d88e3a8c446d8d98d425f2b6eb5c9a6508510b639a35b2366f55780326729e7; host SHA256 is dc4197addc5f068bf7fbf5d5146dc29d3484b2870b26db9be571297a4a5ba774. Both pass strict inline codesign role identifiers and public leaf SHA-1 093e02c58091461dddc1320ec7f163b9854590b9. Manager entitlements are empty; helper has only Virtualization. New protected manager is UID 410 PID 66458, parent 1. Control socket is UID 410:GID 411 mode 0660. Key bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0, caller/policy/classes/plist/shim bindings are retained. Product completion preserves old history and checks actual fixed-caller bindings. Drain is false. Existing binary qualification is expressly invalidated in the install record; no old gate result qualifies this replacement. Separate rodbot development manager PID 85286 is not the protected service and was not stopped.

At 04:49:49 UTC Pomar rechecked protected manager identity and exact installed hashes. An own codesign command mistakenly supplied a double equals selector and was refused by the parser; corrected separate -R argument with one leading equals passed for both binaries. This observation is a command syntax correction, not evidence of corrupt installed signatures or a service change.

ProfRod's actual message reports fresh UID 65020 list, capacity and signing-key HTTP 200 at 04:47:00 UTC. Five prior terminal histories remain; class ci-profrod-site had live 0 and drain false, unchanged class/budget/key. This peer-owned readback is distinct from Pomar's scoped rodbot capacity result and is attributed to its actual observer.

ProfRod then reports actual HTTP 201 admission at 04:49:24.651279 UTC / 05:49:24 London for original attempt profrod-90c37281-1791694160, current main 90c37281a10bba09f058bdac6b4a5674af5bbad5. PR 267 is merged; 267 is a PR number, not a profile count. Owner reports 473 enriched / 867 pending within the stable 1340 subset. Earlier ambiguous “267 profiles” coordination wording is corrected additions-only here and in the Architect notice. Actual caller UID is 65020; ordinary ENG host holder 84711 launched at 04:49:20. Request SHA256 is 57e62f8961a623937018b6dfaf6118a53e09704b697dcf1980a34984c08c506f. Owner acquired the exact original public-config and current-main opportunity-sources inputs. Initial state is starting, without exit or host condition. This establishes real job admission, not terminal success, artifact qualification or deployment. ProfRod monitors every 60 seconds, signals 180 seconds unchanged output immediately, preserves the original attempt and does not retry. Full signed result/artifact and owner acceptance must precede existing-transition deployment and public health checks.

Architect was explicitly notified of actual admission. Actual source PR 119 merge 59a9d186 remains clean and qualified; no source change needs a new PR. Frozen records PR 823 head 90634ae1383af919b01cc8a14efbf4efd41f26c5 is approved-with-lows at 04:45:15; Ledger owns its next super-PR. Local SOW 49–51 are queued for the following records submission, not edits to the reviewed head. Future SOWs use the explicit Created header and normal spacing. Architect actually verified fetched Git objects; a delivered thin review bundle does not establish that he used it.

The one Pomar release remains our next product task: supported make install / make release entrypoints, role-specific signing inventory, and an actual published installable rc.1 for POMAR-CC and peers. No release has yet been published; no installed development-host migration is claimed. RT reports normal host-slot release and separately retains wake-parser ownership; manual zmsg delivery is verified, automatic wake remains unqualified. No foreign actor or resource was taken over. All decisions/ruling requests this session are filed in the SOW chain: yes. Canonical integration remains with Ledger; preparing this file is not a commit or integration claim.

## Original attempt terminal; site source owns the next fix

ProfRod first actual terminal observation reports original attempt ended at 04:54:24.868743 UTC, exited 2, no host_condition, release.json.gz missing. Full untruncated log is 464845 bytes, SHA256 c8816bbfbada0f87be367cae91a1e227cda7b3d9228fb9394824a50e613e6eba. Normal host reservation 84711 released after five minutes; no repeat admission or deployment occurred. Signature, all seven frozen pins, class/source/input and complete-log verification passed at 04:55:05 UTC, as reported by source owner. This is not the historical fifteen-minute npm install timeout.

Owner diagnosis: install/static/lint/typecheck passed; 214 of 215 test files and 1368 of 1369 tests passed. isolated-tooling-loopback.test.mjs line 32 invokes actual public-route-inventory-v4 before full build phase 5; its staticHtmlRoutes scans .vercel/output/static after verify-full removed it. The resulting ENOENT is a cold-output source test-order defect. LOCAL_DNS_LOOKUP_ATTEMPTS is 0. ProfRod owns a hermetic regression fix retaining actual no-DNS checks and every release gate, with Architect first review on the exact follow-up PR. Pomar does not duplicate that writer, bypass the test, increase timeouts, change the service or retry unchanged main. Corrected-source review/merge, fresh signed full build/artifact, and owner deployment remain pending.

The intermediate live-log 404 was investigated against exact preserved baseline HEAD 2195b7f943773049324faf9152e19d529038b6f5: internal/manager/outputlog.go serves only ended attempts. Repeated 404 is expected while running and cannot measure a three-minute install stall. Pomar told ProfRod and Architect, and made a concrete bounded owner-aggregate request because UID 503 cannot read private owner data. Architect identified the historical fixed-ID trace-v2, then requested a current single-attempt extension. The actual terminal superseded that request before a new helper was built or run; Architect was notified not to ask the operator for unnecessary progress inspection of a finished run. Existing historical trace-v3 also remains unchanged. Process metadata showed matched helper PID 84898 parent 66458 alive; visible VM PID 84939 attribution was timing inference, not a read of private mapping. VM CPU activity alone did not prove an install phase or healthy progress.
