#!/bin/bash
# pomar-rodbot-setup-v1.sh (2026-09-23): the rodbot half of the Pomar host setup (charter rev 2 §3b, §4).
# Run AS rodbot, over SSH (ssh rodbot@<mac>) or in rodbot's desktop session:
#   bash ~/zeo/bin/pomar-rodbot-setup-v1.sh
# It is interactive where only the operator can act:
#   - the seat's GitHub login (browser flow: open the URL on your iMac and sign in as the seat);
#   - rodbot's login keychain, if the account has never logged in on the desktop;
#   - installing Claude Code for rodbot, if it's missing (it asks first).
# Safe to run again: every step checks before it acts. It deletes nothing and pushes nothing.
# Exit: 0 all OK; 1 a step FAILED or is still pending; 64 usage.
set -u
export PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"

[ "$(id -un)" = rodbot ] || { echo "run this as rodbot" >&2; exit 64; }
if dseditgroup -o checkmember -m rodbot admin >/dev/null 2>&1; then echo "rodbot must be a standard user" >&2; exit 64; fi

Z="$HOME/zeo"
SEAT="$(cat "$Z/setup/seat" 2>/dev/null || echo matorclawson)"
export GH_CONFIG_DIR="$HOME/.config/zeo-seats/$SEAT"
STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
mkdir -p "$Z/tmp/pomar/setup-logs"
LOG="$Z/tmp/pomar/setup-logs/pomar-rodbot-setup-$STAMP.log"
exec > >(tee -a "$LOG") 2>&1
echo "pomar-rodbot-setup-v1 $STAMP seat=$SEAT log=$LOG"

FAILS=0
step() { echo; echo "=== $* ==="; }
ok()   { echo "OK   $*"; }
bad()  { echo "FAIL $*"; FAILS=$((FAILS+1)); }
todo() { echo "TODO $*"; FAILS=$((FAILS+1)); }
ask()  { printf '%s [y/N] ' "$1"; read -r a; [ "$a" = y ] || [ "$a" = Y ]; }

step "1. kit present"
for f in "$Z/bin/zclaude" "$Z/setup/pomar-settings.local.json" "$Z/tmp/pomar/inbox/pomar-first-message-v1.md"; do
  [ -f "$f" ] && ok "$f" || bad "missing $f (rerun pomar-host-setup-v1.sh apply as the admin)"
done

step "2. login keychain"
# Claude Code and gh keep credentials safer in the keychain; an account that never logged in on the desktop has none.
if [ -f "$HOME/Library/Keychains/login.keychain-db" ]; then ok "login keychain exists"
else
  echo "    rodbot has no login keychain yet (it has never logged in on the desktop)."
  if ask "Create it now? You'll type a password twice; use rodbot's account password so it unlocks at login."; then
    security create-keychain login.keychain && security default-keychain -s login.keychain && security login-keychain -s login.keychain \
      && ok "login keychain created" || bad "could not create the login keychain; log in once as rodbot with Screen Sharing instead"
  else todo "login keychain: log in once as rodbot via Screen Sharing, or rerun and answer y"; fi
fi
if [ -f "$HOME/Library/Keychains/login.keychain-db" ] && ! security show-keychain-info login.keychain >/dev/null 2>&1; then
  echo "    The keychain is locked in this session; unlocking it (rodbot's password):"
  security unlock-keychain login.keychain && ok "keychain unlocked" || bad "keychain still locked"
fi

step "3. tools"
for t in git gh tmux; do p="$(command -v "$t")"; [ -n "$p" ] && ok "$t: $p" || { [ "$t" = tmux ] && echo "NOTE tmux absent (optional; the admin can: brew install tmux)" || bad "$t missing (the admin installs it)"; }; done
if command -v claude >/dev/null 2>&1; then ok "claude: $(command -v claude) ($(claude --version 2>/dev/null | head -1))"
else
  if ask "Claude Code is not installed for rodbot. Install it now with Anthropic's official installer (curl -fsSL https://claude.ai/install.sh | bash)?"; then
    curl -fsSL https://claude.ai/install.sh | bash && ok "claude installed: $(command -v claude)" || bad "claude install failed"
  else todo "install Claude Code for rodbot"; fi
fi

