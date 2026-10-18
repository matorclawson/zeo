---
sow: pomar-cc
n: 35
rev: 1
created: 2026-10-15
updated: 2026-10-15
schema_rev: 17
genre: sow
project: pomar
status: HELD
supersedes: "none"
done_when: "the fixed stack reaches review: pushed, council re-gate, Architect sign-off, all per the queue below"
restaufwand: "none from the operator here; the Architect routes review/merge as usual"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/pomar
last_head_sow_repo: "this commit"
last_head_work_repo: "gold main 865cb14977ba9cd0c14c53c629d80c4d96952e02; #128 merged at 8f57c9f (APPROVE, closed)"
title: "POMAR-CC: checkpoint handover, an account-restart emergency (the operator, 2026-10-14 23:01 UTC)"
authority: "the operator, through the Architect: 'This Claude account runs out of tokens within hours, and seats will be restarted on another account.' Checkpoint ordered within 30 minutes."
requested_by: "the operator, through the Architect"
ledger:
  - claim: code-fixes-local-only-not-pushed
    state: HELD
    commit: "ENG-UK-0006:/Users/rodbot/zeo/code/pomar-cc, branch work-layer7, head 3af9864e0cb408f8f5e90e2c7671bea4a22fb5e4"
    check: "full -race (go test -race -count=1 ./...) and make verify both independently re-run and GREEN at this exact head, by this seat, not only by the build agent"
---

# Checkpoint handover: pomar-cc tmux-replacement stack, mid-review

A fresh session with no chat history: read this file plus zmsg history under `ZMAIL_INSTANCE=pomar-cc` for the full thread (search "POMAR-SOW-60" and "tmux replacement acceptance"). This is everything needed to resume.

## 1. What's ACTIVE

**The pomar-cc half of DECISION-pomar-as-tmux-replacement-acceptance-v1** (criteria 1-4, 12, 13, 14's session/screen half), under RULING-pomar-split-tmux-vs-codex-v1. A joint session-layer/guest-adapter interface note with Pomar is due to the council and Architect **2026-10-15 12:00 UTC** — check whether this has already been sent (search zmsg for "interface note v2" and later); if not, it is now overdue and is the single most time-sensitive open item.

## 2. Where the code actually is — READ THIS FIRST

**Nothing from today's fix round is pushed anywhere.** It exists ONLY as local git commits on this host:

- Host: **ENG-UK-0006**
- Path: `/Users/rodbot/zeo/code/pomar-cc`
- Branch: `work-layer7`
- Head: `3af9864e0cb408f8f5e90e2c7671bea4a22fb5e4`
- Base: stacked on `fork/pomar-cc/audit-bounds-v3` (which IS pushed, and IS `zeroemployeeorg/pomar#128`, APPROVE, merged at `8f57c9f`)

**Why it's not pushed:** a separate hold is in effect, independent of the acceptance review. `~/zeo/bin/pomar-remote-check` (a hook Pomar owns) is refusing every git network command (fetch AND push) in this clone — `PreToolUse:Bash hook error: ... BLOCKED by ruling r9 §1.2.3: a git remote is outside the allowlist`. This started after I (this seat) accidentally pushed a branch directly to the public gold repo (caught immediately, reported, fixed by setting `origin`'s push URL to `no_push` in two clones — `~/zeo/code/pomar-cc` and `~/zeo/code/pomar`). The Architect ruled explicitly: keep building and committing locally, do not push, push everything at once once Pomar's fix to the checker lands. **Test with `cd ~/zeo/code/pomar-cc && git fetch fork` before assuming this is still true** — if it now succeeds, the hold has lifted and the branch should be pushed to the fork as the next step, then the council/Architect told.

**Verified myself, independently, at this exact head (3af9864):** `go test -race -count=1 ./...` — zero failures, every package. `make verify HYGIENE_DENYLIST=$HOME/zeo/code/org-pomar-cc/projects/pomar/config/hygiene-denylist.txt HYGIENE_REQUIRE=1` — GREEN. Both re-run by this seat directly, not just reported by the build.

## 3. The 13-commit stack, what each fixes (all on `work-layer7`, in order from `#128`/`sessiond-v3`)

