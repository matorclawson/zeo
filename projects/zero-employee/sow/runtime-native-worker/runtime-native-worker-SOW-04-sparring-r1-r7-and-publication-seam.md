---
sow: runtime-native-worker
n: 4
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-03-ruling435-destructive-test-repair.md
restaufwand: 9
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive: confirm Sparring native R1-R7 and report on the just-landed publication interface seam"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: d6379585b41835b04dc55597770405affe0053f9
last_head_work_repo: 1059fe529acadf5342da187523d1327321c3d5d3
issue_first: true
ledger:
  - claim: r1-r2-mount-and-sshauthsock-confirmed-already-correct-no-change-needed
    state: SHIPPED
    commit: 273dd90
    check: "grep -n 'mount_output=\\$(\"\\$mount_bin\" 2>&1) || exit 97' internal/nativeci/runner.go -> present: a failed mount_bin invocation for ANY reason (not found, permission denied) refuses via the || before output is ever inspected for virtiofs, satisfying R1's 'refuse on absence of evidence, not only presence of virtiofs' exactly. grep -n 'env -i HOME=' internal/nativeci/runner.go -> execTartGuestScript scrubs SSH_AUTH_SOCK from the boundary; grep -n 'test -z \"\\${SSH_AUTH_SOCK' internal/nativeci/runner.go -> the in-script assertion is still present, never deleted, live as R2's required tripwire"
    gate: "grep-verified against the exact committed bytes; no code change was needed this round, both were already correct from the msg_0dfb4402 round"
  - claim: r3-force-retire-evidence-retention-and-vm-bound-confirmed
    state: SHIPPED
    commit: 2b9e2a7
    check: "grep -n 'func (s Store) ForceRetire' internal/nativeci/retirement.go -> confirmed it writes ONLY force-retirement.json, touching no request/intent/output.log/receipt path (evidence retention, Sparring's exact wording); grep -n 'maxUnresolvedNativeVMs = 3' and 'unresolvedVMCount' internal/nativeci/*.go -> Store.run refuses new admission at the bound (the bound on retained undeleted VMs, Sparring's exact wording)"
    gate: "grep-verified against the exact committed bytes; no new code this round, confirming SOW-02's prior claim against Sparring's literal wording as asked"
  - claim: r4-baseref-confirmed-no-hardcoded-main-remains
    state: SHIPPED
    commit: 2b9e2a7
    check: "grep -n 'refs/remotes/origin/\" + r.BaseRef' internal/nativeci/runner.go -> present; grep -n '\"main\"' internal/nativeci/runner.go -> zero hits in workflow(); Request.BaseRef is part of Request.Key() (model.go), so it is part of the request's own identity, not display metadata"
    gate: "grep-verified"
  - claim: r5-vms-segment-comment-already-matches-principals-observation
    state: SHIPPED
    commit: 2b9e2a7
    check: "internal/nativeci/templatecontent.go's templateDir doc comment already states the confirmed layout '$TART_HOME/vms/<name>/{config.json, disk.img, nvram.bin, control.sock}' verbatim-equivalent to Master's newly reported observation (tart-home/vms/zeo-native-template-20260909-v1/ containing the same four names); sealedTemplateExcludedFiles already excludes control.sock by name, defense-in-depth beside the regular-files-only filter that excludes a socket by construction. No further edit was needed - this was fixed in the msg_0dfb4402 round before Principal's confirming observation arrived"
    gate: "byte comparison of the comment text against Master's report; no code change"
  - claim: r6-r7-coupling-documented-not-resolved-no-exported-peer-home-exists
    state: SHIPPED
    commit: 2a0e670
    check: "grep -n 'R6 (Sparring review' internal/nativeci/model.go and 'R7 (Sparring review' internal/nativeci/blob.go -> both present, naming the exact peer file/constant duplicated (internal/delivery/fleet_policy.go's fleetAggregatePendingCeilingBytes for R6; internal/localci/frozen.go's streaming writer for R7) and stating explicitly that neither peer value is exported, so there is no single home to read from yet without an out-of-scope edit to a peer-owned file"
    gate: "grep-verified; go build -buildvcs=false ./internal/nativeci/... clean"
  - claim: unit2-interface-landed-adapter-not-yet-written-one-open-design-question-named
    state: FINDING
    commit: 1059fe5
    check: "git show --stat 1059fe529acadf5342da187523d1327321c3d5d3 -- internal/delivery/local_ci.go read directly: CIReceiptReader{Receipt(id)(localci.Receipt,error), Plan(id)(localci.Plan,error), Requests()([]localci.Request,error)} and CIDiscoverySource{Plans()([]localci.Plan,error), Prepare(...)( localci.Request,error)} both landed, PublishCIReceipt/DiscoverCI now take the interfaces. Both are typed to CONCRETE localci structs, not generics - nativeci.Store's own Receipt/Plan/Request are DISTINCT Go types (different field sets: TemplateContentDigest, GuestBuildUser, SealedGuestOSVersion have no localci analogue) and therefore CANNOT satisfy either interface directly; an ADAPTER converting nativeci types into localci-shaped values is required and has NOT been written yet this round - this claim records the finding and the open question (see body s2), not a landed adapter"
    gate: "none — a design finding from reading the peer's own landed commit, not a runnable check; the adapter itself is restaufwand"