step "4. the seat's GitHub login ($SEAT)"
mkdir -p "$GH_CONFIG_DIR" && chmod 700 "$GH_CONFIG_DIR"
if command -v gh >/dev/null 2>&1; then
  if ! gh auth status --hostname github.com >/dev/null 2>&1; then
    echo "    Open the URL it prints on your iMac, enter the code, and sign in as $SEAT (not as yourself)."
    gh auth login --hostname github.com --git-protocol https --web --insecure-storage || bad "gh auth login did not complete"
  fi
  LOGIN="$(gh api user --jq .login 2>/dev/null)"
  if [ "$LOGIN" = "$SEAT" ]; then ok "gh is signed in as $SEAT (token file under $GH_CONFIG_DIR, mode 600)"
  elif [ -n "$LOGIN" ]; then bad "gh is signed in as $LOGIN, not $SEAT: run 'GH_CONFIG_DIR=$GH_CONFIG_DIR gh auth logout' and rerun"
  else todo "gh not signed in"; fi
  if [ "$LOGIN" = "$SEAT" ]; then
    gh auth setup-git --hostname github.com && ok "git uses gh for github.com credentials" || bad "gh auth setup-git failed"
    if [ -z "$(git config --global user.email)" ]; then
      ID="$(gh api user --jq .id)"; NAME="$(gh api user --jq '.name // .login')"
      git config --global user.name "$NAME" && git config --global user.email "${ID}+${SEAT}@users.noreply.github.com" && ok "git identity: $NAME <${ID}+${SEAT}@users.noreply.github.com>"
    else ok "git identity already set: $(git config --global user.name) <$(git config --global user.email)>"; fi
  fi
fi

step "5. checkouts"
if [ "${LOGIN:-}" = "$SEAT" ]; then
  if [ -d "$Z/code/pomar/.git" ]; then ok "pomar checkout exists"
  elif gh repo view rodriveracom/pomar >/dev/null 2>&1; then
    git clone https://github.com/rodriveracom/pomar.git "$Z/code/pomar" && ok "cloned rodriveracom/pomar" || bad "clone of pomar failed"
  else todo "rodriveracom/pomar doesn't exist or $SEAT can't see it: create it (private, with a README) and give $SEAT write access, then rerun"; fi
  if [ -d "$Z/code/pomar/.git" ]; then
    mkdir -p "$Z/code/pomar/.claude"
    cmp -s "$Z/setup/pomar-settings.local.json" "$Z/code/pomar/.claude/settings.local.json" || cp "$Z/setup/pomar-settings.local.json" "$Z/code/pomar/.claude/settings.local.json"
    grep -qx '.claude/settings.local.json' "$Z/code/pomar/.git/info/exclude" 2>/dev/null || echo '.claude/settings.local.json' >> "$Z/code/pomar/.git/info/exclude"
    ok "permission settings installed in the pomar checkout"
  fi
  if [ -d "$Z/code/org-pomar/.git" ]; then ok "org records checkout exists"
  else git clone https://github.com/rodriveracom/org-zeroemployeeorg.git "$Z/code/org-pomar" && ok "cloned the org repo" || bad "clone of org-zeroemployeeorg failed"; fi
  if [ -d "$Z/code/org-pomar/.git" ]; then
    B="$(git -C "$Z/code/org-pomar" rev-parse --abbrev-ref HEAD)"
    if [ "$B" = records/pomar ]; then ok "org checkout on records/pomar"
    elif git -C "$Z/code/org-pomar" ls-remote --exit-code --heads origin records/pomar >/dev/null 2>&1; then
      git -C "$Z/code/org-pomar" switch --track origin/records/pomar && ok "tracking origin/records/pomar" || bad "switch to records/pomar failed"
    else git -C "$Z/code/org-pomar" switch -c records/pomar origin/main && ok "records/pomar created from origin/main (not pushed)" || bad "could not create records/pomar"; fi
  fi
else todo "checkouts wait for the seat's GitHub login"; fi

step "6. inbox"
(cd "$Z/tmp/pomar/inbox" && shasum -a 256 *) | sed 's/^/    /'

echo
if [ "$FAILS" -eq 0 ]; then
  echo "READY. Start the stream (in tmux if you have it):"
  echo "    ~/zeo/bin/zclaude pomar ~/zeo/code/pomar $SEAT"
  echo "Then type this as the first message:"
  echo "    Read ~/zeo/tmp/pomar/inbox/pomar-first-message-v1.md and follow it."
  echo "RESULT OK (log $LOG)"; exit 0
else echo "RESULT NOT-READY items=$FAILS: fix the FAIL/TODO lines and rerun (log $LOG)"; exit 1; fi
