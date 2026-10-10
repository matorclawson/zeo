#!/bin/bash
# Attended gold publication using the operator's own GitHub identity.
set -euo pipefail
export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin LC_ALL=C TZ=UTC
umask 077
[ "$(id -u)" != 0 ] && [ "$(id -un)" = riverar ] || { echo 'Run as riverar, without sudo.'; exit 1; }
[ "$(scutil --get LocalHostName)" = ENG-UK-0006 ] || exit 1
[ "$#" = 2 ] || { echo 'usage: publish-owner.sh draft|verify|publish PINNED_MANIFEST_SHA256'; exit 2; }
action=$1; expected=$2
case "$action" in draft|verify|publish) ;; *) exit 2;; esac
[[ "$expected" =~ ^[a-f0-9]{64}$ ]] || exit 2
dir=$(cd "$(dirname "$0")" && pwd -P)
cd "$dir"
[ ! -L HANDOFF-SHA256SUMS ] && [ "$(shasum -a 256 HANDOFF-SHA256SUMS | awk '{print $1}')" = "$expected" ] || exit 1
shasum -a 256 -c HANDOFF-SHA256SUMS
command -v gh >/dev/null || { echo 'GitHub CLI is missing. No account or release changed.'; exit 1; }
[ "$(gh api user --jq .login)" = rodriveracom ] || { echo 'Wrong GitHub identity. Use your own intended operator session; no credentials are copied.'; exit 1; }
repo=zeroemployeeorg/pomar
version=v0.1.0-rc.1
source=85dfabbce7b826a5b1b5a0c103f6b82b635ece75
asset=pomar-$version-darwin-arm64.tar.gz
# GitHub compares the pinned reviewed source with current main. Only an
# identical source or a main descendant may be published.
relation=$(gh api "repos/$repo/compare/$source...main" --jq .status)
case "$relation" in identical|ahead) ;; *) echo 'Pinned source is not accepted on main.'; exit 1;; esac
if [ "$action" = draft ]; then
 if gh api "repos/$repo/releases/tags/$version" > /dev/null 2>&1; then
  echo 'Release already exists. Inspect and use verify; no version or assets overwritten.'; exit 1
 fi
 # Refuse any pre-existing tag. Do not guess whether it is equivalent.
 if gh api "repos/$repo/git/ref/tags/$version" > /dev/null 2>&1; then
  echo 'Tag already exists. Inspect its binding; nothing overwritten.'; exit 1
 fi
 gh release create "$version" "$asset" SHA256SUMS release.json install.sh --repo "$repo" --target "$source" --draft --prerelease --latest=false --title 'Pomar v0.1.0-rc.1 — developer preview' --notes-file release-notes.txt
fi
work=$(mktemp -d /private/var/tmp/pomar-release-readback.XXXXXX)
echo "Retained public-asset verification: $work"
gh api "repos/$repo/releases/tags/$version" > "$work/release.json"
[ "$(gh api "repos/$repo/releases/tags/$version" --jq .target_commitish)" = "$source" ] || exit 1
[ "$(gh api "repos/$repo/releases/tags/$version" --jq .prerelease)" = true ] || exit 1
gh api "repos/$repo/releases/tags/$version" --jq '.assets[].name' | sort > "$work/names"
printf '%s\n' "$asset" SHA256SUMS release.json install.sh | sort > "$work/expected-names"
cmp "$work/names" "$work/expected-names"
gh release download "$version" --repo "$repo" --dir "$work/assets" --pattern "$asset" --pattern SHA256SUMS --pattern release.json --pattern install.sh
for f in "$asset" SHA256SUMS release.json install.sh; do cmp "$dir/$f" "$work/assets/$f"; done
(cd "$work/assets" && shasum -a 256 -c SHA256SUMS)
mkdir "$work/extracted"
tar -xzf "$work/assets/$asset" -C "$work/extracted"
bundle=$work/extracted/pomar-$version-darwin-arm64
"$bundle/bin/pomar" install -bundle "$bundle" -prefix "$work/install"
"$work/install/current/bin/pomar" version
"$work/install/current/bin/pomar" help > "$work/help.txt"
if [ "$action" = publish ]; then
 [ "$(gh api "repos/$repo/releases/tags/$version" --jq .draft)" = true ] || { echo 'Already published; verify public download independently.'; exit 1; }
 [ -f "$dir/independent-draft-acceptance.txt" ] && [ ! -L "$dir/independent-draft-acceptance.txt" ] || { echo 'Wait for Codex independent exact draft asset/install receipt.'; exit 1; }
 grep -Fx "manifest_sha256=$expected" independent-draft-acceptance.txt >/dev/null
 grep -Fx "source=$source" independent-draft-acceptance.txt >/dev/null
 grep -Fx 'verdict=PASS' independent-draft-acceptance.txt >/dev/null
 gh release edit "$version" --repo "$repo" --draft=false --prerelease --latest=false
 echo "Published: https://github.com/$repo/releases/tag/$version"
else
 echo 'Draft exact assets and isolated installation verified. Return this result for independent Codex draft readback before publication.'
fi
