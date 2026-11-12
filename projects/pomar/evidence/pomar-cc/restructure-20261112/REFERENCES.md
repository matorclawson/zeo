# References to update after the move

sow: POMAR-CC-SOW-37. Operator restructure directive, 12 Nov 2026, step 4.

Searched `~/zeo/bin/`, `~/Library/LaunchAgents/`, and `~/.claude/settings.json`
for hard-coded references to `/Users/rodbot/zeo/code/pomar` and
`/Users/rodbot/zeo/code/org-pomar-cc`. No launchd plist and no other
`~/zeo/bin/` script referenced either path. Found:

## 1-2. `/Users/rodbot/.claude/settings.json`

This session's own Claude Code auto-mode trust config.

- Line 36, old:
  `"**Trusted repo**: /Users/rodbot/zeo/code/pomar, remote origin https://github.com/zeroemployeeorg/pomar.git (push disabled via no_push — origin is fetch-only here); visibility unconfirmed, treat as private by default per shipped heuristic"`
  new:
  `"**Trusted repo**: /Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main, remote origin https://github.com/zeroemployeeorg/pomar.git (push disabled via no_push — origin is fetch-only here); visibility unconfirmed, treat as private by default per shipped heuristic"`
- Line 38, old:
  `"routine under /Users/rodbot/zeo/code/pomar/ prefix: make verify, make test, make vet, make gofmt, make hygiene, make swift-build, make swift-sign, make swift-test (Makefile targets from this repo)"`
  new (corrected after zeoreviewer's round-2 read
  (`msg-zeoreviewer-zrv-pomarcc-round2-exact-deltas-20261112`) flagged
  the first proposed text as still routing build/test/sign work under
  `main/` -- `main/` is a checkout nobody works in directly, including
  running its own build/test commands; those run inside whichever
  worktree currently holds the active SOW work):
  `"routine build/test/sign commands run inside whichever worktree under /Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/worktrees/<seat>/<sow-id> currently holds the active SOW work (make verify, make test, make vet, make gofmt, make hygiene, make swift-build, make swift-sign, make swift-test -- Makefile targets from this repo); main/ itself is never built or tested directly"`

## 3-4. `~/zeo/bin/pomar-lint-in-guest`

- Line 11, old:
  `id=$1; rel=$2; root=${3:-$HOME/zeo/code/org-pomar}`
  new:
  `id=$1; rel=$2; root=${3:-/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/main}`