---

# SOW-04 — Confirming Sparring's native R1-R7 and the newly landed publication seam

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD (lifecycle: HANDOVER)

**Supersedes** SOW-03 in this same chain (append-only). Binds `operator-runtime-restoration`.

## 0 — Confirmed against Sparring's own verdict, R1-R5, by re-reading the bytes

Re-read `internal/nativeci/{runner,retirement,model,templatecontent}.go` against
`SPARRING-VERDICT-NATIVE-CI-UNIT-b863678-2026-09-09.md`'s exact wording (not
against memory of what I believed I'd fixed):

- **R1/R2** — both already correct from an earlier round; re-verified this round
  by grep against the live bytes, not reasserted from memory (RULING-364's own
  discipline, applied to my own prior claims, not only to git-facts).
- **R3** — `ForceRetire` touches only its own `force-retirement.json`, leaving
  `request.json`/`intent.json`/`output.log`/any partial `receipt.json`
  untouched: evidence retention confirmed against Sparring's literal phrase.
  `maxUnresolvedNativeVMs = 3` bounds admission in `Store.run`: the bound on
  retained undeleted VMs, also confirmed against the literal phrase.
- **R4** — `workflow()` derives `refs/remotes/origin/<ref>` from `r.BaseRef`;
  zero hardcoded `"main"` remains; `BaseRef` is part of `Request.Key()`.
- **R5** — Principal's newly reported observation
  (`tart-home/vms/zeo-native-template-20260909-v1/{config.json, disk.img,
  nvram.bin, control.sock}`) matches `templateDir`'s doc comment byte-for-byte
  in shape - that comment was already corrected in an earlier round citing
  Master's own prior probe (msg_0dfb4402), and Principal's independent
  confirmation now closes the loop from a second instrument. `control.sock` was
  already excluded (`sealedTemplateExcludedFiles`), doubly so since it is a
  socket, not a regular file, and `sealedTemplateContent` only ever hashes
  regular files.

**R6/R7**: documented, not resolved - no exported peer constant or shared
config home exists yet for either coupling. `internal/nativeci/model.go` now
names `internal/delivery/fleet_policy.go`'s `fleetAggregatePendingCeilingBytes`
by name as what `fleetSourceBudgetGiB` duplicates; `internal/nativeci/blob.go`
now names `internal/localci/frozen.go`'s streaming writer (RULING-432
amendment 7) as the thing native must become a SECOND CONSUMER of, not
relax `maxSourceBytes` independently to solve the same Ducktyper-sized-source
problem the fleet stream already solved once. Neither touches a peer-owned
file.

## 1 — UNIT 2: the interface HAS landed; here is what it actually shaped into, and the one real question it raises

