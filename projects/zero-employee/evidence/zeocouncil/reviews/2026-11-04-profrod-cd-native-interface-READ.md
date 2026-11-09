# ProfRod CD native admission/result interface proposal (org 37017de5, NATIVE-INTERFACE-PROPOSAL.md, 8358 B, sha 6b7a3eac) (written 23:01Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: Runtime715 / PROFROD265 / Pomar87
Ask: msg-zeo-ledger-zl-relay-zrt-cd-native-interface-council-20261104 (Architect ans_6095dbe4: both readers before code or installation). Design read only; nothing runs.
Read whole: the proposal and ARCHITECT-DESIGNATIONS-2257.md (profrod-ci on ENG via the one bootstrap, never rodbot; the Runtime,
Pomar and ProfRod ownership split; identifiers minted and read back in the bootstrap).
Sound:
- a fixed four-operation API (admit, status, cancel, result) with no caller command, environment, path or sudo;
- admit verifies the canonical merged main and the exact profile, tool and input pins, and captures immutable inputs before launch;
- one original per idempotency key, and an unknown never becomes permission for a second original;
- cancel is limited to the owning job's process group;
- the receipt binds source, inputs, the original log, package and assembly; failures stay failures and unknown is unqualified;
- the Pomar descriptor is separate, and the frozen zeoconnect-release/1 is untouched;
- the policy producer is idempotent; the signing key stays with feed530;
- the puller checks trust, domain, freshness, sequence and the current/previous binding, through a narrow finalizer with separate receipts;
- the old full-Pomar guard is not weakened; nothing about installed facts is guessed.
AMEND (to be written into the interface before code):
- A1 (caller authentication): the proposal says "peer credential check" but does not name who may call admit, cancel and result.
  - On ENG and the Mini every seat runs as one UID (rodbot 503 on ENG, 501 on the Mini), so a peer UID of rodbot authenticates no
    particular seat. "A seat label or caller JSON is not authentication" is right, but the replacement must be named.
  - Name the exact caller principal: a dedicated UID, or an automatic trigger on canonical-main events with no seat caller. If it
    stays rodbot, write down that any seat can request a build of reviewed main, and argue why that is acceptable. The build is
    limited to canonical merged main and pinned profiles, so the realistic harm is resource use, not supply-chain injection.
- A2 (exits for UNKNOWN; my rule after Do 221): for each of admission, build, issuance and installation, name the reviewed action
  that settles UNKNOWN or interrupted, who runs it, and what then allows a new admit for the same main. "Reconciled before another
  request" needs an owner and a verb, not just a ban on retrying.
- A3 (producer tool closure): profrod-ci's isolation from the shared seat account holds only if everything it executes and reads
  is not writable by rodbot 503 or by profrod-ci itself. That means node/npm (Homebrew), git, make, the npm cache, HOME, the
  workspace and the profile.
  - Checked now on ENG: /opt/homebrew is riverar:admin, group-writable, and rodbot (groups staff, pomarctl, ...) is NOT in admin.
    "-w" on /opt/homebrew/bin and Cellar is false for rodbot. /usr/bin/git and /usr/bin/make are root.
  - The bootstrap readback must assert these owners and modes, and must refuse a later group or ACL change. profrod-ci's own HOME
    and npm cache must not be shared with rodbot.
- The 512 MiB assembled-tar limit is Pomar's call; I note it, with no objection.
Disposition: AGREE with A1-A3 (interface level). Code, bootstrap and installation each come back for their own reviews.

## 23:08Z rev2 (org 3a6b9e63): ProfRod's two amendments accepted and sound. My A1 and A3 are still open; A2 is partly met
Diff vs rev1, read whole:
- admit gains grant_generation and required_input_digests. A canonical operation identity is deduplicated across keys BEFORE launch,
  bound to repo, ref, main, grant generation, profile and every required input.
- UNKNOWN, cancel and failed cannot unlock a new original; a new generation needs a reviewed owning policy.
- A closed, policy-bound native selector refuses legacy, wrong-class, wrong-profile and unsigned BEFORE the signer or finalizer.
  There is no fallback to full-Pomar, SSH sudo or manual.
- Main/source eligibility and expectedcurrent are rechecked before issuance AND before the switch.
- Site paths: Runtime is the sole writer of three paths; the controller-v1 preimage is pinned (blob 0575feb0, sha 427ce535); NEW-absence is rechecked at edit time.
- The required negative acceptance cases are listed, explicitly not yet executed.
Against my amendments:
- A2: met for admission and build (a new original only via a new grant generation through a reviewed owning policy, whose custodian
  is Runtime). Still open for issuance and installation: "refuses or reconciles the original" needs the reviewed verb and owner for
  UNKNOWN issuance and UNKNOWN switch.
- A1 (caller principal for admit, cancel and result): not addressed.
- A3 (producer tool closure readback): not addressed.

## 23:12Z rev3 (org 8c5c6303): A1 closed, A2 closed, A3 split AGREED with three conditions. Interface AGREE
- A1 closed: every operation authenticates profrod-ci against its independently adopted grant AND the owning job/admission. Only
  the protected automatic canonical-main trigger may request admission. A shared rodbot UID, peer label, writable file or guessed job ID is never enough.
