---
sow: zeo-rt
project: zero-employee
n: 690
rev: 1
supersedes: 689
schema_rev: 17
created: 2026-10-16
updated: 2026-10-16
requested_by: "Continue persistent finite reader source; receive agreed fixture lifecycle v7 and actual source gates"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: bc6c62e7f30453977460a48801589ad347729b0d
last_head_work_repo: bc6c62e7f30453977460a48801589ad347729b0d
status: CLOSEOUT
lifecycle: RECON
done_when: "Publish first finite supervisor SOURCE with build-only receipt, agreed fixture PURE result and actual poke/brand gate outcomes, without native reader execution or installed adoption"
restaufwand: 0
restaufwand_unit: bounded_supervisor_source_and_receiving_step
next_three_acts:
  - "Fix poke688 Council P2 projection overflow in source691 with257-seat and10001-history regressions before any installed migration"
  - "Obtain exact reader-supervisor/fixture source review, then implement reviewed native worker/backend and fixture adapter"
  - "Publish normal fork PR with exact qualification and scoped Council verdict; keep input/installed migration held"
---

# First persistent supervisor source and actual receiving receipts

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: CLOSEOUT for this source/build/receiving component.

sow: zeo-rt#690. DELIVERY binds evidence/zeo-rt/sow690-20261016. This is NOT
a completed native reader or native qualification. No worker backend, actual
bootstrap proof, native Mach clock binding or integrated fixture adapter exists
yet; there is no installed/caller mapping, operational absence or allowlist.
The source component was compiled/vetted ONLY, never executed against a
fixture/process. Source review precedes target fault/native qualification.

The proposed Darwin-only readerproc supervisor uses three os.Pipe pairs:
request/stdout and private bootstrap fd3, with stderr an exclusive private
regular file. No os/exec stream-copy adapters. Child-side copies close after
Start; parent bootstrap closes after one framed write. Pollable deadlines
must be accepted before Start. Startup1s; one outstanding request250ms starts
before acquiring its slot and covers write/read/decode/clocks; exact8192-byte
nativewire framing, nonce/schema/kind/sequence/context and parent-clock brackets.
The exact executable runs one fixed internal mode with no PID/buffer selector
argv; environment carries real receiving HOME and fixed PATH/locale, no claims
or provider credentials. Receiving still must independently enforce real HOME.

Config consumes only an immutable launch PID/parent/UID port, not mutable
fixture exec.Cmd or any fixture Wait/signal capability. Full canonical fixture
birth/RUID/context comes from Runtime's qualified witness and must be
independently checked by the future worker before ACK. The clock port has NO
default and is constrained to reviewed native same-host Mach-continuous
primitive; it cannot be supplied by a wall-clock conversion/subprocess or
unbounded PID-query callback. Both actual ports and their target bounds remain
UNIMPLEMENTED/UNQUALIFIED. Doubles or declarations cannot adopt them.

Produced executable pin includes exact full SHA/size/absolute path. Source
measures owned single-link regular executable bytes with NOFOLLOW/NONBLOCK
opened descriptor and path/inode rechecks; compares worker ACK to exact Cmd
PID/parent, native identity/context/image and clock bracket; rehashes after
ACK and cleanup. This is shared-UID drift detection, not adversarial isolation
or independent executable attestation. A rebuild needs a new produced pin.

Reader starts in its own group but cleanup signals ONLY its exact owned
Cmd.Process. Exactly one goroutine owns reader Cmd.Wait, with1s positive-join
bound; no EOF wait and no fixture Wait operation. Protocol/deadline/concurrent
failure poisons this reader, returns explicit qualification-only UNKNOWN and
conservatively retains even if immediate reader Wait completed, so inherited
pipe lineage cannot be silently released. Unjoined Wait or image drift retains;
the outer admitted wrapper must publish/reconcile that custody, not just report
cleanup. There is no retry/replacement in this component. Complete is only a
raw ordered-pair predicate, never the full native gate or operational absence.
Actual signal/pipe-grandchild/blocked-write/partial/no-ACK/stuck-call/Wait-never
faults and interrupt coverage remain NOT_RUN until exact source/receiving review.

Actual source library build original rt690-native-transport-build-v3,
group55416, OWN504 ENG real HOME,2CPU/1GiB/2GiB/300s,
19:40:03–19:40:07Z: CGO0 go build ./readerproc0, go vet ./readerproc0,
native0/normal_release exit:0/quiescent/no deadline/retention/unresolved.
Seven inputs pinned by manifest
1b804286705be7ce4539827178aa8067f4275ce03d8217ce6b676da11c012090.
NO candidate function/worker/fixture/native call executed. V1/V2 preparations
NOT_ADMITTED: final source follows owner's immutable launch port, not Cmd
ownership. The nativewire dependency is exact689; its required P2 is CLOSED
by independent SOURCE APPROVE zc-rt689-nativewire-bc6c-v1. Reader binding still
requires its own review; optional schema P3 was not silently folded into the pin.

Fixture owner agreement ans_65c6257592c57f9c requires one LAZY fixture-owned
Wait, starting ONLY on explicit post-poller-join/post-zombie-contrast request,
so no premature zombie reap. No second cleanup signal/Wait for unresolved
original; immutable PID/parent/UID launch value; canonical birth from qualified
native observer; reader and fixture receipts separate. Exact contributed
source4b6f7f9d788d40c7cb83482e5306ec9cde16d242 has24 manifest pins checked.
Runtime static receiving fit accepted for PURE scope only. Fixture constructor/
writer remains owner's, with one Cmd.Wait site and context-bounded
Completed/Reaped/Success receipts. This does not certify its native constructor.

