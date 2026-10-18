# builds d2-check-v30.sh from d2-check-v29.sh by exact-line edits; each edit must fire exactly once (checked after)
NR==2 {
  print "# d2-check-v30.sh - (v30 DRAFT, nothing installed, not reviewed: zeo-ledger's proposal on the open lane questions of 2026-10-17. Changes from v29, all of them: (1) the zeoconnect-ops lane also admits projects/zeoconnect/scripts/zeoconnect-ops/; (2) five new seat lanes: zeoconnect-tools, zeo-rt-sched, pomar-guest, zeointegrations, zeo-rt-review; (3) an optional hash-pinned allowance: when PIN_FILE and PIN_SHA256 are set (PIN_SHA256 must equal the sha256 of PIN_FILE, else REFUSE), a path outside the lane is allowed only if it is an ADDED path listed in PIN_FILE .paths_sha256 AND its blob at the head hashes to the pinned value; every other outside path still refuses. Nothing else changes.)"
  print; c2++; next
}
index($0, "cd \"$GD\" || exit 2")==1 {
  print
  print "if [ -n \"${PIN_FILE:-}\" ]; then { [ -f \"$PIN_FILE\" ] && [ \"$(shasum -a 256 < \"$PIN_FILE\" | cut -c1-64)\" = \"${PIN_SHA256:-x}\" ]; } || { echo \"REFUSE: PIN_FILE needs PIN_SHA256 equal to its sha256\"; exit 2; }; fi"
  c3++; next
}
index($0, "  zeoconnect-ops) LANE=")==1 {
  print "  zeoconnect-ops) LANE='^(projects/zeoconnect/(sow|evidence)/zeoconnect-ops/|projects/zeoconnect/scripts/zeoconnect-ops/|learnings/zeoconnect-ops/)';;"
  c4++; next
}
index($0, "  *) echo \"REFUSE: no lane for $S\"; exit 2;;")==1 {
  print "  zeoconnect-tools) LANE='^(projects/zeoconnect/(sow|evidence)/zeoconnect-tools/|learnings/zeoconnect-tools/)';;"
  print "  zeo-rt-sched) LANE='^(projects/zero-employee/(sow|evidence)/zeo-rt-sched/|learnings/zeo-rt-sched/)';;"
  print "  pomar-guest) LANE='^(projects/pomar/(sow|evidence)/pomar-guest/|learnings/pomar-guest/)';;"
  print "  zeointegrations) LANE='^(projects/zeointegrations/(sow|evidence)/zeointegrations/|learnings/zeointegrations/)';;"
  print "  zeo-rt-review) LANE='^(projects/zero-employee/(sow|evidence)/zeo-rt-review/|learnings/zeo-rt-review/)';;"
  print; c5++; next
}
index($0, "echo \"## lane outside:\"; n=$(cut -f2")==1 {
  print "echo \"## lane outside:\"; cut -f2 \"$O/diff-$S.tsv\" | grep -vE \"$LANE\" > \"$O/outside-$S.txt\" || true"
  print "n=0; PINNED=0"
  print "while IFS= read -r p; do [ -n \"$p\" ] || continue"
  print "  want=\"\"; [ -n \"${PIN_FILE:-}\" ] && want=$(jq -r --arg p \"$p\" '.paths_sha256[$p] // empty' \"$PIN_FILE\" 2>/dev/null)"
  print "  got=\"\"; [ -n \"$want\" ] && got=$(git cat-file blob \"$H:$p\" 2>/dev/null | shasum -a 256 | cut -c1-64)"
  print "  if [ -n \"$want\" ] && [ \"$got\" = \"$want\" ] && awk -F'\\t' -v p=\"$p\" '$2==p && $1==\"A\"{f=1} END{exit !f}' \"$O/diff-$S.tsv\"; then PINNED=$((PINNED+1)); echo \"pinned-allowed $p sha256 $got\""
  print "  else echo \"$p\" | tee /dev/stderr; n=$((n+1)); fi"
  print "done < \"$O/outside-$S.txt\""
  print "[ \"$n\" = 0 ] && echo \"none ($PINNED path(s) allowed by the pin file ${PIN_FILE:-unset})\" || fail=1"
  c6++; next
}
{ print }
END { if (c2!=1||c3!=1||c4!=1||c5!=1||c6!=1) { print "EDIT COUNT WRONG " c2 c3 c4 c5 c6 > "/dev/stderr"; exit 1 } }
