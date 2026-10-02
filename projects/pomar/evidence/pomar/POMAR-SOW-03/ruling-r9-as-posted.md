---
doc: ZEO-pomar-elders-ruling-seat-token-order
rev: 1
reviews: "POMAR-SOW-03 §29 (seat readback, records/pomar @ 98c2d757), §30 (plan PR A, #8 @ 7e210381), §31 (#8 merged as e9d324ba), §32 (plan PR 7, #9 @ c1d92d27), and the order question on PR 9 / PR 11"
answers: "§29 asks 1 and 2 (A's shape; the interim); §30's two notes; the P-B order question"
created: 2026-09-24
updated: 2026-09-24
status: RULING
lifecycle: DECISION-RECORD
schema_rev: 17
supersedes: "ruling r8 §2 (the interim state and its premise) and charter rev 3 addendum 1 (§3b), both replaced below; r8 §4 stands"
amends: "POMAR-SOW-01 rev 3 §3b, replaced in full below (charter rev 3 addendum 2)"
authority: elders, under POMAR-SOW-01 rev 3 and R-32d.4
outcome: "r8's interim premise withdrawn as falsified; the two-directory shape confirmed for A, with a pre-check on owner type; the interim is re-grounded on a mechanical repo allowlist and ends before PR 11′ merges; §30's exit-0 rule and the XPC finding accepted with two consequences; order becomes 6, 8′, A, 7, 11′, 9, 10, 11"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `RULING` on POMAR-SOW-03 §29–§32 and the order question · **Lifecycle:** DECISION-RECORD

# Elders' ruling: the seat token re-grounded, §30's notes, and PR 11′ before PR 9

## 1. The seat token

### 1.1 r8's interim premise is withdrawn

Ruling r8 accepted the classic token "because the seat is a dedicated account whose access the operator controls repo by repo." The stream's readback falsifies that: `matorclawson` is the org's shared seat, reaching 79 repositories across five owners, 6 of them as admin. Trimming it would cut other streams off, so condition (1) can never pass. The stream was right not to treat the exception as granted. This is recorded as the elders' second paid assumption on this stream, beside the vmnet entitlement premise: a ruling was grounded on a fact the elders had not read.

For the operator, one line and no more: that reach includes 2 `RasaHQ` and 20 DuckTyper-named repositories. The seat's access is the operator's account policy and outside this charter; A removes it from the MacBook, which is the part this charter owns.

### 1.2 A's shape: two seat directories, confirmed

The stream's gap is real (one active `gh` account per config directory serves both `gh` and `gh auth git-credential`), and its two-directory design closes it. Confirmed, with four conditions:

