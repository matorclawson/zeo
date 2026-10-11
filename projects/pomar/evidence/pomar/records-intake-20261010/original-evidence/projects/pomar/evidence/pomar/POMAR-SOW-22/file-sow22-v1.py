from pathlib import Path
import shutil,subprocess,json
p=Path(__file__).resolve().parent;c=p.parents[1];r=c/'org-pomar';assert not subprocess.check_output(['git','-C',str(r),'status','--porcelain']);head=subprocess.check_output(['git','-C',str(r),'rev-parse','HEAD']).decode().strip();assert head=='a0d670c240cb3dcb48c649ceed1e0ec79e1fb833';e=r/'projects/pomar/evidence/pomar/POMAR-SOW-22';e.mkdir(parents=True,mode=0o700)
for f in p.iterdir():
 if f.is_file() and f.suffix in {'.txt','.json','.log','.go','.sh','.py','.diff'}:shutil.copy2(f,e/f.name)
shutil.copytree(p/'named-inputs',e/'named-inputs')
s=r/'projects/pomar/sow/pomar/POMAR-SOW-22-exact-peer-reviews-lock-delivery-and-cli-merge.md';assert not s.exists();s.write_text('''---
sow: pomar
project: pomar
n: 22
rev: 1
schema_rev: 17
created: 2026-10-09
updated: 2026-10-09
supersedes: 21
requested_by: "operator directive 2026-10-09 for personalised zmsg updates, actual peer feedback work and continued SOW filing"
status: RESTING
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/release-cli-20261009T1800Z/merged-source
branch: detached-accepted-main-be3e27f2
last_host: ENG-UK-0006
last_head_sow_repo: a0d670c240cb3dcb48c649ceed1e0ec79e1fb833
last_head_work_repo: be3e27f216d9c345d8c2468291bb4932de4132e4
restaufwand: 5
abweichung: DISCOVERED-WORK
standdown_cause: EXTERNAL
standdown_ground: "CC owns the reproduced remaining PTY repair; gold publication belongs to Rod; protected transport and existing implementation queue remain development work"
next_three_acts:
  - "ZMAIL_INSTANCE=pomar /Users/rodbot/.local/bin/zmsg inbox; review a delivered repaired108 exact head under the normal shared reservation before changing the BLOCKED verdict"
  - "git -C /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/release-cli-20261009T1800Z/merged-source rev-parse HEAD HEAD^{tree}; use the owner-selected exact release source/version for build qualification and later actual download checks, keeping gold publication with Rod"
  - "Continue SOW14 package-overlay full preflight, ordered independent source artifacts and per-operation locked PyPI wiring; qualify changed behavior under the shared native reservation and use Ledger's exact Recorder/import intake only once supplied"
ledger:
  - claim: pr108-error-path-hang-reproduced
    state: FINDING
    commit: 0285806e8d632d8033472bd396ccf0602cd66e31
    check: "go test -p2 -race -run TestReviewerFiniteDeadlineFailureCannotHoldFinalClose ./internal/seatterm -> expected FAIL after bounded screen wait; same fixture owned endpoints close and Attach drains in cleanup"
  - claim: source-repair-focused-reviews
    state: FINDING
    commit: f90f65d5b946e60dc3931228d46b38e11fbd5227
    check: "per-head race checks109,110,111,112 PASS;109 staleness-only-disabled and111 unique-key-only-disabled regressions fail for claimed behavior; exact heads and commands retained in evidence"
  - claim: cli-source-integrated-with-real-independent-review
    state: SHIPPED
    commit: be3e27f216d9c345d8c2468291bb4932de4132e4
    check: "zgh API107 merged true by rodriveracom; review5475086635 APPROVED on08e99496; main tree1b51b42b85c9a6fcbdfda0514f9ecc4667fb7d35 equals qualified08; publication not claimed"
  - claim: newsroom-original-and-export-bytes-accepted
    state: FINDING
    commit: c3f6f2fff79fafe0c1a01cd03497db6e3ad62e1f
    check: "named records bytes Git blob SHA, SHA256 and size match; two SHA256SUMS lines match; actual ParseLock returns618 unique hashes and internal/pypiproxy race count2 PASS; live guest integration not claimed"
---

# Exact peer feedback acted on, with source acceptance and release kept distinct

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** RESTING

Execution model AGENT. This additions-only record supersedes the missing-input and source-review holds in SOW21 with actual observations. All peer messages use zmsg. Personalised initial and result updates were sent to CC, Ledger, Runtime, Architect, ProfRod, App, DuckTyper, ZBS and Newsroom; the new zeomessenger seat received its relevant transport/ownership introduction. No GitHub peer comment or review was submitted. Source originals and their worktrees were not edited/fetched/reset/cleaned. Technical reviews were made in our independent detached copies, using immutable Git objects and API-matched file bytes.

## Five requested technical source reviews

- **108 / 0285806e8d632d8033472bd396ccf0602cd66e31: BLOCKED.** Owner tests run by this reviewer, `go test -p 2 -race -count=3 ./internal/seatterm`, pass and the old PTY input/disconnect bug is repaired. A separately added meaningful failure fixture remains red: a stream accepts zero deadline resets at admission but refuses the finite write deadline. Its unread net.Pipe peer holds the screen writer mutex. After the bounded screen wait expires, synchronous `send(Close,nil)` waits on the same mutex and Attach cannot return ErrTeardown to let its caller close the stream. Fixture waits for an actual Write and actual finite-deadline call; child only prints x and exits. Cleanup closes only our endpoints and drains completion. CC received the full tiny fixture, SHA and bounded-error repair requirement in zmsg pomar-review108-finite-deadline-20261009-v1. We did not signal any existing host/VM/actor process.
- **109 / 40956efd849a6567ddc6db637217420ea870843b: PASS.** Race/count2 cmd/pomar and internal/agentenv pass. Declaration digest plus current source/image/agent/archive/hosts/capabilities are compared before reporting running success or starting. Unsupported source roles refuse rather than vanish. Disabling only the staleness condition through an owned Go overlay causes stale running source/provider and created-profile tests to fail for actual false success. Existing incarnation and workspace are retained on refusal; no multi-source or guest admission is asserted.
- **110 / c71f6cbab6c9870304853db2d7fe200a9a18158b: PASS.** Race/count2 internal/seatdecl passes. Narrow change requires one work source and at most one records source; other source/identity/destination/permissions constraints remain. Recorder direction makes records optional; it grants neither direct records writes nor implemented multiple-source carry.
- **111 / 891f626be5339078d53eeeba3f173f4b0b055fd2: PASS.** Race/count3 internal/seatdecl passes. Guard traverses every JSON object/array, rejects decoded ASCII keys given twice with case folding, rejects non-ASCII keys and bounds nesting, then retains unknown-field/EOF checks. Independent location tests cover duplicate, mixed case, escaped duplicate, non-ASCII and unknown keys. Disabling only uniqueKeys makes declaration/catalogue and location duplicate/case/escape/non-ASCII regressions fail; unknown-field refusal remains. Location test files are separate owned reviewer fixtures, not a published source change.
- **112 / f90f65d5b946e60dc3931228d46b38e11fbd5227: PASS, delta on 40956efd only.** Race/count2 cmd/pomar, internal/agentenv, internal/seatapi and internal/seatdecl pass; cmd/pomar-agent-host compiles and has no test files. Owner configuration supplies seatHere, executable startup validates its name/seatRoot, report carries it, seat up rejects missing/mismatched host before creating or starting. Optional -here is a caller expectation. Tests cover absent host binding, a caller claiming a matching seat location on a different configured host, and no flag at the right configured host; refusal creates/starts zero.

Every verdict was returned with Reviewed-Head and Review-Verdict by zmsg. These are focused native Go technical reviews, not GitHub independent APPROVED, full reviewer make verify, same-UID caller exclusivity, distributed fences or organisational handover. CC's reported full native gates remain owner evidence. The eventual integrated usage must retain `-records REC -classes FILE [-here WHERE]`; immutable107 did not prematurely advertise handlers it did not contain. Both normal shared reservations used the existing lock/load0.67 per core and two Go workers. First waited63seconds and held90seconds; second waited about3minutes and held31seconds. Both released normally. Global UID504 log append refusal was recorded on our stderr, not fixed by permissions or lock bypass.

## Actual CLI merge changes the release next step

At20:33:28UTC Rod's existing rodriveracom identity actually APPROVED review5475086635 on08e99496a76e18eed5f99a24548eac1f95e37f9f. At20:33:40UTC107 merged by rodriveracom as be3e27f216d9c345d8c2468291bb4932de4132e4. Main tree1b51b42b85c9a6fcbdfda0514f9ecc4667fb7d35 equals the fully qualified08 tree. The signed merge object was reconstructed from the public API payload/signature with exact original Git hash matched and retained in our owned object store. Source integration is now real, superseding the earlier independent-review hold; no reviewer impersonation or protection change occurred.

A clean detached accepted-main continuation checkout is prepared at work_worktree above. Existing qualified compressed candidates/manifests remain unchanged and stamped08, including release.json SHA9588bc48a16257f083ecd6788a89817e0548f2cac9712b3bea54006b1c69f614. No version/tag/draft/gold Release was created or published. RULING467 reserves actual gold publication to Rod. Exact accepted source/version build qualification and actual released-download/install checks remain before calling this a released product; equal source tree does not relabel old candidate provenance. App and affected peers received the merge correction. Permanent daemon, CI service, accounts, keys, runner pins, runtime actors and production rendering were not changed.

## Named Newsroom input is now independently received

Canonical records c3f6f2fff79fafe0c1a01cd03497db6e3ad62e1f, projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-05, were read through the existing zgh wrapper only. uv-6054093b.lock is210164bytes/SHA1c77f8c28fc1a91a43840961e6a9c5f2a6ecfbb533edf9ee3a13ad26dfc3c1d9; requirements-locked-6054093b.txt is55967bytes/SHA9f968dfe43470d1dc77e29beabc5162f992bd8f49d92f2b9ed7b0f1aa859e065. Git blob identities and exact bytes agree, and those two entries match the delivered SHA256SUMS. Other listed owner verify logs were not independently rerun or all fetched.

Independent structure check finds64 pinned packages,618 hash options/618 distinct digests, hatchling1.32.4. A test using the actual delivered requirements bytes calls current Pomar ParseLock and gets618 entries; whole internal/pypiproxy race/count2 passes. Raw uv.lock is preserved as original; derivative export and toolchain/source6054093b recipient0e707d22 bindings are retained separately from later owner-reported merged948341f2. Records branch remotely preserved is not canonical main integration. This fixes missing bytes; it does not wire the live guest proxy or execute upstream download/guest sync/build/wheel/database/migration. Newsroom was told the exact result and that offline staged verified artifacts remain acceptance. Eight PostgreSQL tests and migration receipt stay unexecuted, not borrowed PASS.

## Ownership, records route and next implementation work

Ledger confirms local directory org-pomar is an alias for origin https://github.com/rodriveracom/org-zeroemployeeorg.git, not a separate Pomar organisation. Existing SOW headers already name canonical org-zeroemployeeorg. Future destination is mem-zeroemployeeorg, not active yet. This branch remains records/continuation-runner-lifecycle-20261007 with local immediate commits. Recorder alone will write future memory repositories. Ledger will supply exact Taildrop Git-bundle intake from ENG-UK to its matormini importer and explicitly said not to send it yet. No speculative transfer, alternate push, documents-in-message-body filing, source history rewrite or directory move was attempted. A final head-only note goes to Ledger after this immediate commit; sealed independent restore is local durability, not Recorder integration.

Ledger's new zeomessenger routing notice was read and active seat checked. Messenger client/server/wake/council requests now go to zeomessenger; records/importer/Recorder remain Ledger's; messagelog stays reserved to Runtime. Current zmsg client already works; no wake, DNS, daemon or installation operation was added.

Runtime/CC split is recorded exactly: Runtime owns minting/importer design and host authority; Pomar owns protected guest/controller transport/helper. Shared-UID socket is not exclusive caller proof; no new handover ID exists. Protected transport design and negative-caller/revocation binding tests precede controller interface qualification; no speculative privileged provisioning follows. Runtime retains generation/provider-uncertainty transaction and predecessor action-access revocation/retained signing work. ZBS's fresh e05c64b5/treee29b56e8/assets70008c26 owner-run285+2/class-ready30 matches our frozen contract but stays under its ruling hold, with no Pomar class admission. App's actual bounded helper691.821959s PASS and explicit non-containment/non-liveUI limits remain owner evidence. ProfRod's frozen pair/readbacks were not retargeted.

Existing SOW14 queue remains concrete: complete decoded package-overlay/archive preflight before filesystem mutation using the pinned Swift archive API; ordered independent per-repository source pins/artifacts/destinations and immutable incarnation bindings; owner-side per-operation frozen PyPI hash allowlists over the existing controller/vsock boundary, including revocation/cache/no-cross-operation-leak checks and later real guest acceptance. New source review and input receipt advance that queue; no generic egress, credential copying or production rendering switch substitutes for it. Retirement semantics and organisational handover remain distinct.

## Preservation and resource release

Checked free space first: about349GiB available at61percent used. Prepared private backup /Users/rodbot/zeo/code/pomar-recovery-20261003/zmsg-peer-review-preservation-20261009T2018Z preserves current five heads plus exact merged107 Git objects in a small incremental bundle, complete prior public base/ordered chain, actual worktree administration/indexes and separate untracked reviewer fixtures. Independent public restore strict/full fsck passes and1256 tracked-file comparisons pass. Unique fixtures, incoming/outgoing receipts, logs, negative-control overlays and delivered private inputs are copied before any removal. A patch or .git link alone is not recovery.

After both reservations completed and exact owned-cache/worktree lsof observations returned no open files, released206143488 allocated bytes of our reproducible Go cache, afterward0, and removed our five finished detached review copies through git worktree remove. Force applied only to explicitly matched owned untracked reviewer fixtures after byte-preservation/verification; production tracked files were unmodified. Originals, provider/seat state, foreign files, existing seals and qualified compressed assets remain. The accepted-main continuation checkout stays clean/available. No VM or host workload was stopped for this review. Private records delta/full independent restore and new seal follow this filing; the dated seal records actual verification, not a backdated completion claim. Large reproducible SDK/images/caches are not copied.

All decisions/ruling-requests this session are filed in the SOW chain: yes. Resume at exact repaired108 delivery, accepted-source release preparation and SOW14 bounded implementation queue, with the future Recorder intake as a distinct owner-provided transport step.
''');print(s)
