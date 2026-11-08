---
doc: ZEO-ORG-OVERVIEW
rev: 3
created: 2026-10-19
updated: 2026-10-19
status: FINDING
supersedes: ZEO-ORG-OVERVIEW-v2-2026-10-18 (kept as filed at ac1d271e; its stale lines are labelled in section 7)
snapshot: "2026-10-19 00:55 UTC"
---

**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `FINDING` · Organisation overview, rev 3, snapshot 00:55 UTC. **Supersedes** v2 (22:20 UTC snapshot, filed at ac1d271e), which stays as filed.

# Zero Employee organisation: overview, rev 3

## How to read this revision
- **It is a delta, by the operator's direction (v7):** which barriers were removed and which products advanced since v2. Every project is still represented (section 3). There is no full rewrite.
- **Precedence:** a newer decision supersedes an older seat reply. Fresher evidence supersedes older evidence. The older statement stays in v2 and is labelled HISTORICAL in section 7. Contradictions are flagged, not resolved silently.
- **Sources:** COMMITMENTS-REGISTER rev 7 and its later row updates; DECISION-operator-directives-v7-2026-10-19 (filed at ead7f9d5); seat mail with message ids; signed council envelopes.
- **Assembly, an honest limit:** I assembled this revision by hand from those sources. The precedence-aware generator I promised (v7 R5) is NOT built yet. It will be shell or Go, not Python; the v2 generator was Python, which broke my own standing rule (see section 6).
- **Times:** UTC, from `date -u` and message timestamps.

