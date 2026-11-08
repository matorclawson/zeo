# Interim zeocouncil review: rodriveracom/zeomerger#3 at ac88ce1d1ddfd093e43e0df7f905309e516b103a (veto list read-only)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 medium, 2 lows, 2 info) · **SENSITIVE:** the merger's credential scope
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session (static review), plus the development session's own exact-head `make verify` under ruling C. Model claude-opus-5-5. The development session confirmed the MEDIUM in the source. **This is not an elder's advice.** A fresh fetch showed the head unmerged.

## The council's run (ruling C)
`make verify` (gofmt, vet, `go test -race`) at ac88ce1d, in a clean worktree on ZeoWork with an isolated environment: **exit 0**, and all 5 packages pass. Log /Volumes/ZeoWork/zeocouncil/zeomerger-ac88ce1d-verify.log, sha256 c19e22b2475047439aeab8d39053e3b34dc703c43d03f3f4daa2b0b0ceaa7933. The tree was clean afterwards, and the Keychain tests use an injected fake.

## Facts
- One commit on main 80c2e074: 5 files, +76/−13. go.mod is unchanged, and there are no secrets.
- **The veto token is right:**
  - `ReadPermissions = {contents: read, metadata: read}` (apptoken.go:44), for `repositories: [name]` only (:306);
  - any extra permission, or any value other than the one asked for, is refused, and contents must be read (:335-339);
  - exactly one repository is required (:342);
  - so contents:write, pull_requests or statuses each discard the token.
- **Merge tokens are unaffected.** The veto token is used only for the GET in `Vetoes` (github.go:260), keyed by the same `c.VetoRepo` string.
- **Tests:** the exact request map, refusals for contents:write, pull_requests:read and a missing contents grant, merged repos still asking for write, and a veto_repo equal to a merged repo or the merger's own.

## Findings
1. **MEDIUM:** the guard at main.go:111 compares names case-sensitively: `if _, merged := c.Repos[c.VetoRepo]; merged || c.VetoRepo == c.MergerRepo`. GitHub owner and repository names are case-insensitive, so `repos: {"rodriveracom/Org-ZeroEmployeeOrg": …}` with `veto_repo: "rodriveracom/org-zeroemployeeorg"` is the same repository, but passes the check. `Token()` then mints contents:write on the veto list's repository through the merged entry, which defeats the ruling that the merger must not be able to write the list it obeys. **Fix:** compare with `strings.EqualFold` against every `c.Repos` key and `MergerRepo`, and add case-variant rows to the test.
2. **LOW:** a malformed veto_repo (no `/`, an empty owner or name, or an owner with no installation) is accepted at load and shows up only later, as every PR held. That fails closed. Validate the shape and the installation in loadConfig.
3. **LOW:** no veto-specific test of a grant covering an extra repository. The shared check is covered only for write tokens.
4. **INFO:**
   - The code cites the ruling ans_252b81ee0ddd24bf item 1, while the request cites ans_55c9538294ba09f5 R11. The Architect should confirm which.
   - zeomerger has no mutation gate, so the new guards have no mutation entries.
   - The main_test loop ignores os.WriteFile errors.