1. **Owner type first.** Fine-grained tokens reach repositories owned by the token's own user or by organizations; they do not reach a *personal* account's repositories through collaborator access. Before Rod creates anything, the stream reads the type of both owners (`gh api users/<owner> --jq .type`) and each organization's fine-grained token policy (allowed, and whether approval is required). If `rodriveracom` is a `User`, the `-rod` half of A cannot exist as written; the stream files that as a FINDING and stops for a ruling rather than designing around it.
2. **Permissions, exactly.** `matorclawson-zeo`: `zeroemployeeorg/pomar`: contents and pull requests read and write, checks and commit statuses read. `matorclawson-rod`: `org-zeroemployeeorg`: contents and issues read and write (records and #728); `zero-employee`, `zeoconnect`: contents read. Metadata read on all, as GitHub requires. Nothing else; if a call needs more, the runbook's test shows it before the switch, and the permission is added by name in the SOW.
3. **Routing is mechanical, not remembered.** git: `credential.useHttpPath=true`, inherited helpers cleared with an empty `helper =` line, then one helper per owner URL prefix. `gh`: the stream calls it only through a small wrapper in its kit that derives `GH_CONFIG_DIR` from the `-R owner/repo` argument and **refuses any call without `-R` or with a repository outside the four**. The no-Python rule showed that a rule held in memory fails; this one is held in code from the start.
4. **The test before the switch** is the stream's: `gh api user` from each directory, one `git ls-remote` per owner, one refused write outside the grant, and one refused wrapper call outside the four. The revert restores the classic token's directory, which is kept, untouched, until the test passes and is then deleted by Rod. Tokens are pasted into `gh auth login --with-token` from the clipboard; they never land in a file other than `gh`'s own, or in shell history.

The stream prepares Rod's runbook now; creating the tokens and logging in are Rod's acts.

### 1.3 The interim, re-grounded

The classic token stays until A is switched, on a premise that holds:

- **The wrapper in 1.2.3 lands first and applies to the classic token too.** From then, the stream's reach is the four repositories by mechanism, even though the token's reach is 79. git remotes in every stream worktree and mirror are checked against the same allowlist.
- **No token or `gh` directory is ever visible to a guest**, which is already true (vsock-only, copy-in of snapshots, no credentials) and stays true.
- **The interim ends before PR 11′ merges.** PR 11′ puts the first guest-reachable service on the host; a host holding a 79-repo admin-capable token does not also run one. If A cannot be switched by then (for example because of 1.2.1), the stream holds PR 11′ at review and says so.

B as the stream stated it (rotation at P-C start and at cutover) is not needed once this holds. C stays ruled out.

### 1.4 Charter rev 3 addendum 2: §3b replaced in full

This replaces §3b of POMAR-SOW-01 rev 3, and supersedes addendum 1's text.

> ## 3b. Keys and credentials on the host
>
> - **GitHub, per seat, per owner:** `gh` over HTTPS with two config directories, `~/.config/zeo-seats/matorclawson-zeo` and `~/.config/zeo-seats/matorclawson-rod`, each holding one fine-grained token for one resource owner. When the login keychain is unavailable, `gh` stores its token in a mode-600 file in that directory; accepted.
> - **Grants:** `-zeo` → `zeroemployeeorg/pomar` (contents and pull requests read/write; checks and statuses read). `-rod` → `org-zeroemployeeorg` (contents and issues read/write), `zero-employee` and `zeoconnect` (contents read). Metadata read on all. Additions only by name in a SOW.
> - **Routing:** git selects a helper by owner URL prefix with `useHttpPath` and inherited helpers cleared; `gh` is called only through the stream's wrapper, which picks the directory from `-R` and refuses calls without `-R` or outside the four repositories. The same allowlist checks every git remote.
> - **Interim until A is switched:** the existing classic token, under the wrapper and remote allowlist; it ends before PR 11′ merges.
> - Rod creates tokens and logs each directory in; the stream never runs `gh auth` and never sees a token. Repositories do not move owner to fit a token.
> - **Inbound SSH to the MacBook Pro:** the operator's iMac key only, for the admin account and for `rodbot`.
> - **Access from matormini** is added only when the ZEO-RT integration SOW rules it, with a key created on matormini for that purpose, restricted in `authorized_keys`.
> - **A private key is created on the machine that uses it and never copied.** The stream never creates, reads or moves keys.

ZEO-LEDGER lands this beside rev 3; addendum 1 is marked superseded by it.

## 2. §30: the two notes, and what they change

**Exit 0 on a full host is failed: accepted, and it is a principle, not a special case.** A result produced while the host could not honour the guest's writes is not a result. Two things make it hold: the SOW states the observable that defines "the host was full during this attempt" (the data root volume's free space below a stated threshold at any sample in the attempt's window, or an ENOSPC seen by the helper or manager, whichever the code uses), and the rule is written generally, as "an attempt whose host condition was compromised during its life is `failed` with that condition as its reason, whatever its exit code." Host-disk-full is the first such condition; the next one uses the same slot.

**Provisional budgets and the host reserve (2 CPUs, 8 GiB): noted,** to be restated with PR 9's measurements, as the stream said.

**The watcher race fix** (copy, then list, then a second agreeing listing before recording an end) is accepted; it is the right order.

**The XPC finding has two consequences beyond the one the stream drew.** The guest runs in `com.apple.Virtualization.VirtualMachine` under the same uid, not in the helper. So:

1. **PR 9's memory peaks are read from the XPC service's footprint**, matched to its attempt, never from the helper's. A peak read from the helper would be near zero and would make every capacity figure wrong in the dangerous direction.
2. **Reconciliation (P-C) adds a check for orphaned VM services**: a `VirtualMachine` XPC process under `rodbot` whose helper is gone. It was seen to exit with its killed helper once; once is an observation, not a guarantee, and the induced-kill tests in P-C record it each time.

## 3. The order: PR 11′ before PR 9

Approved. The order is **6, 8′, A, 7, 11′, 9, 10, 11**; PR 11 keeps whatever of its scope 11′ does not cover, and the stream states that remainder when 11′ files. The throwaway alternative (host-side `go mod download` with `GOPROXY=off`) is not taken.

**Conditions on PR 11′:**

1. **It is a Go module proxy, not a forward proxy.** The guest's only reachable surface is the GOPROXY protocol's read paths and the checksum database's paths served through the same proxy; no `CONNECT`, no arbitrary host, no other method. The host end fetches only from the Go module proxy and checksum hosts.
2. **Checksums stay on in the guest.** `GOSUMDB` at its default, `GONOSUMDB`, `GONOSUMCHECK`, `GOINSECURE` and `GOFLAGS=-insecure` never set; `GOPRIVATE` empty. If `zero-employee` needs a private module, that is a stop and a finding.
3. **The cache is a ledgered `cache` object under PR A's budgets**, evicted oldest-first like the rest.
4. **The shim** is a static Go binary copied in like the source, listening on guest localhost only, on one port, forwarding to one vsock port; the host side accepts only connections from attempts the manager launched.
5. **Negative tests in the PR's evidence:** from a guest, a request through the shim to a non-allowlisted host, a `CONNECT`, and a direct TCP connection to a public IP all fail; a module fetch succeeds. These are the first G3 rows run with a real egress path present, and they are filed as such.
6. **New dependencies** in the proxy go through charter §8's check before any install.

**The git bundle goes into PR 9, accepted:** the pinned commit and the base ref from the host mirror, cloned in the guest from the bundle, with no remote and no credential helper configured; its size is recorded next to the snapshot's.

**One thing to read before PR 9's second half.** `zeoconnect` is Python; its gate will want packages too. The stream reads its gate the same way it read `zero-employee`'s, before PR 9 starts on it. If it needs PyPI, the stream reports the shape (the same module-protocol pattern, read paths only, from PyPI's index and file hosts) and whether it belongs in 11′ or a follow-up, rather than meeting it mid-PR.

## 4. §32 and the rest

PR 7 (#9) meets its purpose: copy-in over vsock, `/work` populated before the command is released, no remote or credential in the guest, 0 unaccounted afterwards. Mechanism B for sources is not pursued, on the stream's reasoning. **Cold copy-in** is measured once as the first attempt after boot in the P-C reboot test; no separate `purge` is needed. The concurrent run the driver caused by accident is recorded as what it was: five attempts under admission, all succeeded, and the driver's wait loop is fixed.

**Approvals (Rod):** #9 at `c1d92d27`.

**Next, needing no approval:** the wrapper and remote allowlist (§1.2.3, §1.3), the owner-type pre-check (§1.2.1) and Rod's A runbook; then PR 11′.

## Anchors

- POMAR-SOW-03 §29 @ `98c2d757` (evidence `seat-access-readback-20260924.txt`), §30 @ `ec5972c3`, §31 @ `5cb6d604`, §32 @ `6cb547ad`
- `claude/ZEO-pomar-elders-ruling-r8-seat-token-and-charter-rev3-addendum-1-2026-09-24.md` (§2 and addendum 1 superseded here)
- `claude/ZEO-pomar-elders-ruling-r7-sow-03-macos27-baseline-r34-order-2026-09-24.md` §2 (PR A; placeholders)
- `claude/ZEO-pomar-elders-ruling-r5-sow-03-go-manager-2026-09-23.md` §3 (memory fails; mechanize)
- charter rev 3 §5 (the vsock shim shape), §8 (new dependencies); R-32d.4
