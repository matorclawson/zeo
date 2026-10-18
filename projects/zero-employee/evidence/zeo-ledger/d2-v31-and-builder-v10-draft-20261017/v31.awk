# builds d2-check-v31.sh from d2-check-v30.sh (exact-line edits, each must fire once)
NR==2 { print "# d2-check-v31.sh - (v31 DRAFT, nothing installed, on the council review of v30, zc-ldg-d2-v30-cd14-v1: CHANGES, one P1 and three P2s; v30 is not edited. v31 vs v30: (1) the approved pin sha256 (the Architect's foreign-mint-carry21.json at a2a1b625, ruling msg-architect-20261017T045203Z-4eb4bd) is written INTO the script and PIN_SHA256 is gone: a PIN_FILE that does not hash to it refuses; (2) the pin is bound to a fixed stream list (zeo-rt) and its count must equal its key count; (3) the pin file is copied once into the out-dir, hashed there and read only from the copy; its sha256 is printed in the report; PIN_FILE must be absolute; (4) the zeoconnect-ops SCRIPTS lane of v30 is DROPPED (the council holds it until the Architect rules; the zeoconnect-ops lane is v29's again); (5) P3s: a grep error (exit 2) refuses instead of reading as an empty list, a path whose blob cannot be read is not allowed, awk reads the path from the environment, not -v. The five seat lanes of v30 stay unchanged.)"; print; c1++; next }
index($0, "if [ -n \"${PIN_FILE:-}\" ]; then { [ -f \"$PIN_FILE\" ]")==1 {
  print "APPROVED_PIN_SHA256=\"75d047f58d8ab6e5561813a75a96ac32c7467b6a2873b8d0123dcced2c184f2d\"; PINNED_STREAMS=\" zeo-rt \"; PIN_COPY=\"\"; PINSHA=none"
  print "if [ -n \"${PIN_FILE:-}\" ]; then"
  print "  case \"$PIN_FILE\" in /*) ;; *) echo \"REFUSE: PIN_FILE must be an absolute path\"; exit 2;; esac"
  print "  case \"$PINNED_STREAMS\" in *\" $S \"*) ;; *) echo \"REFUSE: no pin is approved for stream $S\"; exit 2;; esac"
  print "  [ -f \"$PIN_FILE\" ] || { echo \"REFUSE: PIN_FILE does not exist\"; exit 2; }"
  print "  mkdir -p \"$O\"; cp \"$PIN_FILE\" \"$O/pin-copy.json\"; PIN_COPY=\"$O/pin-copy.json\"; PINSHA=$(shasum -a 256 < \"$PIN_COPY\" | cut -c1-64)"
  print "  [ \"$PINSHA\" = \"$APPROVED_PIN_SHA256\" ] || { echo \"REFUSE: PIN_FILE is not the approved pin file (sha256 $PINSHA)\"; exit 2; }"
  print "  [ \"$(jq '.paths_sha256 | length' \"$PIN_COPY\")\" = \"$(jq -r '.count' \"$PIN_COPY\")\" ] || { echo \"REFUSE: the pin count does not equal its key count\"; exit 2; }"
  print "fi"
  c2++; next }
index($0, "  zeoconnect-ops) LANE=")==1 { print "  zeoconnect-ops) LANE='^(projects/zeoconnect/(sow|evidence)/zeoconnect-ops/|learnings/zeoconnect-ops/)';;"; c3++; next }
index($0, "echo \"## lane outside:\"; cut -f2 ")==1 {
  print "echo \"## lane outside:\"; cut -f2 \"$O/diff-$S.tsv\" | grep -vE \"$LANE\" > \"$O/outside-$S.txt\"; rcg=${PIPESTATUS[1]}"
  print "[ \"$rcg\" -le 1 ] || { echo \"REFUSE: the lane check failed (grep exit $rcg)\"; fail=1; }"
  c4++; next }
index($0, "  want=\"\"; [ -n \"${PIN_FILE:-}\" ] && want=")==1 { print "  want=\"\"; [ -n \"$PIN_COPY\" ] && want=$(jq -r --arg p \"$p\" '.paths_sha256[$p] // empty' \"$PIN_COPY\" 2>/dev/null)"; c5++; next }
index($0, "  if [ -n \"$want\" ] && [ \"$got\" = \"$want\" ] && awk -F'\\t' -v p=\"$p\"")==1 {
  print "  if [ -n \"$want\" ] && [ \"$got\" = \"$want\" ] && git cat-file -e \"$H:$p\" 2>/dev/null && PP=\"$p\" awk -F'\\t' '$2==ENVIRON[\"PP\"] && $1==\"A\"{f=1} END{exit !f}' \"$O/diff-$S.tsv\"; then PINNED=$((PINNED+1)); echo \"pinned-allowed $p sha256 $got\""
  c6++; next }
index($0, "[ \"$n\" = 0 ] && echo \"none ($PINNED path(s) allowed by the pin file")==1 {
  print "[ \"$n\" = 0 ] && echo \"none ($PINNED path(s) allowed by the approved pin, sha256 $PINSHA)\" || fail=1"; c7++; next }
{ print }
END { if (c1!=1||c2!=1||c3!=1||c4!=1||c5!=1||c6!=1||c7!=1) { print "EDIT COUNT WRONG " c1 c2 c3 c4 c5 c6 c7 > "/dev/stderr"; exit 1 } }
