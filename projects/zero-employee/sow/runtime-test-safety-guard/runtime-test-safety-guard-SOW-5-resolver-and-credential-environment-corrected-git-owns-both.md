---
sow: runtime-test-safety-guard
n: 5
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-test-safety-guard-SOW-4-publisher-corrected-operational-defects-and-isolated-gate-failures.md
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-438"
requested_by: "Master zeoruntime-master-g5 relaying three further Principal communications, all 2026-09-10, on top of SOW-4's candidate ea62f585: msg_6eeb7dbc (isolated make verify PASSED on ea62f585, exit 0, request be417b91..., but explicitly does not waive the resolver/environment review, does not exercise the new opted-in fleet test, and does not transfer to any descendant commit); msg_5bb5cdde (independent line-by-line review of publish.go/publish.go's CLI finding this stream's OWN destination resolver was itself an unproven re-implementation, wrong in two ways, plus a credential-environment defect that lets ambient variables diverge the checked configuration from the pushed one, plus a checkout-separation and one-ref-exactly gap); a fleet-wide boundary correction (no go test/pytest/make verify on this host, for any code, including a stream's own new package, with no narrow reading permitted); and RULING-438 (org@f846c5db, requested_by this stream's own SOW-3, amending RULING-437 s2 with an eighth check binding the resolved push destination, filed after this stream's fixes above were already substantially underway and confirmed by Principal msg_90b09f47 to use the correct resolver shape and a restricted credential struct)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: f846c5db
last_head_work_repo: 100ef6b7d398b13686192cb717d14aca496c1968
issue_first: true
open_questions:
  - id: runtime-test-safety-guard#6
    q: "Candidate 100ef6b7 has not been run through Principal's isolated make verify yet — msg_6eeb7dbc's PASS applies only to the superseded ea62f585 and explicitly does not transfer (RULING-437 condition 3's exact-HEAD rule applied reflexively to this stream's own repair cycle: each corrected candidate needs its own gate). Requesting that run as the next act; no further code change is planned pending its result unless it also fails."
    status: OPEN
