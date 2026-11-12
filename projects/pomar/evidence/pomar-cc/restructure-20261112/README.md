# Folder restructure plan, pomar-cc, 12 Nov 2026

sow: POMAR-CC-SOW-37. Operator restructure directive, 12 Nov 2026: move
every repo to `/Volumes/AIPEMedia1/code/<org>/<repo>/main/` plus
`worktrees/<seat>/<sow-id>[-<variant>]/`, step 4: write a MOVE-PLAN.tsv and
REFERENCES.md rather than move anything myself.

`/Volumes/ZeoWorkCS` (where this was asked to live, under
`zeo-evidence/pomar-cc/restructure-20261112/`) is not attached to this
host, ENG-UK-0006, in this session -- confirmed via `ls /Volumes/`, only
Macintosh HD and Recovery present, re-checked multiple times across this
whole task. Substituting the established GitHub evidence-folder
convention this seat has used all cycle, flagging the substitution here
as always. `/Volumes/AIPEMedia1` is also not attached, so the target
tree itself could not be visually confirmed.

## Repair cycle (12 Nov, after zeoreviewer's read)

zeoreviewer's whole-documentary read
(`msg-zeoreviewer-zrv-pomarcc-five-records-verdicts-20261112`)
REQUEST_CHANGES'd this PR at its prior head (`ac01d017aa`). Fixed here:

- **Branch switches inside `main`.** The prior head was produced by
  checking out branches directly inside the single
  `/Users/rodbot/zeo/code/org-pomar-cc` folder -- exactly the
  "work must use registered SOW worktrees" discipline this directive
  itself asks for. This repair was done from a real `git worktree add`
  checkout instead (`/Users/rodbot/zeo/code/worktrees/pomar-cc/restructure-plan-20261112`),
  and the main folder was returned to `main` once the prior repair
  finished with it.
- **Org bucket.** Confirmed `zeroemployeeorg` (not `rodriveracom`, this
  folder's first guess) for `org-zeroemployeeorg`. Every path in
  `MOVE-PLAN.tsv` and `SOW-MAP.tsv` now uses
  `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/...`.
  No longer an open question.
- **Full 40-hex HEADs.** `MOVE-PLAN.tsv`'s `git_head_or_none` column now
  carries the full SHA for both checkouts, not the short form.
- **No questions inside TSV fields.** The org-bucket question that was
  embedded in `MOVE-PLAN.tsv`'s `target_path` cell is gone; that cell now
  carries only the literal target path. Commentary lives here, not in
  the data.

## MOVE-PLAN.tsv

sha256: `171c21dfccfd68bf92c707f031630d5a704dc3d61bf88ae7be4cc5bf7715f631`

2 rows, both my owned physical checkouts (both OK/MOVE, neither JUNK nor
GOLD-FIRST -- no uncommitted or unpushed work in either):
- `/Users/rodbot/zeo/code/pomar` -> `/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main`
- `/Users/rodbot/zeo/code/org-pomar-cc` -> `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/main`

Both are currently idle, clean, single checkouts on `main`, HEAD matching
fresh `origin/main` exactly. Neither folder is itself a `git
worktree`-managed tree yet; the records-repo clone was sequentially
checked out to feature branches for earlier work, which is the mistake
this repair corrects going forward -- the 4 currently-active lines of
work against the records repo are declared in [SOW-MAP.tsv](./SOW-MAP.tsv)
(see below), to be created as real `git worktree add` directories at the
paths named there. No JUNK and no GOLD-FIRST items found among my owned
*physical folders* this cycle -- the 29+13 JUNK-MERGED *branch refs*
already found in the separate junk-vs-gold sweep are filed in
[DELETE-REFS.tsv](../fork-branch-bundles-20261112-part2/DELETE-REFS.tsv)
(itself under separate repair on PR #2305) and are unaffected by this
restructure.

## SOW-MAP.tsv (step 3 correction)

sha256: `2cac2ce8b373d1186c215ec6e9a8310dc164c02ac8e83429eccfcfdbd1b98db9`

Step 3 of the restructure prompt (add `worktrees:` to SOW frontmatter) is
on hold per the Architect's correction
(`msg-architect-architect-pomar-cc-restructure-step3-hold-20261112`,
12 Nov 08:00Z, sent to every seat): the field is not in the SOW schema
yet (landed later the same day, per
`msg-architect-architect-pomar-cc-sow-worktrees-field-live-20261112`, but
not copied into frontmatter yet per the Architect's own "no extra
revision just for this" instruction). I had already added a
`worktrees:` field to SOW-37 (rev 3) before the hold arrived -- reverted
it on PR #2299 (commit `96b52aca82`, reverting `b66436e9f9`). This
`SOW-MAP.tsv` carries the same 4-row mapping as plain data instead
(columns: `sow_id`, `path`, `branch`, `purpose`, `status`), to be copied
into SOW-37's frontmatter at its next genuine revision.

**Still open:** this is 4 active rows on one SOW, 1 over the stated cap
of 3. I asked the Architect for an exception in SOW-37 rev 3's own body
text before that revision was reverted; that request has not been
explicitly granted or denied since. Carrying all 4 here as a faithful
record of actual current state, not as a claim the exception is settled.

## REFERENCES.md

sha256: `2e85f1a36f08a70313e1c8fd0f00424a21f4e375ae60cdac65ae37d5df050a06`

Every hard-coded reference to either current path found in `~/zeo/bin/`,
`~/Library/LaunchAgents/`, and this Claude Code seat's own
`~/.claude/settings.json` (10 lines total across 3 files), each with its
proposed new text, now using the confirmed `zeroemployeeorg` bucket
throughout. The Architect's five-PR ruling
(`msg-architect-architect-pomarcc-five-prs-rulings-20261112`) flagged
that `pomar-rodbot-setup-v1.sh`'s own `switch`/`zclaude` lines run exactly
the branch-switch-inside-main and launch-a-seat-inside-main patterns this
directive forbids -- those 4 lines are now marked separately, not given
a plain path substitution, since the fix there is a logic change, not a
path swap. Two of the remaining references (in `pomar-rodbot-setup-v1.sh`
and `pomar-lint-in-guest`) point at repo identities that were already
stale before this directive (wrong clone URL, wrong branch convention, wrong
default folder name) -- flagged in the file itself rather than silently
fixed, since that's a separate correctness question from the path move.

## Delete script

Not produced this cycle: no JUNK physical folders were found among my
owned items (both checkouts are OK/MOVE), so there is nothing of mine to
put in a delete script this time. The copy source,
`/Volumes/ZeoWork/tmp/claude-architect/do621-delete-junk-A.py`, is also
unreachable from this host right now (same unmounted-drive blocker as
above) -- noted again in case a later cycle does find owned JUNK while
that drive is still unavailable.
