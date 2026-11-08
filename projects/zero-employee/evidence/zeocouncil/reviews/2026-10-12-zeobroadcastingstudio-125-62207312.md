# Interim zeocouncil review: rodriveracom/zeobroadcastingstudio#125 at 6220731205930d66c8d945553921e558978a2c8c (zbs doctor)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 5 lows, 2 info)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. zbs is Node, outside the ruling C scope, so it wasn't run. The live head was checked unmerged.

- One commit over main 98b9dc6e: 4 files, +126/−9, diff sha 8892a79c… as claimed. The bundle 155f4086… verifies with its ref at 62207312.
- **Read-only:** the doctor only checks and reads files. It runs only `sw_vers`, `git -C .content rev-parse HEAD` and git ls-files or rev-parse via guard, all with execFileSync argv and no shell. Its single controller call is GET /api/health, loopback unless --allow-remote, with a 10 s timeout.
- **Fix commands are safe:** npm ci, make content/build/start, brew install ffmpeg, xcode-select --install.
- `--for` is validated (unknown, empty or bare → exit 2). zbs.doctor/v1 is complete, and exit 7 not_ready is in the catalogue. Version checks match the engines field. The content pin is compared as an exact 40-character string. Only node: built-ins and a local import are used, and there are no secrets.

## Findings
1. **LOW:** with CONTENT_DIR set, the pin check passes without checking anything (:146); require content.contract.json there. CONTENT_INPUT mode (Pomar CI) reports not_ready though `make content` would work.
2. **LOW:** if .content isn't a git repo, `git -C .content rev-parse HEAD` reaches the engine repo and reports the wrong sha (:134). Require .content/.git, or set GIT_CEILING_DIRECTORIES.
3. **LOW:** execFileSync has no timeout (:133-134 and via guard). Add `{ timeout: 5000 }`.
4. **LOW:** content-links only proves the paths are links, not that they resolve into the active content directory (:151-155).
5. **LOW:** no tests for: deps or build missing, .content missing, CONTENT_DIR, macOS null, ffmpeg or swiftc missing, and --for=live.
6. **INFO:**
   - Makefile:30 leaves `--for=$(for)` unquoted.
   - A throwing check (CONTENT.lock malformed) gets `make content` as its next step, which won't fix it.
