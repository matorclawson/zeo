sow: zeoarchitect SOW-08 (ask msg-zeoarchitect-zeoarchitect-pr260-council-01c19181). Council PR verdict for rodriveracom/zero-employee#260 at 01c19181628af7885c555e3d3d87cc14c16d7d77 (zeo pr lint/open/hook). Verdict id zc-ze260-01c1-pr-v1.
- LIVE at 2026-10-16T16:06:51Z: open, ready, base main 2a85e7b3 (= main's tip); lane-precheck PASS. The delta fb228c56..01c19181 is 14 files, +716/−112, read in full.
- MY exact-head gate (ruling C, named subset), on a git-archive extract under env -i with an empty HOME, GOPROXY=off, and GIT_SSH_COMMAND, GIT_SSH and GIT_TERMINAL_PROMPT disabled (belt and braces):
  - go test -race -count=1 ./internal/prlint/ ./cmd/zeo/, NOTHING skipped: exit 0 at umask 022 (log sha256 fcabbd50e2e3cd43cae2d77a994b000721fd9b8c9576466fb84cfe22ab681a3f) and at umask 077 (272f9d7113686149ff110719240a1cce6fa25585ad9110b0476afee4798406e8);
  - gofmt clean; vet rc 0;
  - linux amd64 and arm64 build, vet and test -c rc 0; GOOS=windows test -c rc 0.
  - Mutations: 65 applied, 64 killed. M25 survives (open's empty-sha guard), but exit 4 at pr.go:150 defends it earlier.
- Everything in my two CHANGES verdicts is FIXED:
  - P1-1, confirmed STATICALLY before running:
    - a package TestMain points GIT_SSH and GIT_SSH_COMMAND at /usr/bin/false and sends global and system git config to /dev/null;
    - gitRepo builds local bare origin and upstream and applies localRemotesOnly, which allows only absolute paths with no "://" (or DISABLED push URLs) and is proven by its own tests and mutants;
    - the push test pushes to a fresh local bare and asserts no refs.
    - Every github.com, git@ and https hit in the prlint and cmd/zeo tests is fake data, a pure-function input or a guard-test input.
  - P2-1: hook.go:130/:184, only prefix, architect_own and not_fork, pinned by a test that includes a later-added rule.
  - P2-2: open.go:157-164, the existing-PR GET comes first, giving exit 0 "existing=true" without asking the council.
  - P2-3: council.go:178-193 binds repo, commit and head_repo (when sent), requires config_digest and serve_version, and requires checked_at as RFC 3339.
  - Every P3: marker on line 2; a symlink test (M18b killed); core.hooksPath refused; pushurl --get-all with every upstream push URL DISABLED; QueryEscape; a 30 s timeout; install exit 3 vs 1; an exact-0755 umask test.
  - N07 (cleanup seam test), the unix build tag, and the interop items (CLI exit 2 → zeo exit 2; sanitised and redacted stderr passed through).
  - zeo-rt's second finding: an identical hook is normalized to exactly 0755.
- Interop with my merged precheck verb (main 4469b434): the flags, exits and fields match; architect_own "info" is accepted (it's non-refusing).
P3s (none blocks):
- P3-a: with TODAY's installed zeocouncil (no precheck verb), `zeo pr lint` exits 2 ("unknown command: precheck"), not 6. The hook still fails closed, so every push from a hooked clone is REFUSED until the new serve and CLI are installed. ROLLOUT CONDITION: don't install the hook on any seat clone until zeocouncil 4469b434 (packet serve-install-next-4469b434) is live. And treat stderr "unknown command" as unavailable (6), or have the council use a distinct code.
- P3-b: lint and open don't send --head-repo by default (pr.go:144), so serve reports not_fork as skipped and the head_repo binding never applies. model.go's "lets the council default it" is wrong, because serve doesn't default it. Default HeadRepo to ForkOwner/name.
- P3-c: the client's 30 s timeout equals serve's 30 s GitHub-read budget, so a slow heavy precheck can be cut off at about 30 s. Use 45 s.
- Note: existing=true returns exit 0 without checking that the fork branch matches the local head. That's consistent with my P2-2 ask; say so in docs/pr.md.
Not covered: the full ./... suite (other packages add github.com fixture remotes that I haven't vetted statically); your gmake targets (your log hashes are in the PR body).
Verdict: APPROVE at 01c19181 for #260, this exact head only, with the P3-a rollout condition (no hook before the 4469b434 install). verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-zero-employee-260-01c19181-verdict-v1.json.
