# Folder restructure plan, pomar-cc, 12 Nov 2026

sow: POMAR-CC-SOW-37. Operator restructure directive, 12 Nov 2026: move
every repo to `/Volumes/AIPEMedia1/code/<org>/<repo>/main/` plus
`worktrees/<seat>/<sow-id>[-<variant>]/`, step 4: write a MOVE-PLAN.tsv and
REFERENCES.md rather than move anything myself.

`/Volumes/ZeoWorkCS` (where this was asked to live, under
`zeo-evidence/pomar-cc/restructure-20261112/`) is not attached to this
host, ENG-UK-0006, in this session -- confirmed via `ls /Volumes/`, only
Macintosh HD and Recovery present (checked at the start of this task and
again right before publishing). Substituting the established GitHub
evidence-folder convention this seat has used all cycle, flagging the
substitution here as always.

`/Volumes/AIPEMedia1` is also not attached to this host right now, so I
cannot see the target tree itself to verify it's empty or confirm the
other orgs' existing contents -- the paths below are proposed from the
directive's own naming rules, not verified against the live target.

## MOVE-PLAN.tsv

sha256: `d6a0be5b63f674562b12400d371201d1e1f11927faf2f69f6c4db59b6a3f0fcd`

2 rows, both my owned physical checkouts (both OK/MOVE, neither JUNK nor
GOLD-FIRST -- no uncommitted or unpushed work in either):
- `/Users/rodbot/zeo/code/pomar` -> `/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main`
- `/Users/rodbot/zeo/code/org-pomar-cc` -> `/Volumes/AIPEMedia1/code/rodriveracom/org-zeroemployeeorg/main` (org bucket flagged uncertain, see below)

Both are currently idle, clean, single checkouts on `main`, HEAD matching
fresh `origin/main` exactly (the `org-pomar-cc` clone was fast-forwarded
831 commits during this task specifically so its physical state correctly
represents the future `main/` role, rather than being caught mid-feature-
branch). Neither folder is itself a `git worktree`-managed tree yet; both
are plain single clones I have switched branches in sequentially. The 4
currently-active lines of work against the records repo are NOT separate
physical folders today -- they are declared as `worktrees:` entries in
[POMAR-CC-SOW-37's frontmatter](../../../sow/pomar-cc/POMAR-CC-SOW-37-npmproxy-send-short-observability.md)
(rev 3, this cycle), to be created as real `git worktree add` directories
at the paths named there once the base `main/` tree exists at its new
location. No JUNK and no GOLD-FIRST items found among my owned *physical
folders* this cycle -- the 29+12 JUNK-MERGED *branch refs* already found
in the separate junk-vs-gold sweep are filed in
[DELETE-REFS.tsv](../fork-branch-bundles-20261112-part2/DELETE-REFS.tsv)
and are unaffected by this restructure.

## REFERENCES.md

sha256: `0d04661971f41eb4f27d50c31176d60f2746478da850607cc0eb25c8a79c9cab`

Every hard-coded reference to either current path found in `~/zeo/bin/`,
`~/Library/LaunchAgents/`, and this Claude Code seat's own
`~/.claude/settings.json` (10 lines total across 3 files), each with its
proposed new text. Two of the references (in `pomar-rodbot-setup-v1.sh`
and `pomar-lint-in-guest`) point at repo identities that were already
stale before this directive (wrong clone URL, wrong branch convention,
wrong default folder name) -- flagged in the file itself rather than
silently fixed, since that's a separate correctness question from the
path move.

## Delete script

Not produced this cycle: no JUNK physical folders were found among my
owned items (both checkouts are OK/MOVE), so there is nothing of mine to
put in a delete script this time. The copy source,
`/Volumes/ZeoWork/tmp/claude-architect/do621-delete-junk-A.py`, is also
unreachable from this host right now (same unmounted-drive blocker as
above) -- noted again in case a later cycle does find owned JUNK while
that drive is still unavailable.

## Open question for the Architect

`org-zeroemployeeorg`'s org bucket: the directive's five buckets
(rodriveracom, ducktyper-ai, profrodai, zeroemployeeorg, rasahq) give
prefix rules only for `dt-*`/`quack*`, `zeo*`, `profrod*`, `rasa*`. My
records-repo clone's gold name, `org-zeroemployeeorg`, matches none of
those prefixes literally. Proposed `rodriveracom/org-zeroemployeeorg`
(its GitHub owner, and `rodriveracom` is itself one of the five listed
buckets) -- please confirm or correct before any move runs.
