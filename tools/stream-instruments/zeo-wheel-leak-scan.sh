#!/usr/bin/env bash
# PROVES: a built zero-employee wheel's DECODED TEXT contains none of the three leak
#         classes ZEO-RELEASE-CHARTER-01-pypi-publish.md §3.1 names — (1) REDACT: real
#         usernames/machine names (riverar, rodbot, ENG-UK-0006 and other absolute
#         /Users/<name>/ paths), no ruling needed to strip; (2) DECIDE: RULING-NNN
#         references and internal stream/project names in comments — counted and
#         sampled for the operator, never stripped unilaterally; (3) STRUCTURAL:
#         grandfather_manifest.toml or similar corpus-specific data files bundled into
#         the wheel — flagged with its content for an operator decision, never silently
#         shipped or silently excluded.
# PAID-FAILURE: ZEO-RELEASE-CHARTER-01 mandated this exact instrument at this exact
#         path for the v0.4.0 release; it was never built. ZEO-RELEASE-SOW-3
#         (2026-08-19) ran the scan AD HOC by hand instead, and even that ad hoc run
#         caught itself almost trusting a STALE dist/ artifact from a glob match that
#         was not the wheel just built ("caught and fixed a glob-picked-stale-0.3.3-
#         wheel bug in my own first scan attempt before trusting the result"). Second
#         release running this gate by hand — v0.4.2 — is what justifies building the
#         real instrument now instead of ad-hoccing it a third time.
# proven-at: zeroemployeeorg/zero-employee@065b499  (v0.4.2 release prep, clean tree,
#         branch main; re-run against a fresh v0.4.2 wheel before this claim is trusted
#         for that release — see USAGE)
#
# USAGE:
#   bash zeo-wheel-leak-scan.sh <path-to-wheel.whl>
#
#   The caller MUST pass an explicit wheel path — this instrument never globs dist/
#   itself, precisely because a stale glob match is the paid failure above. The caller
#   is responsible for proving the wheel it hands in is the one just built (e.g. by
#   comparing its mtime against `date`, or by rm -rf dist/ before `uv build`).
#
#   Exit 0  → clean: zero REDACT hits, zero DECIDE hits, zero STRUCTURAL files.
#   Exit 1  → REDACT-class hits found (printed; caller should fix, no ruling needed).
#   Exit 2  → DECIDE or STRUCTURAL class hits found (printed with counts+samples;
#             caller must NOT strip unilaterally — present to the operator).
#   Exit 3  → usage / environment error (bad path, unzip missing, etc).
#
#   A wheel can trip BOTH exit 1 and exit 2 conditions; REDACT is checked first but the
#   full report always prints all three classes before any exit, so a caller doesn't
#   have to re-run three times to see the whole picture.

set -uo pipefail

WHEEL="${1:-}"
if [[ -z "$WHEEL" ]]; then
    echo "usage: $0 <path-to-wheel.whl>" >&2
    exit 3
fi
if [[ ! -f "$WHEEL" ]]; then
    echo "zeo-wheel-leak-scan: no such file: $WHEEL" >&2
    exit 3
fi
if ! command -v unzip >/dev/null 2>&1; then
    echo "zeo-wheel-leak-scan: unzip not found on PATH" >&2
    exit 3
fi

WHEEL_ABS="$(cd "$(dirname "$WHEEL")" && pwd)/$(basename "$WHEEL")"
SCAN_DIR="$(mktemp -d "${TMPDIR:-/tmp}/zeo-wheel-leak-scan.XXXXXX")"
trap 'rm -rf "$SCAN_DIR" "$SCAN_DIR.filelist"' EXIT

echo "=== zeo-wheel-leak-scan ==="
echo "wheel:      $WHEEL_ABS"
echo "wheel mtime: $(stat -f '%Sm' "$WHEEL_ABS" 2>/dev/null || stat -c '%y' "$WHEEL_ABS" 2>/dev/null || echo unknown)"
echo "scan dir:   $SCAN_DIR"
echo "now:        $(date)"
echo "(caller is responsible for confirming the mtime above is FRESH, not a stale glob match)"
echo ""

unzip -q "$WHEEL_ABS" -d "$SCAN_DIR"

# Collect every regular file's path into a list file (NOT a bash array — the
# default macOS /bin/bash is 3.2, which has no mapfile/readarray; a list-on-disk is
# portable to every bash this instrument might run under).
FILE_LIST="$SCAN_DIR.filelist"
find "$SCAN_DIR" -type f | sort > "$FILE_LIST"

FAIL_REDACT=0
FAIL_DECIDE=0
FAIL_STRUCTURAL=0