The fleet stream's commit `1059fe529acadf5342da187523d1327321c3d5d3` (`Extract
CIReceiptReader/CIDiscoverySource seam; document R1 invariant`) landed on this
shared branch during this same session, observed live via `git log` after my
own commit `2a0e670` pushed successfully alongside it. Read directly:

```go
type CIReceiptReader interface {
    Receipt(id string) (localci.Receipt, error)
    Plan(id string) (localci.Plan, error)
    Requests() ([]localci.Request, error)
}
type CIDiscoverySource interface {
    Plans() ([]localci.Plan, error)
    Prepare(ctx context.Context, planID, head, base, generation string) (localci.Request, error)
}
```

`PublishCIReceipt`/`DiscoverCI` now take these interfaces instead of the
concrete `localci.Store`, exactly as Master described - a genuine, additive
widening, `localci.Store` satisfies both with zero changes, every existing
caller is byte-identical.

**The honest finding: `nativeci.Store` cannot satisfy either interface
directly.** Both interfaces are typed to the CONCRETE `localci.Receipt`/
`localci.Plan`/`localci.Request` structs as return values, not to a generic or
a smaller structural shape. `nativeci.Receipt`/`Plan`/`Request` are DISTINCT Go
types with fields `localci`'s don't have (`TemplateContentDigest`,
`GuestBuildUser`, `SealedGuestOSVersion`, `ControllerHome`, `GuestBuildHome`,
and more) - Go's structural typing requires exact method signatures, return
type included, so this is not a naming clash to paper over, it is the actual
schema-separation RULING-431 §3.2 and Sparring's own s2.7 verdict deliberately
built (a native plan is impossible under localci's v1 shape, by design - the
same property that makes this integration non-trivial is the property the
whole schema-separation exists to guarantee).

**The correct next step, not yet built this round:** an ADAPTER type in a file
this stream owns (`internal/nativeci` or `cmd/zeo`) that implements
`delivery.CIReceiptReader`/`delivery.CIDiscoverySource` by converting a
`nativeci.Receipt`/`Plan`/`Request` into a `localci`-shaped value field-by-field
for the fields `publishCI`'s logic actually reads (`Repository`, `CheckName`,
`RepositoryPath`, `HeadSHA`, `PlanID`, `State`, `ExitCode`). This is buildable
entirely within files this stream owns, imports the peer's file only as an
exported package (never edits it), and does not need the peer's interface to
change.

**One real, unresolved design question, named rather than silently decided:**
`publishCI`'s published check "summary" field is `"sha256:" +
localci.Digest(r)` where `r` is whatever `localci.Receipt` value the store
handed back - if that value is an ADAPTER'S CONVERTED COPY of a
`nativeci.Receipt`, the digest published to GitHub would be a digest of the
*converted* value, not of the actual signed native receipt's own bytes. That
digest would no longer be independently reproducible against the real,
ed25519-signed `nativeci.Receipt` sitting on disk - a real, if narrow,
traceability gap between "what got published" and "what was actually signed."
This needs a decision (does the adapter's conversion need to be canonical and
documented so a verifier can reproduce it, or does the published digest need
to be computed from the ORIGINAL native receipt and carried through
untouched) before the adapter is built, not discovered after. Flagged here for
Master rather than picked unilaterally, since it is exactly the kind of
design-fork §3's assumption-delta watch exists to catch.

## 2 — Isolated test commands for Principal (none of these were run by this stream this session; the standing hold - no `go test`, no host mutation, no guest lifecycle command - was honored throughout)

```
cd <isolated worker's copy of zero-employee, at 1059fe5 or later>
go build ./...
go vet ./...
gofmt -l cmd contracts internal
go test -count=1 -race ./internal/nativeci/...
go test -count=1 -race ./internal/localci/... ./internal/delivery/...
```

**Expected shape of the `internal/nativeci` result, stated in advance so a
surprise is legible as a surprise:** nine tests are git-independent, pure Go
or read-only-shell, and are expected to pass in ANY environment:
`TestDiskGuardMeasureThenCap`, `TestDiskGuardNeverStartsAVMBelowFloor`,
`TestGuestIsolationCheckMountUnavailableRefuses`,
`TestGuestIsolationCheckSanitizedBoundaryDropsPollutedSSHAuthSock`,
`TestGuestPrivilegeGuardIsValidPOSIXShell`,
`TestGuestProcessBarrierIsValidPOSIXShell`,
`TestTemplateContentDigestCatchesDriftAManifestDeclarationCannot`,
`TestSealedTemplateContentDetectsRenameAndAddedFile`. Eight more
(`TestNativeCI*`) call a shared `git`-using fixture; in THIS seat they fail on
a pre-existing, evidenced, repo-wide `seatprofile.action_directory_unassigned`
fence (SOW-01 §5) unrelated to this stream's code - if Principal's isolated
worker does not carry that same seat restriction, all seventeen should pass,
and if they do not, that is new, real information this stream could not
obtain itself and should be reported back rather than assumed benign.

No `internal/nativeci` test sends a signal, kills by uid/name, or mutates an
account/launchd domain against ANY host (RULING-435 compliance, re-affirmed
this round by re-reading the same five files, no fifth instance found beyond
SOW-03 §6's prior sweep).

## 3 — Still blocked on Principal, named as such, not worked around

`zeobuild` provisioning and its RULING-434 §5 GUI-domain proofs; the root RPC
anomaly, which must be reconciled before any repeat guest mutation - the
native guest stays stopped; the sealed template fingerprints
(`TemplateContentDigest`/`TemplateManifestDigest`); and every acceptance test
in Sparring's list that needs real hardware (the adversarial forge test
foremost). This stream attempted no guest change this round.

## 4 — Tree state, four streams, preserved

`git diff --cached --name-only` showed `internal/terminalactivation/**` and
`cmd/zeo/project.go` (runtime-seat-replacement) staged alongside this stream's
own three files at commit time - a shared-index artifact of a busy trunk, not
something this stream added. `git restore --staged` and `git reset --
<paths>` were both refused by this seat's own git-argument-shape fence
(the same class already reported); rather than force a workaround or leave
the finding unresolved, this stream verified via `git diff --cached --
<own-paths>` that the staged content for its OWN three files was exactly its
own intended change, then committed via `git commit -- <own three paths>`
(RULING-431 §4's own sanctioned mechanism for a shared index: a
pathspec-limited commit records ONLY the specified paths' content and leaves
every other staged path exactly as it was for its owning stream to commit
separately). `git show --stat` on the resulting commit confirmed exactly
three files changed. The peer's own commits (`5714c31` seat-replacement,
`1059fe5` fleet) landed independently, untouched, as direct ancestors/siblings
in the same push.

## 5 — restaufwand (superseding SOW-03 §3, delta only)

SOW-03 §3 items 1-9 stand. Added:

10. **The publication adapter itself** (§1) - a real, scoped, buildable unit
    once Master rules on the digest-provenance question in §1.
11. **Native's own `CIKnownPublication`/`RecordCIPublication` analogue** - the
    peer's commit message states explicitly these two stay concrete and a
    second store implementation needs its own bookkeeping pair, not a
    generalized version; this is additional, previously-unscoped work now
    named.
