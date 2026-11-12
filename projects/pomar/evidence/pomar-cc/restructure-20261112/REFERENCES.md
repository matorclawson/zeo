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
  new:
  `"routine under /Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/ prefix: make verify, make test, make vet, make gofmt, make hygiene, make swift-build, make swift-sign, make swift-test (Makefile targets from this repo)"`

## 3-4. `~/zeo/bin/pomar-lint-in-guest`

- Line 11, old:
  `id=$1; rel=$2; root=${3:-$HOME/zeo/code/org-pomar}`
  new:
  `id=$1; rel=$2; root=${3:-/Volumes/AIPEMedia1/code/rodriveracom/org-zeroemployeeorg/main}`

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
Proposing straight path substitutions below, but flagging this script's
repo identities as already stale independent of the move -- the Architect
should decide whether to fix both at once or treat this script as
superseded already.

- Line 84: `if [ -d "$Z/code/pomar/.git" ]; then ok "pomar checkout exists"` → `if [ -d "/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/.git" ]; then ok "pomar checkout exists"`
- Line 86: `git clone https://github.com/rodriveracom/pomar.git "$Z/code/pomar" && ok "cloned rodriveracom/pomar" || bad "clone of pomar failed"` → clone URL itself needs the Architect's call (see note above); path portion becomes `"/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main"`
- Line 88: `if [ -d "$Z/code/pomar/.git" ]; then` → `if [ -d "/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/.git" ]; then`
- Line 89: `mkdir -p "$Z/code/pomar/.claude"` → `mkdir -p "/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/.claude"`
- Line 90: `cmp -s "$Z/setup/pomar-settings.local.json" "$Z/code/pomar/.claude/settings.local.json" || cp "$Z/setup/pomar-settings.local.json" "$Z/code/pomar/.claude/settings.local.json"` → both `"$Z/code/pomar/..."` instances become `"/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/..."`
- Line 91: `grep -qx '.claude/settings.local.json' "$Z/code/pomar/.git/info/exclude" 2>/dev/null || echo '.claude/settings.local.json' >> "$Z/code/pomar/.git/info/exclude"` → both `"$Z/code/pomar/..."` instances become `"/Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main/..."`
- Line 94: `if [ -d "$Z/code/org-pomar/.git" ]; then ok "org records checkout exists"` → `if [ -d "/Volumes/AIPEMedia1/code/rodriveracom/org-zeroemployeeorg/main/.git" ]; then ok "org records checkout exists"`
- Line 95: `else git clone https://github.com/rodriveracom/org-zeroemployeeorg.git "$Z/code/org-pomar" && ok "cloned the org repo" || bad "clone of org-zeroemployeeorg failed"; fi` → path portion becomes `"/Volumes/AIPEMedia1/code/rodriveracom/org-zeroemployeeorg/main"`
- Line 96: `if [ -d "$Z/code/org-pomar/.git" ]; then` → `if [ -d "/Volumes/AIPEMedia1/code/rodriveracom/org-zeroemployeeorg/main/.git" ]; then`
- Line 97: `B="$(git -C "$Z/code/org-pomar" rev-parse --abbrev-ref HEAD)"` → `B="$(git -C "/Volumes/AIPEMedia1/code/rodriveracom/org-zeroemployeeorg/main" rev-parse --abbrev-ref HEAD)"`
- Line 99: `elif git -C "$Z/code/org-pomar" ls-remote --exit-code --heads origin records/pomar >/dev/null 2>&1; then` → `elif git -C "/Volumes/AIPEMedia1/code/rodriveracom/org-zeroemployeeorg/main" ls-remote --exit-code --heads origin records/pomar >/dev/null 2>&1; then`
- Line 100: `git -C "$Z/code/org-pomar" switch --track origin/records/pomar && ok "tracking origin/records/pomar" || bad "switch to records/pomar failed"` → `git -C "/Volumes/AIPEMedia1/code/rodriveracom/org-zeroemployeeorg/main" switch --track origin/records/pomar && ok "tracking origin/records/pomar" || bad "switch to records/pomar failed"`
- Line 101: `else git -C "$Z/code/org-pomar" switch -c records/pomar origin/main && ok "records/pomar created from origin/main (not pushed)" || bad "could not create records/pomar"; fi` → `else git -C "/Volumes/AIPEMedia1/code/rodriveracom/org-zeroemployeeorg/main" switch -c records/pomar origin/main && ok "records/pomar created from origin/main (not pushed)" || bad "could not create records/pomar"; fi`
- Line 111: `echo "    ~/zeo/bin/zclaude pomar ~/zeo/code/pomar $SEAT"` → `echo "    ~/zeo/bin/zclaude pomar /Volumes/AIPEMedia1/code/zeroemployeeorg/pomar/main $SEAT"`

## Org-bucket uncertainty (flagged, not assumed silently)

The layout's five org buckets are rodriveracom, ducktyper-ai, profrodai,
zeroemployeeorg, rasahq, with prefix rules given only for dt-*/quack*,
zeo*, profrod*, rasa*. My records-repo clone's gold name is
`org-zeroemployeeorg` (GitHub owner `rodriveracom`) -- it matches no
listed prefix literally. I'm proposing `rodriveracom/org-zeroemployeeorg`
(matching the GitHub owner, and `rodriveracom` is itself one of the five
listed buckets, which must exist for repos like this one that don't fit
the other four orgs' prefixes). Please confirm or correct before this
moves.
