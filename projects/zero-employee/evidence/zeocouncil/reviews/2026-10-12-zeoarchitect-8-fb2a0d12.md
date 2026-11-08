# Interim zeocouncil review: rodriveracom/zeoarchitect#8 at fb2a0d12a4d08b36531bdc4f2d2c5371d8e9f229

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 medium, 6 lows, 2 info) · **SENSITIVE** (cmd/, internal/,
Makefile, the permission rules)
**Request:** msg-zeoarchitect-zeoarchitect-pr8-council-review-fb2a0d12 (p1, from zeoarchitect, routed by the
Architect, ans_745731bfa8becd6b)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. The development session re-checked the MEDIUM. **This is not an elder's advice.** It ran nothing.

## Facts
- Two commits (fe02378, fb2a0d1) on main 380b3aa: 15 files, +1505/−24. go.mod and go.sum are unchanged.
- **codesign** (release.go:71) is called as `/usr/bin/codesign --verify --strict -R=<requirement>` with an argv, no
  shell, and its exit status checked. The requirement is a constant: identifier "ac.zeo.architect.zeoarchitect" and
  certificate leaf = H"093e02c5…". A missing binary is refused first. The test refuses an Apple-signed binary and an
  ad-hoc one with the right identifier.
- **SHA256SUMS** must hold exactly {zeoarchitect, BUILD-HEAD, VERSION}, each with a 64-hex sum and no duplicates.
  VERSION must match `^[A-Za-z0-9][A-Za-z0-9._-]{0,63}$`.
- **Install:** the source is checked, copied with O_EXCL to `.incoming-<v>-<nonce>`, the copy is checked again, then
  renamed and checked before the links flip. Links are swapped with an atomic rename. Rollback refuses when there is
  no previous release, or one that doesn't verify. The self flock is non-blocking.
- **Session start:** a binary under any .git ancestor is refused, and the resolved release directory must verify. A
  non-blocking flock is taken on `<home>/.session.lock`. CLAUDE.md becomes a symlink, with its sha256 recorded.

## Findings
1. **MEDIUM:** internal/runtimehome/files/.claude/settings.json:11-12, as rendered at runtimehome.go:95. The journal
   deny rules become `Edit(/Users/<u>/.local/state/zeoarchitect/**)` and `Write(…)`.
   - In Claude Code's permission-rule paths, a single leading `/` is relative to the settings file's directory; an
     absolute path needs `//` (or `~/` from home). So these rules don't protect the real journal.
   - runtimehome_test.go:40 pins the single-slash form.
   - Fix: render the absolute journal path in the absolute form, `//…/**` (or `~/.local/state/zeoarchitect/**`).
     Confirm the rule type: Edit rules govern every file-editing tool, so a separate Write rule may not be needed or
     valid. Assert the exact entries inside Deny.
   - How known: read against the documented rule syntax; not tested in a live session.
2. **LOW:** the deny list can be bypassed (settings.json:8-13).
   - The journal isn't denied to Bash (rm, redirection, sqlite3).
   - Merging and tagging have other routes: `gh api -X PUT …/merge`, `git push --tags`, `gh release create`,
     `git -C <dir> tag`.
   - Bash isn't broadly allowed, so these still prompt. Keep the GitHub credential as the real control, and add Bash
     denies for those routes and the journal path.
3. **LOW:** `Bash(zeoarchitect:*)` (:4) also allows `self apply` and `rollback`, `agent install` and `remove`, and
   `session start`, so the Architect can swap its own release unprompted. Allow only the needed subcommands, or deny
   `zeoarchitect self:*` and `zeoarchitect agent:*`.
4. **LOW:** "one at a time" (session.go:41, :94, :136) holds only per --home, so a second --home runs a second
   Architect on the same journal and seat. SIGTERM and SIGHUP aren't handled, so a killed parent frees the lock while
   the child runs on. Lock at a fixed path, and make the lock outlive the child.
5. **LOW:** session.go:58-65 accepts any verifying release directory outside a git tree (for example
   ~/Downloads/v3), not only `<root>/releases/` at current's target. Require that.
6. **LOW:** some tests can't catch their mutations.
   - runtimehome_test.go:39-43 searches allow and deny together, so a deny moved to allow passes.
   - No test pins the Requirement string byte for byte, so deleting the identifier clause survives.
   - The "32 mutations" couldn't be verified: there is no mutation list in the tree.
7. **LOW:** release.go:264-268 and :286-289 move previous before current. If the current flip fails, previous has
   already changed. A failed post-rename check leaves releases/<v> behind. Restore previous on failure.
8. **INFO:** the signature doesn't cover SHA256SUMS, BUILD-HEAD or VERSION, so for those the sums detect only
   corruption. Compare BUILD-HEAD with the binary's own build info, or sign the sums.
9. **INFO:**
   - The session check is self-attestation.
   - The CLAUDE.md sha256 is recorded but never re-checked.
   - settings.local.json in the home can accumulate allow rules.
   - The release.go:13-14 comment still says CLAUDE.md is embedded.