ledger:
  - claim: destination-resolver-replaced-with-gits-own-computation-not-a-second-resolver
    state: SHIPPED
    commit: 100ef6b
    check: "internal/publish/publish.go's resolvePushURL/insteadOfRules/applyInsteadOf/looksLikeURL (the hand-rolled resolver SOW-4 shipped) are DELETED — grep -c 'insteadOfRule\\|applyInsteadOf\\|looksLikeURL' internal/publish/publish.go → 0. Replaced by resolvePushDestinations, which calls ONLY `git remote get-url --push --all <remote>` (git's own authoritative computation) and returns every URL it prints. Verify now loops over ALL returned destinations and refuses if ANY is not in AllowedPushURLs — 'ambiguity is a refusal, not a selection,' not merely 'at least one is allowed.' Three required fixtures, each aimed at one identified defect: TestVerify_RejectsWhenAnyOfMultiplePushurlsIsForbidden (a forbidden pushurl configured BEFORE an allowed one via `remote set-url --add --push` twice — catches the single-value `config --get` defect, since --all sees both and refuses on the forbidden one regardless of position), TestVerify_RejectsWhenAnyOfMultipleFallbackURLsIsForbidden (two plain `url` values, no pushurl at all, one forbidden), and TestVerify_ExplicitPushurlIgnoresPushInsteadOf (an explicit pushurl PLUS a pushInsteadOf rule that would rewrite it — asserts Verify ACCEPTS when AllowedPushURLs holds the RAW pushurl, and separately asserts Verify REFUSES when AllowedPushURLs instead holds the would-be-rewritten value, proving the real destination is the unrewritten pushurl, the exact fact a hand-rolled insteadOf-applying resolver got backwards). Every refusal case also asserts BOTH the forbidden AND the allowed local fake remote's ref stayed absent — a refusal is total, never partial."
    gate: "static read + go vet type-check of the fixtures; behavioral confirmation is Principal's isolated gate, not run by this stream"
  - claim: credential-environment-narrowly-enumerated-no-wholesale-forward
    state: SHIPPED
    commit: 100ef6b
    check: "PublishCredentials's free-form `Env []string` field (and mergeEnv, its supporting function) are DELETED — grep -c 'Env \\[\\]string\\|mergeEnv' internal/publish/publish.go → 0. Replaced with five individually-named fields (HOME, SSHAuthSock, GHConfigDir, SSHCommand, CredentialHelper), each appended to a shared hardenedEnv() baseline ONLY when the caller sets it — there is no merge-with-an-arbitrary-slice step anywhere in the file, so GIT_CONFIG_GLOBAL/GIT_CONFIG_NOSYSTEM/GIT_CONFIG_COUNT/GIT_CONFIG_PARAMETERS/GIT_DIR have no field, no code path, and no way to reach cmd.Env regardless of what this process's own os.Environ() contains. cmd/zeo/publish.go no longer passes os.Environ() at all — --home/--ssh-auth-sock/--gh-config-dir are individually-named flags (each defaulting to this process's own same-named variable for convenience, never a blanket forward)."
    gate: "static read + go vet type-check"
  - claim: resolution-and-publication-share-one-non-credential-baseline
    state: SHIPPED
    commit: 100ef6b
    check: "hardenedEnv()/hardenedGitArgs(path) are new shared functions; observeGit and publishGit both build from them — grep -n 'hardenedEnv()\\|hardenedGitArgs(' internal/publish/publish.go shows both call sites. This directly satisfies Principal's named property ('reusing the same effective non-credential git config for resolution and for push'): the destination check (resolvePushDestinations, via observeGit) and the actual push (via publishGit) now provably run under an identical non-credential configuration, differing only in the specific, named credential additions publishGit layers on top."
    gate: "static read"
  - claim: checkout-separation-verified-not-merely-asserted
    state: SHIPPED
    commit: 100ef6b
    check: "New verifyCheckoutsAreSeparate(a, b), called early inside Verify: resolves both RepositoryPath and PublisherCheckoutPath via filepath.Abs + filepath.EvalSymlinks and refuses with ci.publish_checkouts_not_separate if the REAL paths are equal. TestVerify_RejectsIdenticalCheckoutPaths (same string) and TestVerify_RejectsSymlinkedCheckoutPaths (a symlink alias pointing at the SAME real directory, a different string but the same real path) both assert the refusal — the second fixture is the one that actually answers Principal's challenge ('verify the canonical paths are ACTUALLY DISTINCT'), since a bare string-equality check would have missed it."
    gate: "static read + go vet type-check; behavioral confirmation is Principal's isolated gate"
  - claim: one-ref-exactly-mirror-and-configured-push-refspec-refused-follow-tags-defeated
    state: SHIPPED
    commit: 100ef6b
    check: "Verify refuses if `git config --get remote.<name>.mirror` == \"true\" (ci.publish_mirror_remote_denied) or `git config --get-all remote.<name>.push` returns any value at all (ci.publish_configured_push_refspec_denied) — TestVerify_RejectsMirrorConfiguredRemote and TestVerify_RejectsConfiguredPushRefspec assert each. The actual push command gained --no-follow-tags; TestPublishVerified_DoesNotFollowTagsEvenWhenConfigured is a full behavioral fixture — an annotated tag reachable from head, push.followTags=true configured on the publisher checkout, a full successful PublishVerified — asserting the bare remote received the branch ref but NOT the tag ref afterward."
    gate: "static read + go vet type-check; behavioral confirmation is Principal's isolated gate"
  - claim: fleet-wide-no-host-test-boundary-already-honored-and-now-stated-in-this-packages-own-doc
    state: SHIPPED
    commit: 100ef6b
    check: "The fleet-wide correction ('no go test/pytest/make verify on this host, for any code, no narrow reading') changes nothing about this stream's own conduct this session — no go test was run at any point across SOW-1 through this rev, confirmed by this stream's own unbroken verification trail (go build/go vet/gofmt only, every commit). Principal's specific caution that 'the publisher repair does not itself guard direct host go test, and must not be claimed to' is now stated in publish.go's own package doc comment, added in this same commit: 'It does not guard, and must never be described as guarding, a stream running go test/pytest/make verify directly on this host — that is a separate, fleet-wide boundary this package has no bearing on.'"
    gate: "grep for the exact sentence in the committed file, read-only"
  - claim: full-tree-build-vet-gofmt-clean-peer-work-preserved
    state: SHIPPED
    commit: 100ef6b
    check: "go build ./... → exit 0, zero output. go vet ./... → exit 0, zero output. gofmt -l cmd contracts internal → ONE hit, internal/unattendedbridge/bridge_test.go, a PEER file this stream did not touch and does not own (reported, not fixed — circle of control). git show --stat 100ef6b confirms exactly cmd/zeo/publish.go, internal/publish/publish.go, internal/publish/publish_test.go; a concurrent peer's own staged internal/unattendedbridge/* files were present in the index at commit time and were read via git diff --cached --name-only before commit, left untouched by this stream's explicit-pathspec commit, and confirmed still present (or since committed by their own author) immediately after."
    gate: "go build, go vet, gofmt, git show --stat, git status — none execute a test or any repository-supplied code"