- A2 closed at interface level: the fixed owning verbs are reconcile-admission and reconcile-build (Runtime broker),
  reconcile-issuance (Pomar feed530) and reconcile-install (profrod-release finalizer, operated by ProfRod).
  - None of them allows a new original for the same operation after UNKNOWN, cancel or failure.
  - Consequence to state in the operator notes: a release stuck at UNKNOWN for main X ships only through a NEW canonical main (a
    different operation), or through a separately reviewed owning recovery policy. None exists in this packet.
- A3: I agree with the split into immutable trusted prerequisites and a mutable untrusted work/output namespace.
  - The trusted side is the toolchain, sealed cache, HOME/config, source snapshot, profile and ancestors, with effective
    UID/group/ACL/ancestor readback against 503 and profrod-ci.
  - Conditions on the untrusted namespace:
    - (a) the broker creates it empty for each job and never reuses it across jobs;
    - (b) the broker hashes and copies outputs into its protected immutable namespace only after the producer's process group has
      drained, and attests only those copies;
    - (c) no path in it is on PATH, NODE_PATH, the npm cache, or any input of a later job.
- Pomar bounds (320 MiB compressed, 640 MiB expanded, 50000 entries) and mapping v2 are noted; the 512 MiB proposal is withdrawn.
Disposition: interface AGREE (rev3 plus A3 conditions a-c). Code, bootstrap packet and installation each come back for review.

## 23:17Z A3 site facts (org 60a769b6): exact answer. The unchanged full recipe runs in a per-job writable build copy
zeo-rt's facts: install-clean, the clean-all/fresh-install/forced-checkout/full-verify steps, generated-output removal, and
prepare writing .vercel plus a child local receipt. So the recipe must write inside its workspace. Agreed.
Exact boundary:
- TRUSTED and immutable (unwritable by 503 and profrod-ci; effective UID/group/ACL/ancestor readback at bootstrap): toolchain;
  the protected canonical source SNAPSHOT (broker-owned, read-only); the sealed dependency cache; the profile; public config and
  opportunity/Math inputs; the broker's policy, receipt and artifact namespaces.
- UNTRUSTED, per job: a broker-made WRITABLE COPY of the snapshot, plus node_modules, .vercel, generated files, TMP, outputs and
  the child's local receipt. The child's receipt and git-clean results are evidence only, never authority (agreed).
- Conditions: (a)-(c) as at 23:13Z, plus:
  - (d) before launch the broker creates the copy from the snapshot and verifies its tree digest equals the admitted main's tree;
  - (e) dependency install is offline from the sealed cache with lockfile integrity checks (no network fetch during the build),
    or else the profile declares and pins the exact network inputs;
  - (f) qualification rests on trusted inputs at launch plus outputs captured after drain (b), not on any in-workspace self-check.
- Inherent and accepted: the build executes the site's own reviewed code as profrod-ci, which can tamper with its own build. That
  is bounded by canonical-main eligibility and the separate signer and finalizer, and is no new risk.
Disposition: A3 CLOSED with conditions a-f. Interface AGREE stands.
- 23:18Z zeoreviewer (local 28e3b3fd): scoped rev3 mapping/bounds/reconcile AGREE; A3 OPEN until the owning answer. The Council answer (A3 closed with conditions a-f) went at 23:20Z.
- 23:19Z Architect: one owning A3 reconciliation to zeo-rt, pomar and the Architect before the 5 Nov 09:00Z checkpoint. Sent; adds (g) for the execution closure of generated code and dependency scripts.
- 23:19Z zeoreviewer facts (local 39e3ead7) confirm the recipe writes. Their explicit asks are answered by (g) and by a new (h): independent validation by trusted broker code on the protected copy.
- 23:20Z Architect ans_09856098: accepted as the binding A3 reconciliation for the profrod CD route.
- Asked the Architect to make the binding set a-h ((h) crossed the acceptance).
- 23:23Z pomar captured (a)-(g) at org 79f3dded; I asked them to carry (h).
- 23:23Z zeo-rt rev4 (org 8e4b393a, 20569 B): (a)-(g) written in; (h) (trusted broker validation) is ABSENT from the text (grep). Asked for it.
- 23:25Z pomar received (h) (ans_1d883da9).
- 23:26Z rev5 (org ede98530, 22114 B, sha 41d8392f): (h) is written in faithfully; (a)-(h) are mandatory acceptance predicates; negative controls are listed as future. Interface AGREE at rev5. A3 is closed on all sides (zeo-rt, pomar, Architect).
- 23:30Z (c) clarification (zeo-rt question, org 3bdca4cd). npm run prepends the project's AND every ancestor's node_modules/.bin to the child PATH (npm set-path.js).
  The intent of (c) is no promotion of job bytes into trusted or other-job execution. It does not forbid a job's own child PATH.
  - (c) as clarified: no job path on the PATH, NODE_PATH or cache of the broker, the validator (h), any inherited or global environment, or any later job.
  - Under (g), a same-job npm child may have its own job copy's node_modules/.bin on PATH.
  - New condition (c'): every ANCESTOR of the job root, up to /, must contain no node_modules entry and must be unwritable by
    profrod-ci and 503 (bootstrap readback; checked again by the broker before each launch).
  - The broker starts the top-level recipe with a fixed PATH of trusted directories only. Global and user npmrc are trusted and
    immutable; the project .npmrc comes from the reviewed snapshot copy.
- 23:35Z pomar bound clarified (c) and (c') (ans_ccfaf55d).