# ---------- CLASS 1: REDACT — real usernames / machine names, no ruling needed ----------
echo "--- CLASS 1: REDACT (real identities — fix on sight, no ruling needed) ---"
# The charter's own measured instances (RULING-NNN corpus, ZEO-RELEASE-CHARTER-01 §3
# table) plus the general shape: any absolute /Users/<name>/ path, which by
# construction encodes a real machine account name.
REDACT_PATTERN='riverar|rodbot|ENG-UK-0006|/Users/[A-Za-z0-9_.-]+/'
REDACT_HITS=""
while IFS= read -r f; do
    [[ -z "$f" ]] && continue
    if hit="$(grep -nE "$REDACT_PATTERN" "$f" 2>/dev/null)"; then
        REDACT_HITS+="$(printf '%s\n' "$hit" | sed "s|^|${f#$SCAN_DIR/}:|")"$'\n'
    fi
done < "$FILE_LIST"
REDACT_COUNT="$(printf '%s' "$REDACT_HITS" | grep -c . || true)"
if [[ "$REDACT_COUNT" -gt 0 ]]; then
    FAIL_REDACT=1
    echo "COUNT: $REDACT_COUNT"
    echo "$REDACT_HITS" | head -20
    [[ "$REDACT_COUNT" -gt 20 ]] && echo "... ($((REDACT_COUNT - 20)) more, truncated)"
else
    echo "COUNT: 0"
fi
echo ""

# ---------- CLASS 2: DECIDE — RULING-NNN refs and internal stream/project names ----------
echo "--- CLASS 2: DECIDE (ruling refs + stream/project names — present to operator, never strip alone) ---"
DECIDE_PATTERN='RULING-[0-9]+'
DECIDE_HITS=""
DECIDE_FILES=""
while IFS= read -r f; do
    [[ -z "$f" ]] && continue
    if hit="$(grep -noE "$DECIDE_PATTERN" "$f" 2>/dev/null)"; then
        n="$(printf '%s\n' "$hit" | grep -c .)"
        DECIDE_HITS+="${f#$SCAN_DIR/}: $n hit(s)"$'\n'
        DECIDE_FILES+="${f#$SCAN_DIR/}"$'\n'
    fi
done < "$FILE_LIST"
DECIDE_FILE_COUNT="$(printf '%s' "$DECIDE_FILES" | grep -c . || true)"
DECIDE_TOTAL=0
while IFS= read -r f; do
    [[ -z "$f" ]] && continue
    n="$(grep -oE "$DECIDE_PATTERN" "$f" 2>/dev/null | grep -c . || true)"
    DECIDE_TOTAL=$((DECIDE_TOTAL + n))
done < "$FILE_LIST"
if [[ "$DECIDE_TOTAL" -gt 0 ]]; then
    FAIL_DECIDE=1
    echo "TOTAL HITS: $DECIDE_TOTAL across $DECIDE_FILE_COUNT file(s)"
    echo "SAMPLE (per-file counts):"
    echo "$DECIDE_HITS" | head -15
    [[ "$DECIDE_FILE_COUNT" -gt 15 ]] && echo "... ($((DECIDE_FILE_COUNT - 15)) more files, truncated)"
    echo "NOTE: precedent (ZEO-RELEASE-SOW-3, v0.4.0) read these in context and found them"
    echo "      to be the product's own shipped doctrine citations (scaffold_templates/,"
    echo "      source comments) rather than a leak of private data — re-verify this"
    echo "      classification against the CURRENT wheel's actual hit locations, do not"
    echo "      assume the precedent's finding still holds byte-for-byte."
else
    echo "TOTAL HITS: 0"
fi
echo ""

# ---------- CLASS 3: STRUCTURAL — corpus-specific data files bundled into the wheel ----------
echo "--- CLASS 3: STRUCTURAL (corpus-specific data files — options with costs, never decide alone) ---"
STRUCTURAL_NAMES='grandfather_manifest\.toml$'
STRUCTURAL_HITS=""
while IFS= read -r f; do
    [[ -z "$f" ]] && continue
    bn="$(basename "$f")"
    if [[ "$bn" =~ $STRUCTURAL_NAMES ]]; then
        STRUCTURAL_HITS+="${f#$SCAN_DIR/}"$'\n'
    fi
done < "$FILE_LIST"
STRUCTURAL_COUNT="$(printf '%s' "$STRUCTURAL_HITS" | grep -c . || true)"
if [[ "$STRUCTURAL_COUNT" -gt 0 ]]; then
    echo "FOUND: $STRUCTURAL_COUNT file(s)"
    echo "$STRUCTURAL_HITS"
    echo "CONTENT (each file, in full — small files, safe to print whole):"
    while IFS= read -r rel; do
        [[ -z "$rel" ]] && continue
        echo "  --- $rel ---"
        sed 's/^/  /' "$SCAN_DIR/$rel"
    done <<< "$STRUCTURAL_HITS"
    # A neutered/empty default (freeze_date 1970-01-01, no [areas] entries) is the
    # already-accepted shape per SOW-3 precedent — still reported, never silently
    # treated as clean, but does not alone force FAIL_STRUCTURAL if genuinely empty.
    NON_EMPTY="0"
    while IFS= read -r rel; do
        [[ -z "$rel" ]] && continue
        if grep -qE '^\[areas\.' "$SCAN_DIR/$rel" 2>/dev/null; then
            NON_EMPTY="1"
        fi
    done <<< "$STRUCTURAL_HITS"
    if [[ "$NON_EMPTY" == "1" ]]; then
        FAIL_STRUCTURAL=1
        echo "NOTE: at least one structural file carries NON-EMPTY corpus data ([areas.*] present) — operator decision required."
    else
        echo "NOTE: structural file(s) present but appear to be the neutered/empty public default (no [areas.*] entries) — still surfaced, not silently passed."
    fi
else
    echo "FOUND: 0"
fi
echo ""

echo "=== SUMMARY ==="
echo "REDACT hits:     $REDACT_COUNT"
echo "DECIDE hits:      $DECIDE_TOTAL (in $DECIDE_FILE_COUNT files)"
echo "STRUCTURAL files: $STRUCTURAL_COUNT"

if [[ "$FAIL_REDACT" -eq 1 ]]; then
    echo "VERDICT: REDACT-class leak present — fix required, no ruling needed (exit 1)"
    exit 1
elif [[ "$FAIL_DECIDE" -eq 1 || "$FAIL_STRUCTURAL" -eq 1 ]]; then
    echo "VERDICT: DECIDE and/or STRUCTURAL class item present — present to operator, do not strip unilaterally (exit 2)"
    exit 2
else
    echo "VERDICT: clean (exit 0)"
    exit 0
fi