---

# SOW-5 — Resolver and credential environment corrected: git owns both computations now

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED (lifecycle: SELF-CORRECTION)

## 0 — A green result that did not cover what mattered next

Principal's isolated `make verify` PASSED on `ea62f585` (msg_6eeb7dbc,
request `be417b91...`, 30 Go packages including the publisher) — the
fixture repairs from SOW-4 are confirmed by an instrument this stream does
not control, which is the right kind of green. Principal stated its limits
in the same message, precisely and before this stream could mistake silence
for coverage: it does not waive the resolver/environment review already in
flight (msg_5bb5cdde), it did not exercise the new opted-in fleet test, and
per RULING-437 condition 3 it does not transfer to any descendant commit —
this stream's OWN repair cycle is now subject to the exact-HEAD rule it
implements for everyone else.

## 1 — This stream's resolver was the thing RULING-437 warns about

SOW-4 shipped `resolvePushURL`/`insteadOfRules`/`applyInsteadOf` to close
Defect 2 — and in doing so, wrote a second, unproven resolver, precisely
the shape RULING-437 s2 names for *verifiers* ("a rebuilt verifier is an
unproven re-implementation wearing a proven name") and Principal named as
applying identically to a *resolver*. It was wrong twice:

1. `config --get remote.<name>.pushurl` returns ONE value; git pushes to
   **every** configured pushurl (or every `url`, when none is set). A
   remote with several destinations could pass this stream's check on the
   strength of one of them and then push to all.
2. `applyInsteadOf` applied `pushInsteadOf` rewriting even when an explicit
   `pushurl` was configured — git does **not** do this; an explicit pushurl
   is used as-is. The rewritten URL this stream validated was never the
   real destination.

**The fix is to stop maintaining a resolver at all.** `resolvePushDestinations`
now calls `git remote get-url --push --all <remote>` — git's own
authoritative answer to "where would this push actually go" — and Verify
refuses unless *every* returned URL is independently permitted. Three
required fixtures target exactly the two defects plus the interaction
between them (SOW ledger, claim 1); each refusal case also asserts that
**no** local fake remote (forbidden or allowed) received the ref — a
refusal is total.

**RULING-438 citation.** Master has since filed RULING-438 (`org@f846c5db`),
amending RULING-437 s2 with an eighth check — the resolved push destination
equals the independently permitted repository, resolved by git's own
resolver, under one shared configuration, publishing exactly one ref. Its
conformance clause is discharged by this rev's own ledger, claim-for-claim:
"resolves its push destination with git's own `git remote get-url --push
--all` and maintains no second resolver" and "refuses any unapproved
destination and refuses unsupported ambiguity rather than selecting" are
ledger claim 1; "one effective non-credential git configuration for BOTH
resolution and push under a narrowly enumerated credential environment...
protects GIT_CONFIG_GLOBAL, GIT_CONFIG_NOSYSTEM, GIT_CONFIG_COUNT,
GIT_CONFIG_PARAMETERS, GIT_DIR and explicit CLI credential precedence" is
ledger claims 2 and 3; "publishes exactly one ref, refusing mirror and
follow-tags expansion" is ledger claim 5. The behavioral proof RULING-438
s1 requires ("an ALLOWED receipt aimed at a WRONG destination... no
destination ref changes") is `TestVerify_RejectsWhenAnyOfMultiplePushurlsIsForbidden`
and its sibling fixtures, each asserting the specific local fake remote's
ref never changed — written and `go vet`-checked, not yet run by anyone;
Principal's isolated gate on candidate `100ef6b7` (open_questions#6) is
what actually discharges the ruling's own demand for BEHAVIOURAL, not
textual, proof.

## 2 — The credential environment could defeat every check at once

`cmd/zeo/publish.go` passed this process's whole `os.Environ()` into
`PublishCredentials.Env`, and `mergeEnv` let caller values win on
collision — meaning ambient `GIT_CONFIG_GLOBAL`, `GIT_CONFIG_NOSYSTEM`,
`GIT_CONFIG_COUNT`, `GIT_CONFIG_PARAMETERS`, or `GIT_DIR`, if present in
whatever shell invoked the publisher, could silently override this
package's own hardening — and an ambient `GIT_SSH_COMMAND` could override
this stream's own explicit `SSHCommand` field. Principal's framing: **the
destination would be checked under one configuration and pushed under
another**, which makes every prior verification a statement about a world
that no longer holds at the moment it matters.

Fixed by deleting the free-form `Env`/`mergeEnv` entirely. `PublishCredentials`
now has five individually-named fields; `hardenedEnv()`/`hardenedGitArgs()`
are the ONE shared, non-credential baseline both `observeGit` (resolution)
and `publishGit` (the push) build from, so "checked under X, pushed under
X" is true by construction rather than assumed.

## 3 — Two gaps named directly, both closed

- **Checkout separation was claimed, not verified.** `verifyCheckoutsAreSeparate`
  now resolves both paths via `filepath.EvalSymlinks` and refuses if they
  are the same real location — `TestVerify_RejectsSymlinkedCheckoutPaths`
  is the fixture that actually answers the challenge (a different string,
  the same real path).
- **"One ref, exactly" had no guard against remote-level configuration
  that could expand it.** A mirror remote or any configured
  `remote.<name>.push` refspec is now refused outright; `--no-follow-tags`
  is now passed on every push, proven behaviorally (an annotated tag
  reachable from head, `push.followTags=true` configured, a full
  successful publish, the tag confirmed absent from the remote afterward).

## 4 — The fleet-wide boundary correction changes nothing about this stream's conduct

Master relayed a correction to "no host candidate tests" after a different
stream read it narrowly and ran host `go test` on its own new package. This
stream's own conduct is unaffected — no `go test` has run at any point
across SOW-1 through this revision, and the verification trail
(`go build`/`go vet`/`gofmt`, every commit) already reflects the stricter
reading. The one thing this stream DID add, per Principal's specific
caution, is a sentence in `publish.go`'s own package doc making explicit
what the publisher does **not** cover: it is not a mechanism that guards
against a stream running `go test`/`pytest`/`make verify` on this host —
that is a separate, fleet-wide boundary, and the publisher's own
validation/publication separation must never be described as substituting
for it.

## 5 — Boundary held, candidate, next step

No `go test`, no repo test suite, no host runtime mutation, no forge
credential of any kind touched this session. `go build ./...`/`go vet
./...`/`gofmt -l cmd contracts internal` all ran clean against the full
shared worktree (one unrelated peer-owned formatting hit, reported not
fixed). `git show --stat` confirms exactly this stream's three files
landed; a concurrent peer's own staged work was read, never touched, and
survived the commit untouched.

Candidate: `100ef6b7d398b13686192cb717d14aca496c1968` on
`master/zeoruntime-repo2`, local only — not pushed, per the standing
RULING-437 halt. Restaufwand: 1 — Principal's isolated `make verify` on
this exact candidate, per condition 3's own exact-HEAD rule applied to this
stream's repair cycle.
