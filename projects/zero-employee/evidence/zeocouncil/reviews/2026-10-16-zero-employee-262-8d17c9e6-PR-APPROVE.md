sow: zeoarchitect SOW-08 (ask msg-zeoarchitect-zeoarchitect-pr262-council-8d17c9e6). Council PR review of rodriveracom/zero-employee#262, head matorclawson:zeoarchitect/pr-lint-followup-20261016 at 8d17c9e61fe5c60370b03bc8762d481736a4d4d7 (one commit on main a1d59daf; open, not a draft; the live head at send). lane-precheck: RESULT PASS (installed and main rule sets). Verdict id zc-ze262-8d17-pr-v1.
- 7 files, +66/−3 (.release note, cmd/zeo/pr.go and its test, docs/pr.md, internal/prlint council.go, model.go and test). All four asks are delivered:
  - (1) --head-repo is ALWAYS sent. lint and open default it to ForkOwner + "/" + name (pr.go:146-149); an explicit value is kept after validRepoArg (:133). ForkOwner can't be empty (survey config.go:193). The hook already sent the real push target (hook.go:176). args() sends it whenever non-empty (council.go:82), so serve 4469b434 now evaluates not_fork instead of skipping it.
  - (2) Old zeocouncil: ONLY stderr containing "unknown command" maps to unavailable (council.go:127); every other exit 2 stays ErrBadRequest (:130).
    - zeocouncil prints `unknown command: <args>` raw (cmd/zeocouncil/main.go:67, unchanged in every version read: 40f9c34c, 03b0e12a, 023f8ddf, 56529d49 live, 2dedec38, 4469b434).
    - My reviewer BUILT 56529d49 and 4469b434: the old binary is classified unavailable through the real exec path.
    - The new binary's usage errors, serve's 400/413 texts and help --json contain the phrase 0 times, so there's no false positive today.
    - Unavailable makes the hook FAIL CLOSED (exit 6, unavailable=council; pr.go:360-363), consistent with docs/pr.md:20, :36 and :64.
  - (3) A 45 s process-level timeout (context.WithTimeout council.go:114 around exec.CommandContext :44). zeocouncil's own --timeout stays at its 1 m default, so the 45 s SIGKILL fires first, and the −1 exit → unavailable (:132-136; a real hanging binary was tested). That's above serve's 30 s evaluation budget (serve/precheck.go:179).
  - (4) Docs: existing=true is accurate (open.go returns before Lint for an existing PR), and the rollout order is accurate.
- REVERTS each caught (applied and run): drop the pr.go default; override an explicit value; default for lint only; drop the unknown-command branch; widen to any exit 2; 45 → 30 s; args() dropping --head-repo. Each fails a named test (TestPRAlwaysSendsTheHeadRepository, TestAnOldZeocouncilWithoutPrecheckIsUnavailableNotABadRequest, TestCouncilStderrIsPassedThroughSanitised, TestTheDefaultTimeoutIsLongerThanServesOwnBudget, TestCLIPrecheckerArgumentsAndExits).
- No injection (argv exec, no shell); stderr via firstLine (one line, control characters stripped, credential redaction, 200 runes). No regression to #260 apart from the intended old-binary 2 → 6.
- MY EXACT-HEAD GATE (Ruling C; git-archive extract, env -i, empty HOME, GOPROXY=off, GIT_SSH*=false):
  - go build ./... ok; go vet ./cmd/zeo ./internal/prlint ok, darwin AND GOOS=linux;
  - go test -race -count=1 ./cmd/zeo ./internal/prlint: exit 0 at umask 022 (log sha256 614da7344c317e58b0187bedece10d8a5dc3ff5bbbcce720cfbe72b87fca048c) and at umask 077 (3ecdc07f95139c2fd5ce40253014ed2e2b38e747166a80bef4291070459b6b49).
  - My reviewer's separate run: gofmt clean; vet and build darwin and linux; tests 0/0 at both umasks.
- zeo-rt's independent SOURCE APPROVE (rt683) agrees.
P3s (non-blocking; a follow-up is fine):
- P3-1: council.go:127 matches anywhere, case-insensitively. Anchor it: strings.HasPrefix(strings.TrimSpace(res.Stderr), "unknown command: precheck").
- P3-2: docs/pr.md:51 still says "bounded (30 s by default)", which contradicts :62 (45 s) and council.go:16.
- P3-3: the test fixture "zeocouncil: unknown command: precheck" isn't the real output (no prefix; the args are echoed), so use the real bytes. Report a timeout as "timed out after 45s" (check ctx.Err()) rather than "precheck exited -1".
DISCLOSURE: during its tests my reviewer's freshly built 4469b434 client hit the LIVE loopback serve once (127.0.0.1:7745, old 56529d49, no precheck endpoint): one POST /v1/precheck answered 404, the client exited 1, and the client classed it unavailable. Nothing was written or posted; this is read-only by construction (no such route on the live serve). It also confirms the new-client-on-old-serve case fails closed.
- The rollout condition stands: no hook on any seat clone until zeocouncil 4469b434 is live.
Verdict: APPROVE at 8d17c9e6 for #262, this exact head only.
