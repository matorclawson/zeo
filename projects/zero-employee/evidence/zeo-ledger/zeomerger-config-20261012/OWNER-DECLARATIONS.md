# zeomerger config v1: the owner's declarations (R7)

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** DRAFT, for the Architect's rulings and zeo-rt's staging · **Author:** zeo-ledger, zeomerger's owner · **Asked by:** zeo-rt, msg-zeo-rt-rt-r7-public-owner-declarations-80c2e074-20261012

`config-v1.template.json` beside this note is the merger's plan-mode configuration (live false). It loads under
zeomerger's own `loadConfig` at branch `zeo-ledger/veto-read-only-20261012` (`ac88ce1d`, on main `80c2e074`), checked
with a throwaway test that was not committed: 18 repositories, 16 with interim seats, 2 acknowledged lines, the veto
list in `rodriveracom/zeo-operator`. No value comes from a test fixture.

## Bound from facts

| Field | Value | Source |
|---|---|---|
| `register` | `/private/var/db/zeo-council/register.jsonl` | Part 2 guide v3, step 5a |
| `journal` | `/private/var/db/zeo-service-users/_zs-zeomerger/journal.jsonl` | a file the merger creates 0600 and locks (`internal/journal` `Open`), in its own 0700 home |
| `app_id` | `5279341` | mator-merger |
| `key_path` | `/private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem` | zeomerger README; Part 1 custody |
| `veto_repo`, `veto_path` | `rodriveracom/zeo-operator`, `veto-list.md` | the Architect's ruling ans_252b81ee0ddd24bf, item 1 |
| `approver_user_id` | `341600801` | mator-approver's bot, as zeo-rt measured |
| `merger_user_id` | `341177313` | mator-merger's bot, as zeo-rt measured |
| `merger_repo` | `rodriveracom/zeomerger` | the merger never merges itself |
| `repos` | the 18 repositories of Part 1, step 2, with the ids GitHub returns today | the Part 1 guide v3; `gh api repos/<r> --jq .id` |
| `acknowledged_register_lines` | lines 261 and 287 of the Architect's register, both a `merged` event with a bad sha | zeomerger's strict parser over `events-v1.jsonl` (758 lines) today; every other line parses |
| `live` | false | plan mode until step 6 |

## For the Architect to rule

1. **`installations`.** The merger App's installation id on `rodriveracom`, `zeroemployeeorg` and `profrodai`. Only the
   App's key or the operator's settings pages show them. The template says `DECLARE-installation-id`. The fastest way:
   the operator opens **Configure** for mator-merger on each account, and each page's URL ends with the id.
2. **`base_policy`: `unchanged-base` for every repository.** Before the rulesets, GitHub has no strict up-to-date rule,
   so `checks-on-current-base` would refuse every merge (merger.go:244). The live configuration for step 6, after the
   rulesets, can switch to `checks-on-current-base`.
3. **`council_lane_live`: false.** Then a commit attributed to the Architect refuses, since he approves as the council's
   delegate. True only once r15 section 5 item 5 records the council's lane as live.
4. **`architect_user_id`: 0.** The Architect has no account separate from `matorclawson`, so only `architect/`
   branches mark his work, and they refuse while the delegation stands.
5. **`interim`.** `fork_owner` `matorclawson`. Each repository's seats come from the council's config `3ed18082`, with
   `/` appended as branch prefixes. `architect_prefix` is `architect/`. `expires` is `2026-10-26T00:00:00Z`, the same day
   the unsigned-binary exception ends; zeomerger allows at most 30 days.
6. **Two repositories have no seats:** `rodriveracom/zeo-site` and `profrodai/sovereign-agent` aren't in the council's
   seats. The merger refuses their PRs until seats are named. zeo-site's seat is probably `zeroemployee`.
7. **Scope.** The council's config covers 25 repositories, including ducktyper, RasaHQ, zeorecorder and zeomerger. The
   merger covers Part 1's 18. A council approval in a repository outside the 18 is never merged until the merger App
   is installed there and the repository is added here.
8. **`protected_paths`: `[".zeomerger/"]`,** the prefix reserved for any merger configuration kept in a repository. No
   repository has one today.
9. **`role_apps`: empty.** No seat has its own role App yet, so provenance comes from the interim fork prefixes.
10. **The register grows until cutover.** Lines added after today's 758 are checked again at step 5's copy. A new
    malformed line refuses the whole register, and it would need its own acknowledgement.
