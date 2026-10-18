#!/bin/bash
# scripts/release.sh ("make release"): the merger's release, built from a commit on gold main, in the shape zeocouncil's update
# design (2026-10-18) and zeomessenger's stage and sign-binary targets use. The Architect's order (ans_a2645bc883f0aa20): built
# with make release from the merge commit, TWICE, byte-identical, signed with ZEO Runtime Code Signing; he checks RELEASE.json
# (the pins and the two-build equality) before the bootstrap packet is paged.
#
#   make release                       needs CODESIGN_IDENTITY (the login keychain unlocked); RELEASE_UNSIGNED=1 builds an
#                                      unsigned bundle for tests and says so in RELEASE.json
#
# It refuses: a checkout with uncommitted changes; a commit that is not on gold main (nothing unmerged is ever released); a
# go other than go1.27.0; two builds that differ; a signature whose designated requirement does not pin the certificate; a
# built binary whose own `version` does not report this commit. Output: release/<12 hex of the commit>/{zeomerger, RELEASE.json
# and, when deploy/config.json exists, config.json}. Nothing is installed, copied elsewhere or run as root.
set -euo pipefail
die() { echo "release: $*" >&2; exit 1; }
cd "$(cd "$(dirname "$0")/.." && pwd -P)"

GOLD_URL=${ZEO_GOLD_URL:-git@github.com:rodriveracom/zeomerger.git}
IDENT=ac.zeo.zeomerger.zeomerger
# The signing certificate's leaf, lower case (a designated requirement reads back with the hex lowered): the same pin zmsg uses.
LEAF=093e02c58091461dddc1320ec7f163b9854590b9

[ -z "$(git status --porcelain)" ] || die "the checkout has uncommitted changes; a release is built from a commit"
H=$(git rev-parse HEAD)
V=${H:0:12}
GOLD=$(git ls-remote "$GOLD_URL" refs/heads/main | cut -f1)
[ "${#GOLD}" = 40 ] || die "cannot read gold main from $GOLD_URL"
git cat-file -e "$GOLD^{commit}" 2>/dev/null || git fetch -q "$GOLD_URL" main || die "cannot fetch gold main"
git merge-base --is-ancestor "$H" "$GOLD" || die "$H is not on gold main ($GOLD); unmerged code is never released"

GO=$(command -v go) || die "go is not on PATH"
[ "$("$GO" env GOVERSION)" = go1.27.0 ] || die "go is $("$GO" env GOVERSION), the release is built with go1.27.0"
if [ -n "${CODESIGN_IDENTITY:-}" ]; then
	SIGNED=true
elif [ "${RELEASE_UNSIGNED:-}" = 1 ]; then
	SIGNED=false
else
	die "CODESIGN_IDENTITY is required: every runnable is signed (RELEASE_UNSIGNED=1 builds an unsigned bundle for tests)"
fi

DEST=release/$V
[ ! -e "$DEST" ] || die "$DEST exists; a release is built once per commit"
WORK=$(mktemp -d "${TMPDIR:-/tmp}/zeomerger-release.XXXXXX")
mkdir -p "$WORK/home" "$WORK/tmp"

# One build: a clean environment, vendored modules only, no network, no cgo, the paths trimmed. RELEASE_GOCACHE, when set,
# shares one build cache between the two builds (the tests do, to stay fast); a real release leaves it unset, so each build
# starts from an empty cache and equality is a real proof.
build() {
	local out=$1 cache
	cache=${RELEASE_GOCACHE:-$(mktemp -d "$WORK/gocache.XXXXXX")}
	mkdir -p "$(dirname "$out")"
	env -i PATH="$(dirname "$GO"):/usr/bin:/bin" HOME="$WORK/home" TMPDIR="$WORK/tmp" GOCACHE="$cache" GOTOOLCHAIN=local GOPROXY=off \
		GOFLAGS=-mod=vendor CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 \
		"$GO" build -trimpath -ldflags "-X main.version=$V" -o "$out" ./cmd/zeomerger
}
build "$WORK/a/zeomerger"
build "$WORK/b/zeomerger"
PRESIGN=$(shasum -a 256 "$WORK/a/zeomerger" | cut -c1-64)
SECOND=$(shasum -a 256 "$WORK/b/zeomerger" | cut -c1-64)
[ "$PRESIGN" = "$SECOND" ] || die "two builds of $V differ ($PRESIGN, $SECOND): not reproducible, nothing is released"

BIN=$WORK/stage/zeomerger
mkdir -p "$WORK/stage"
cp "$WORK/a/zeomerger" "$BIN"
chmod 755 "$BIN"
if [ "$SIGNED" = true ]; then
	req="identifier \"$IDENT\" and certificate leaf = H\"$LEAF\""
	codesign --force --sign "$CODESIGN_IDENTITY" --identifier "$IDENT" --requirements "=designated => $req" "$BIN" || die "signing failed"
	codesign --verify --strict -R="$req" "$BIN" || die "the binary does not satisfy $req"
	dr=$(codesign -d -r- "$BIN" 2>&1)
	grep -qxF "designated => $req" <<<"$dr" || die "the designated requirement does not pin the certificate: $dr"
fi
SHA=$(shasum -a 256 "$BIN" | cut -c1-64)

# The built binary must say what it is: its version is this commit's 12 hex and its source commit is this commit.
got=$("$BIN" version) || die "the built binary does not run: $got"
case "$got" in
"zeomerger $V commit=$H "*) ;;
*) die "the built binary reports \"$got\", not version $V and commit $H" ;;
esac

mkdir -p "$DEST"
cp "$BIN" "$DEST/zeomerger"
CFG=
if [ -f deploy/config.json ]; then
	cp deploy/config.json "$DEST/config.json"
	CFG=$(shasum -a 256 deploy/config.json | cut -c1-64)
fi
{
	printf '{\n'
	printf '  "app": "zeomerger",\n  "version": "%s",\n  "commit": "%s",\n' "$V" "$H"
	printf '  "presign_sha256": "%s",\n  "sha256": "%s",\n' "$PRESIGN" "$SHA"
	printf '  "signed": %s,\n  "signer": "%s",\n' "$SIGNED" "$([ "$SIGNED" = true ] && echo "$IDENT" || true)"
	printf '  "two_build_equal": true,\n  "gold_main_at_build": "%s",\n' "$GOLD"
	printf '  "go_version": "go1.27.0",\n  "goos": "darwin",\n  "goarch": "arm64",\n'
	[ -z "$CFG" ] || printf '  "config_sha256": "%s",\n' "$CFG"
	printf '  "built_at": "%s"\n}\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
} >"$DEST/RELEASE.json"
echo "RESULT zeomerger-release release ok to=$V signed=$SIGNED sha256=${SHA:0:12} two_build_equal=true"