ONE requested PURE test-mutations original
rt690-rasa-bench-4b6f-mutations-v1/group56105,2CPU/1GiB/2GiB/300s,
19:43:45–19:43:57Z:9classifier controls0, one expanded baseline including six
injected lifecycle tests0, EIGHT expected test/message-bound assertion kills,
native0/normal_release exit:0/quiescent/no deadline/retention/unresolved.
All nine log hashes and expected FAIL names/messages independently checked;
no panic/build/race/timeout/no-tests earns kill credit.15 proposed file pins,
inputmanifest3f1593f814a563b5faeb85e56673fd421f796810231a48f77760d7e69b0cecdf.
No extra repeated baseline, native constructor, fixture subprocess, target
query, worker/native or provider execution. Source/receiving review remains
required before integration/native target faults. Owner received actual return
rt690-v7-4b6f-actual-pure-pass; old816 source remains immutable.

Before this record was committed Council returned
zc-ax-nqc-v7-4b6f-v1 STATIC SOURCE APPROVE WITH REQUIRED P2. Implementation
is correct, but the new lifecycle guards are NOT assertion-proven: double-Wait
and signal-after-Wait mutations panic in non-idempotent fakes (INVALID), and
eager-Wait mutation times out while the lazy assertion races. The existing
runner covers only eight transition mutants. Owner successor must add
idempotent callback closes, deterministic lazy gating and L1/L3/L4 exact
test/message-bound mutations. Runtime56105 PURE PASS does NOT close this P2.
V7 fixture binding is HELD; source690 only proposes the compatible immutable
port and compiled standalone supervisor, not an adopted fixture adapter.
Council's added pure/race/build checks are attributed independent evidence,
not Runtime native execution. The exact verdict copy is retained.

Poke688 exact productecd0cabf810206cb8e0371cde2fa98dc8b0a7df2 full gate now
COMPLETE. Original rt688-seat-poke-exact-gates-v2/group35833,
19:01:53–19:32:22Z,2CPU/4GiB/4GiB/2400s: receive0, changed-package races0,
verify-publish0 at exact base1739985e, make verify0; native0/normal_release
exit:0/quiescent/no deadline/retention/unresolved. Full original121183-byte
result and four hash-matched logs retained; this is an UNSIGNED qualification
record, not a publisher/signing/adoption receipt. No fake HOME in Runtime gate.
Council's scratch-HOME checks are attributed Council evidence only.

Independent scoped SOURCE APPROVE zc-ze-seatpoke-ecd0-src-v1 covers ONLY
closed nil-host command and NO installed migration. Required P2-1: unverified
typo-seat257/latest and10001/history overflow can break the whole seat view.
Next691 must preserve main seat/event output with a named poke audit GAP and
bound/collapse refusal projection without deleting the append-only audit.
Also address migration3 backup/rollback docs, cancellation comment and null
versus[] inconsistency. No caller/prompt/input port exists; no live poke or
installed schema/service change. Any source descendant needs its own gates
and review. Last fresh upstream PR query remains empty; fork/PR not yet made.

Daily-content-SOW-01 maintenance: owner requested one distinct headline source
v4/956bd423 after v3 owner-diagnosed title-test15 expectation failed. Original
rasa-brand-normal-source-gates-v4-20261016/group40062,
19:29:01–19:29:32Z: install0/headline-regression0/fullverify2; native1,
normal_release exit:1/quiescent, no deadline/retention/unresolved. All6 private
artifact hashes/sizes match, final index956bd423 unchanged and both diffs
preserved. Rasa attributes the remaining reached-stage failure to missing
reviewed23October; Runtime does NOT inspect private logs or waive that RED.
Full private return sent rt690-normal-source-v4-40062-private-red-return and
status answered ans_8ddc52fc2b8d7b7b. No browser/precommit repetition here.

Separate explicit owner GO then authorized a normal-hook LOCAL source commit,
not publication or fullgate waiver. One original
rasa-brand-normal-source-commit-v1-20261016/group56219,
19:43:46–19:44:58Z: npmci0 and normal gitcommit with repository precommit0,
native0/normal_release exit:0/quiescent/no deadline/retention/unresolved.
Pinned existing source-owner author metadata used; no key/credential/account
change. Driver requires parent201b9322, exact tree956bd423 and clean index/
unstaged state. Produced commit7689f35b804589a10fea28dd83c7ef20d18086d6;
incremental bundle HEAD independently matches. Bundle3152955bytes,
SHA25687f887910d35f45fc2e39af0fdbd9a3dc872b32c821ac3d2225cd004a20aa939.
All3 private artifact hash/size pairs match. Full private return/bundle for
OWNER import only was sent rt690-local-commit-7689-private-pass-return. No
Runtime push/PR/merge/deploy/provider; RED fullgate remains unwaived. Public
evidence contains wrappers/pins/metadata, NOT private logs/bundle/images/bodies.

689 review reconciliation: exact DOCUMENTARY APPROVE zc-rt689-1c1e-bc6c-v1,
SOURCE delta APPROVE/P2 CLOSED zc-rt689-nativewire-bc6c-v1 and D2 PASSbc6c62e7.
Latest independently confirmed carry remains688/1c1e9514 under8505d25b;
689 carry awaits documentary receipt reconciliation, not assumed. No foreign
permission control repeated. App294 shared draftv3 Runtime agreement has NO
remaining substantive schema difference (ans_1df15258e454780d); B1–B3 owner
decisions remain, no signing/key/receiver adopted. No broadcast studio touched.