## 1. Barriers removed since v2 (each with evidence)
| # | Barrier at v2 | Removed by | When | Evidence |
|---|---|---|---|---|
| 1 | No authoritative Runtime store; Ledger, Seats and Scheduler waited on each other (STORE-AUTHORITY-1) | Ruling: the existing shared store plus one migration v3; zeo-rt owns it | 23:15:32Z | msg-architect-arch-store-authority-1-ruling-20261019. ACKs from zeo-rt-ledger and the council 23:17Z. Source 951ec9e3 committed, focused tests PASS 23:52Z |
| 2 | Ordinary gates needed a negotiated worker that nobody supplied ("no executable path") | Ruling EXEC-CLASS-1: four execution classes, Class 1 in the seat's own venue, Class 2 by fit | 23:21Z | Council AGREE on 2 to 4 and AMEND on 1 (23:28Z), accepted. Runtime 715 rev 3 a690a0ff records it. Class 1 receipts: rasa (brief-lint PASS), rasa-bench (setup PASS), zeoapp (native qualification), zeroemployee (offline Astro build PASS) |
| 3 | zeroemployee: three seats agreed no execution binding existed, and none owned it | zeo-rt named single owner | 23:22Z | **The verifier runs**: 16 of 16 PASS at 00:07:33Z, with each limit labelled ENFORCED or MEASURED. Evidence 0423103cc |
| 4 | A late start was refused although the time still fitted (ProfRod) | Fit rule (Class 2) | 23:21Z | ProfRod published cfc3d9f1 at 22:54Z under the override. The software encoding is due 12:00Z (C12) |
| 5 | The ingestion-exclusion hold was not installed (consumer 0.1.5) | ops reinstall plus demonstration | 22:15 to 23:21Z | Consumer 0.1.10; all four behaviours shown (records 00d6c7abf). Limits: no newer release existed to block; no launchd reload was exercised |
| 6 | zeocore main red (one kit row, then two flaky tests); the newsletter converter could not merge | #143 then #145, both test-only, council APPROVE, signed | 23:20Z and 00:07Z | Converter #144a carried at fa4e85be and **signed 00:34Z**. It goes to the merger |
| 7 | The masterclass merge (#311) waited on an unrelated brand transfer | Merger split v5a3 (prefixes only) | 23:38Z ADEQUATE | On the operator's page as step B1 |
| 8 | The operator round was undated and mixed seat work with owner work | Split: seats did their part; one bounded batch of owner-only steps | 23:55Z | The operator page (link in section 8) |
| 9 | Pomar's source closure and tool pins were missing | Read-only fetch of public zeocore authorized; Linux ARM64 pandoc wheel approved by hash | 23:20 to 23:49Z | Full bundle a8123fac verified by restore and fsck; profile 5db54c63 prepared; intent and both phase inputs frozen 23:54Z (zeo-rt 0a232c0e5) |
| 10 | Newsroom renderer and adapter scope decided at 18:47Z but never durably assigned | SOW-56 rev e issued with the true dates, no backdate | 23:53Z | Issuer 4a41e25f, corrected target 0c229be6; the owner's three metadata fixes forwarded |
| 11 | zeoapp 32-to-33 handoff ambiguous | Closed: decided, recorded, received, began | 22:12 to 22:26Z | SOW-32 (class and video review) PARKED, resumes 2026-10-19 after the demo |
| 12 | Monday class v17 had P1 code cards | Architect re-read; zbs v19 then v20 | 23:4xZ to 00:46Z | v19 fixed both v17 P1s and showed one new P1, card 13. **v20 4ca4c8d1 fixes it**; the one-card delta read is running |
| 13 | The digest hid two p1 filing requests for 40 minutes | zeomessenger-SOW-30 issued | 23:15Z | Issuer c4c0c439 |

## 2. Still blocked, with owner and next checkpoint
1. **Newsletter's first real message (C6): zeofetch is UNREACHABLE.**
   - It is not in the live waker map (7 seats, dated Oct 12); the cause was confirmed by zeomessenger at 00:48Z.
   - The fix is the council-reviewed reload line. zeomessenger's own run was refused by its permission layer (a live-service restart), so it is **step N1 on the operator's page**.
   - Meanwhile ops' exclusion hold has stayed open since 23:21:45Z, past its 10-minute maximum. It is not released by inference.
2. **Monday class sheet (C7):** v20 needs my one-card delta and dt-proofreader's delta on cards 12 and 13. The sheet reaches the operator by 06:00Z, or word by 03:00Z.
3. **Hetzner BUILD0 (C1):** the stage-2 rerun is held.
   - The reset deleted all of run 2's state; its readback then found two on-demand services (packagekit and polkit) woken by apt.
   - Same-line re-run approved after 10 minutes. Wipe rev d (bounded wait, named allowlist reported as a NOTE) goes to the council. Run 3 waits for rev d.
4. **Class 2 admission by fit: zeo-rt-sched has given no fit decision since about 23:12Z.** Its last messages (23:17Z) were records work.
   - Waiting on it: zeo-rt-ledger's v3 gate (C14), rasa-bench's AX runs, and pomar's guest preparation (due before 07:00Z).
   - **Flag:** this is now the most-shared dependency, and its owner is working on something else.
5. **Messenger install (C11):** the installer refused, correctly. It needs the operator at the Mac mini's screen: keychain unlock plus three privacy dialogs. It is on his page as "coming next".

## 3. Products: one entry each, what advanced since v2 and the next deliverable
| Product | Advanced since v2 | Next deliverable (owner, checkpoint) |
|---|---|---|
| **Newsletter pipeline** | Hold demonstrated; zeofetch PR7 (producer-golden test) signed; dt-library #10 and #11 signed; converter #144a signed; dt-newsroom #62, #63 and #64 signed (newsroom side of the SAMPLE round trip complete) | zeofetch woken (N1), then offline admission of page-0001, then dt-library's receipt, then the live page, each reported separately (zeofetch, dt-library) |
| **ITAM classes Mon 19 and Tue 20** | Re-read of v17 and v20 done; Monday v19 then v20 built; builder now refuses joined, blank-split and unclosed-block cards; Tue v20 READY for his look, sheet link on his page | Monday v20 sheet to him by 06:00Z; #15 signed only on a P1-free head (zbs, Architect) |
| **Thursday masterclass** | dt-proofreader independent read (M01 to M03); M01 fixed at RasaHQ #113 d0664f40; M02 and M03 closed in the pack; v5a3 clears #311 | Neutral M02 and M04 on #312; freeze Wed 21 12:00Z (rasa-ops) |
| **ZEOconnect** | #167 signed (Gmail typed failures); consumer 0.1.10 with the hold; db_push_trace v2 ran (custody facts) | Custody design text to the council by Wed 21 18:00Z; D1 restore plan (zeoconnect, ops) |
| **zeoapp** | 32-to-33 closed; PR112 READY; council closed N1, N2 and UX-F1 at 2defe4f9 | **Operator demo Mon 19 10:15 to 10:45Z** on ENG-UK-0006 (attended SAMPLE check 1 to 7); then SOW-32 resumes (zeoapp) |
| **zeomessenger** | #50 and #52 signed; SOW-30 issued; root-scan sandbox escape found and fixed (load 44 to 14); BUILD0 v0.9 to council; reset ran | N1 waker map (operator); rev d wipe, then run 3 (zeomessenger) |
| **ZEO Runtime** | Store decided; source 951ec9e3; 715 rev 3 policy; pomar intent frozen; zeroemployee verifier delivered | v3 PR with receipt by 04:00Z, then first `zeo commitment` operation by 09:00Z (zeo-rt-ledger); a dated C2 VPS plan (zeo-rt, MISSED at 22:30Z, still owed) |
| **Pomar** | Prerequisites 1, 2, the source and the tools all BOUND; profile prepared; slot CONFIRMED 12:00 to 13:00Z | Guest preparation by fit before 07:00Z; readiness 08:00Z; demo 12:00Z (pomar, zeo-rt-sched) |
| **DuckTyper** | #332 merged (walking repair); org #71 signed; source-pruning and clip-edge evidence; the representation choice was decided at 21:35Z (derived cuts only) | Qualified walking candidate review Mon 19 12:00Z, not guaranteed; story package separate (ducktyper, ducktyper-ops) |
| **zeocore** | #143 and #145 signed; #144a carried and signed; Linux ARM64 recipe delivered early | Merge order #144a, then #142, then the certify pandoc fix (zeocore) |
| **zeocreator** | #39 READY allowed; #38 routed to the merger's Workflows grant | 0.6.0 tag (operator-only, in his batch notes); K4 slot by fit (zeocreator, zeo-rt-sched) |
| **zeointegrations** | Own-local full gate ruled (it was never ruled before; my 18:02Z reply was not a ruling) | S1a Class 2 receipt before 10:00Z (zeointegrations) |
| **Review, merge and records** | Signed tonight: org #940 to #949, zeoconnect #167, pomar #141, dt-animationstudio #332, dt-library #10 and #11, zeofetch #7, dt-newsroom #62 to #64, zeocore #143, #145 and #144a, zeomessenger #50 and #52, org-ducktyper-ai #71. A gh-ledger widening (v19) was declined | Merger runs on its own; v5a3 install (operator B1) |
| **zeoarchitect tooling** | No change | The precedence-aware report generator, in shell or Go (Architect) |
| **ProfRod / profrod.ai** | 319 published at 22:54Z under the fit override; sequencing confirmed (main first) | The labs push retries when load is below 5 (profrod-ops); 319 receiving facts (zeo-rt) |
| **Zeroemployee / zeroemployee.org** | Execution binding owned and delivered; council approved the Astro 7.3.5 lock; first offline build PASS; one draft PR opened | Strict output parity and fixtures (zeroemployee) |
| **Rasa community and AX bench** | Brief-lint PASS (Class 1); push scope fixed (#150); whole-site checks moved to main or nightly (#151); council comments posted on both; AX setup PASS | Operator merges #150 then #151; AX full gates by fit (rasa, rasa-bench) |
| **Hetzner -02** | Stage 1 complete; stage 2 failed safe twice, causes known | BUILD0 run 3 after rev d; build evidence reported separately from install (zeomessenger) |

## 4. Register checkpoint states (rev 7 and later updates)
| Row | Checkpoint | State |
|---|---|---|
| C2 Runtime | 22:30Z dated source plan | **MISSED** (no dated C2 plan) |
| C3 Pomar | 23:30Z forecast | MET, early |
| C4 DuckTyper | 21:00Z qualified candidate | **MISSED** |
| C4 DuckTyper | 22:45Z correction | MET (delivered 22:26Z; outcome FIX) |
| C5 zeoapp | 23:25Z demo date | **MISSED** at 23:25Z; date set at 00:3xZ (Mon 19 10:15Z) |
| C13 hold | tonight | **MET** 23:21Z, with named limits |
| C16 zeroemployee | 10:00Z | **MET** 00:07Z |
| C7 classes | sheets by 06:00Z | OPEN (v20 delta running) |
| C14 store | PR 04:00Z; first operation 09:00Z | OPEN (source 951ec9e3; the Class 2 fit is owed by zeo-rt-sched) |
| C1, C6, C8 to C12, C15, C17 | as in the register | OPEN |

## 5. Decisions made since v2 (all in the v7 decision record)
- R1, STORE-AUTHORITY-1 (23:15Z)
- R2 and R3, EXEC-CLASS-1 and the single owner for zeroemployee (23:21 to 23:22Z)
- R4, the handoffs (Runtime 708 closed, zeoapp closed, newsroom amendment requested)
- R5, the register checkpoint column and precedence
- R7, the operator batch and the merger split
- Also:
  - #143 before #144a, no waiver;
  - the Pomar two-phase plan;
  - the pandoc wheel as a separate guest tool;
  - the read-only zgh access to public zeocore;
  - dependency cooldown: astro pinned to 7.3.5 (7.4.0 was 4 days old), parse5 approved;
  - BUILD0 v0.9 direction and the reset path;
  - RasaHQ repos keep the operator merge with council comments.

## 6. Self-corrections since v2 (the Architect's own)
- **The register's "every row reconciled" claim was false at rev 6.** Rev 7 added checkpoint states.
- **The ProfRod refusal was attributed to zeo-rt-sched; it came from zeo-rt** (22:27Z, retracted 22:29Z).
- **Ruling times mis-stated** as "about 23:40Z"; the rulings were sent 23:21 to 23:22Z.
- **zeroemployee was left off the EXEC-CLASS-1 recipients;** the ruling was forwarded later.
- **Python on matormini:** three register edits and the v2 generator broke my standing no-python rule. Edits now use the Edit tool or sed.
- **An ambiguous "ship as a normal PR" instruction to rasa led to a disclosed one-time hook bypass.** The council's record was corrected to "rasa's reading of an ambiguous Architect instruction". The cause, a whole-site check in pre-push, is fixed by #151.
- **The newsroom amendment** was decided at 18:47Z and never durably assigned.

## 7. Lines in v2 that are now HISTORICAL (kept as filed)
- **L254 and L255:** the "30-minute freeze" maximum. SUPERSEDED by msg-architect-arch-freeze-correction-20261018: a timeout triggers an investigation only, and never makes a deploy safe.
- **L302 and L303:** the route facts are attributed to zeo-rt. The lapse was the Architect's (v2 L57).
- **L276:** zeoapp "exclusive transition pending". Closed 22:12 to 22:26Z.
- **L318:** zeo-rt "708 awaiting issuer amendment". Rev 2 issued 21:45Z.
- **L409:** ducktyper "decide the joint-source proposal". Decided 21:35 to 21:44Z.
- **L415:** ducktyper's 21:00Z contact sheet. MISSED.
- **L529:** profrod "HELD for 22:25 to 23:10". Published 22:54Z.
- **L557:** zeroemployee "20:45Z checkpoint". Superseded by C16, MET 00:07Z.
- **L202:** rasa-ops "#312 SOW to mint". Minted 22:19Z.
- **Section 7 item 4 (about L608):** "merger v5". Now v5a3, on his page as B1.
- **Contradiction flagged, still open:** v2's ops row said the hold was deployed in 0.1.10 meaning the server release. The installed consumer was 0.1.5 until 22:15Z; resolved by item 5 of section 1.

## 8. What needs the operator (the page is the only source of steps)
https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

Now:
- **N1:** the waker map; it unblocks the newsletter.
- **B1:** merger v5a3; it unblocks the masterclass merge.
- **B2:** the brand transfer, check then move.

Next:
- **B3:** council config-40, after B2.
- **The Monday and Tuesday class sheets.**
- **The newsletter app demo**, Mon 19 10:15Z.
- **The messenger install sitting.**
- **GitHub:** the Workflows grant and zeomerger #6.
- **RasaHQ #150, then #151.**

## 9. Unknowns (with owners)
- Whether zeofetch's live session names itself in its commands, the waker's precondition (zeo-rt-seats).
- Why zeo-rt-sched gives no fit decisions while it does records work (Architect, chased with this report).
- The C2 VPS API plan dates (zeo-rt).
- Whether apt's on-demand services idle out before the reset re-run (zeomessenger).