Note: the default here is literally `$HOME/zeo/code/org-pomar`, not
`org-pomar-cc` (my actual clone's local folder name). My clone is already a
seat-named folder under the new rule's "not allowed" list regardless of
this move. Flagging that this script's default already pointed somewhere
other than my actual working clone before this directive -- worth the
Architect's own check, not something I'm assuming is simply stale.

## 5-10. `~/zeo/bin/pomar-rodbot-setup-v1.sh`

A seat-bootstrap script. Its clone URLs and default paths predate both
this restructure AND my clone's current identity: it clones
`rodriveracom/pomar` (not `zeroemployeeorg/pomar`, the actual gold origin
of my `pomar` checkout) into `$Z/code/pomar`, and clones
`rodriveracom/org-zeroemployeeorg` into `$Z/code/org-pomar` (not
`org-pomar-cc`), then switches it to a `records/pomar` branch (a naming
convention this session has not used since well before this directive).
Proposing straight path substitutions below for most lines, but flagging
this script's repo identities as already stale independent of the move
-- the Architect should decide whether to fix both at once or treat this
script as superseded already. Lines 99-101 and 111 are a further
exception: they don't just need a path swapped, they run exactly the
branch-switch-inside-main and launch-a-seat-inside-main patterns the
Architect's ruling on PR #2311 named outright -- marked separately below,
not folded into the generic path-substitution list.

- Line 84: `if [ -d "$Z/code/pomar/.git" ]; then ok "pomar checkout exists"` → `if [ -d "/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/.git" ]; then ok "pomar checkout exists"`
- Line 86: `git clone https://github.com/rodriveracom/pomar.git "$Z/code/pomar" && ok "cloned rodriveracom/pomar" || bad "clone of pomar failed"` → clone URL itself needs the Architect's call (see note above); path portion becomes `"/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main"`
- Line 88: `if [ -d "$Z/code/pomar/.git" ]; then` → `if [ -d "/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/.git" ]; then`
- Line 89: `mkdir -p "$Z/code/pomar/.claude"` → `mkdir -p "/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/.claude"`
- Line 90: `cmp -s "$Z/setup/pomar-settings.local.json" "$Z/code/pomar/.claude/settings.local.json" || cp "$Z/setup/pomar-settings.local.json" "$Z/code/pomar/.claude/settings.local.json"` → both `"$Z/code/pomar/..."` instances become `"/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/..."`
- Line 91: `grep -qx '.claude/settings.local.json' "$Z/code/pomar/.git/info/exclude" 2>/dev/null || echo '.claude/settings.local.json' >> "$Z/code/pomar/.git/info/exclude"` → both `"$Z/code/pomar/..."` instances become `"/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/..."`
- Line 94: `if [ -d "$Z/code/org-pomar/.git" ]; then ok "org records checkout exists"` → `if [ -d "/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/main/.git" ]; then ok "org records checkout exists"`
- Line 95: `else git clone https://github.com/rodriveracom/org-zeroemployeeorg.git "$Z/code/org-pomar" && ok "cloned the org repo" || bad "clone of org-zeroemployeeorg failed"; fi` → path portion becomes `"/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/main"`
- Line 96: `if [ -d "$Z/code/org-pomar/.git" ]; then` → `if [ -d "/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/main/.git" ]; then`
- Line 97: `B="$(git -C "$Z/code/org-pomar" rev-parse --abbrev-ref HEAD)"` → `B="$(git -C "/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/main" rev-parse --abbrev-ref HEAD)"`
- **Lines 99-101: retire, do not path-substitute.** As written these
  `switch` the `main/` checkout itself onto a feature branch
  (`records/pomar`) -- exactly the "must not switch branches... inside
  main" pattern named in the Architect's ruling
  (`msg-architect-architect-pomarcc-five-prs-rulings-20261112`) and
  zeoreviewer's reread of this PR's prior head. No substitution of
  these three lines can be compliant, because the thing they DO
  (branch-switch `main/`) is itself the forbidden operation, not just
  the path inside it. Final new text: delete lines 98-102 entirely (the
  whole `if/elif/else/fi` block deciding which branch to put `main/` on)
  and replace with nothing -- `main/` is created once, tracks `main`,
  and is never switched again by this script or any other. A seat that
  needs `records/pomar` gets it as a registered SOW worktree
  (`git -C /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/main
  worktree add -b records/pomar
  /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/worktrees/<seat>/records-pomar
  origin/main`), run by that seat's own SOW setup, not by this bootstrap
  script.
- **Line 111: retire, do not path-substitute.** `echo "    ~/zeo/bin/zclaude pomar ~/zeo/code/pomar $SEAT"` launches a seat with its cwd inside `main/` --
  the other half of the same finding. Final new text: delete this line.
  `zclaude` launches into a registered SOW worktree path once that
  worktree exists (e.g.
  `~/zeo/bin/zclaude pomar /Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/worktrees/<seat>/<sow-id> $SEAT`),
  never into `main/`; this bootstrap script, which runs before any SOW
  worktree exists, should print that a worktree must be created first,
  not a command that launches into `main/`.

## Org bucket, resolved

zeoreviewer's PR #2311 read
(`msg-zeoreviewer-zrv-pomarcc-five-records-verdicts-20261112`) confirmed
the records-repo clone's bucket is `zeroemployeeorg`, not the
`rodriveracom` (its GitHub owner) this folder first proposed. All paths
above now use `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/main`.
No longer open.