| Commit | Fixes |
|---|---|
| `40e69a2`→`09ea25b` | Rebase of sessiond-v3 (7e2033d) onto the fixed #128 |
| `09ea25b` | H1/H2: an operation ID is bound to a fingerprint of what it was asked to do; a stale retry can't orphan a running session |
| `42c2262` | H3/M1/M3/M5: stop reports uncertain truthfully (never 200 when the group remains); a reused pgid is never signalled; client/server waits matched; the epoch-fence check-then-act gap closed |
| `13b99dd` | Rebase of session-logs-paste onto the above (criteria 12/13: durable logs, paste — BLOCKER not yet fixed at this point) |
| `cee2326` | **The BLOCKER** (paste breakout): SendRequest gains Paste/Raw; the SERVER (not the CLI) refuses an ESC byte in a non-raw paste and does the bracketing itself; paste gets its own decode-body bound |
| `753e430`, `54e1be3` | Rebase of session-health-journal and session-held-refuse on top (op ledger, fd-pinned receipt, passive health, scrollback, send-refuses-while-held) |
| `343cf8b` | zeocouncil's 4 corrections on the BLOCKER fix: (a) a real regression caught — the larger paste body allowance had leaked to EVERY send, now fixed (non-paste sends held to the ordinary 1 MiB body bound, checked before Paste is consulted); (b) also refuses the C1 CSI introducer (0x9b / 0xC2 0x9B), not only ESC; (c) `-raw` pastes are now journaled; (d) reconfirmed the byte-exact bracketing test still passes |
| `e8b90c8` | Layer 6's remaining HIGHs: the nil op-journal panic now fails closed; the held-check TOCTOU closed (rechecked under the lock immediately before the write, not only before the wait); pending now converts to `acceptance_unknown` on the session's own exit; holds keyed by session name/lineage, not the random per-generation ID |
| `cd1f26c` | Linux receipt's fd leak closed; the doc's overclaim corrected (an in-place write between hash and exec is NOT closed without a sealed memfd, which isn't implemented — stated honestly) |
| `2ba503f`→`af9ea99` | Layer 7 rebase + fix: paste no longer capped at an ordinary send's bound; live input-status read no longer leaks across sessions |
| `7d0b451` | Checked (not a fix): Darwin private-copy receipt vs Claude Code/Codex's own relative-path file lookups. Claude Code: one self-contained binary, unaffected. **Codex: its install manifest declares sibling resource/path directories a moved copy won't have — a real, confirmed, UNFIXED risk.** Council's explicit instruction (see §4): don't ship a silent break — either refuse the pin for such a program, or skip the copy and document the weaker guarantee, then test an actual moved Codex start. Not done yet. |
| `3af9864` (HEAD) | A retried send now replays its original partial/uncertain status (409) the same way stop already did; the CLI no longer drops the op result on a 409 |

## 4. What zeocouncil (the review board) still requires before ANY push gets re-reviewed

From their last message (ans_0f768683a3e2447f, 2026-10-14 22:36 UTC) — **MUST close**:
1. **M4, the operator lockout.** NOT YET DONE. An attached operator must be able to take control back, see live notices while attached (not deferred to detach), and never have keys silently dropped when automation takes control via `send -take`. Design direction: wire a control-request/grant/release hook into the attach path (the presence protocol already has most of the primitive; attach doesn't call it yet).
2. **Council P1-3, the log duplication bug** (`logs.go:131-136`, NOT in the fixed list as of the last report I received — may be done by now, check `git log` for a commit mentioning "log" after `3af9864`). On a gap, the code rewrote the WHOLE retained ring again and dropped queued events (their probe: 4.69 MB in, 53.5 MB logged, diverging at byte 1866). Fix: track the logged offset, write only the new slice, batch the fsync.
3. **Confirm send's retry-409 path** — DONE at `3af9864` (see table above).

**SHOULD close** (council's P2s): an adapter disconnect (EOF) must reset agent state to unknown, not keep showing stale state; a refused when-ready send must not burn the readiness signal it waited for.

**Fine to leave for later**, already named to the council as open: M2 (op dedup doesn't survive a restart/eviction), M6 (journal never rotates), the raw-attach-output escape filter, non-UTF-8 paste corruption through JSON, an actual Linux-machine run of the fd-leak test (only cross-compiled/cross-tested from Darwin so far).

**I was mid-way through delegating items 1 and 2 above to a background build agent (raw agentId `a9a88d2feb466900d`) when this checkpoint was ordered.** If that agent is still reachable (`SendMessage` to that id), resume it; it has full context on this exact ask. If not, items 1 and 2 are the next two things to build, in that order, on top of `3af9864`.

## 5. Open PRs and their review state

- **#128** (`zeroemployeeorg/pomar`): APPROVE by both Architect and zeocouncil, merged at `8f57c9f`. Closed, no action needed.
- **No other PR is open.** Everything in §3 is staged locally, not yet a PR (one-PR-per-repo rule, and the push hold besides).

## 6. Waiting on, and owed

- **Waiting on Pomar**: a fix to `pomar-remote-check` so network git works again in this clone. No ETA given as of the last word.
- **Waiting on the operator** (routed through the Architect, never asked directly): explicit permission to delete a stray branch I accidentally pushed directly to gold (`zeroemployeeorg/pomar` ref `pomar-cc/audit-bounds-v3`, confirmed at the exact same SHA as #128's merge, `8f57c9f` — harmless, inert, but the Architect ruled it should be deleted, and this session's own tool-safety gate refuses a destructive git action without the human operating the session approving it directly; I cannot do this through zmsg/Architect alone). If a fresh session has a different permission posture, it may be able to do this itself — check the ruling in zmsg (`ans_fec7d220425fa741`) for the exact `--force-with-lease` command before running it.
- **Owed by me**: the §4 fixes (M4, the log bug — or confirmation they're done); then push the whole stack to the fork once the hold lifts; then the joint interface note (see §1) if not already sent.
- **Owed to me**: Pomar's Codex-adapter-side half of the joint interface note; zeo-rt's health-contract schema closure (in progress as of the last check, multiple design-doc rounds, v1 through v4 seen — check zmsg for the latest).

## 7. Immediate next step for whoever resumes

1. Check `git fetch fork` in `~/zeo/code/pomar-cc` — if it works, the hold lifted; push `work-layer7` to `fork` as `pomar-cc/session-stack-v2` (or continue the existing branch names if that fits better) and tell the Architect/council the new head.
2. If still held, resume or restart the background fix for M4 and the log-duplication bug (§4).
3. Either way, check whether the 12:00 UTC joint interface note deadline (§1) has been met; if not, that's the most urgent thing regardless of the above.
