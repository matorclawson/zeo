# classify-v3.jq (v3, for the L-C delta of 2026-09-26: seat streams for #735 zbs, #736-#739 integration and workflow PRs, #740 zeoapp, #741 #742 and #5 ducktyper or profrod; an operator post with genre ruling-response is an elders review, rule O18. v2: boot and Codex prompts are directives; <generated> bot output is evidence; FROM headers of any role and project) — L-C step 1 rule-based classifier. Input: one item object per line
# {repo, thread, kind, id, url, author, at, body, is_pr}. Output: TSV row with class, detail, rule.
# Rules are ordered; the first match wins. Every row names the rule that fired, for audit.
def lines: split("\n");
def firstline: ([lines[] | select(test("\\S"))][0] // "") | gsub("^[#*\\s>]+"; "");
def fm: if test("^\\s*---\\s*\\n") then (capture("^\\s*---\\s*\\n(?<y>[\\s\\S]*?)\\n---")?.y // "") else "" end;
def fmv($k): (fm | capture("(?m)^" + $k + ":\\s*(?<v>.*)$")?.v // "") | gsub("\\s+#.*$"; "") | gsub("^[\"']|[\"']$"; "");
def coderatio: (lines) as $L | ($L | length) as $n |
  (reduce $L[] as $l ({in:false, c:0}; if ($l | test("^\\s*```")) then .in = (.in | not) | .c += 1 elif .in then .c += 1 else . end) | .c) as $c |
  if $n == 0 then 0 else ($c / $n) end;
def rnums: [scan("R-(\\d+)") | .[0]] | unique | map("R-" + .) | join(" ");
def seatstream:
  if .repo == "zero-employee" then "zeo-rt / runtime PR"
  elif .thread == 176 then "ducktyper"
  elif (.thread == 693 or .thread == 703 or .thread == 712 or .thread == 713) then "zeo-principal"
  elif .thread == 715 then "zeoapp / newsroom"
  elif .thread == 717 then "zeo-runtime independent seat (before ZEO-RT)"
  elif .thread == 718 then "zeoapp CI"
  elif .thread == 719 then "work-ledger"
  elif (.thread == 720 or .thread == 721) then "ducktyper"
  elif (.thread == 722 or .thread == 724 or .thread == 725) then "zeocore / dreamhuggers-expenses"
  elif .thread == 723 then "profrod-site"
  elif .thread == 728 then "pomar"
  elif .thread == 729 then "zeo-rt"
  elif (.thread == 730 or .thread == 731) then "profrod-comic (ducktyper)"
  elif .thread == 734 then "zeo-ledger"
  elif .thread == 735 then "zbs"
  elif (.thread >= 736 and .thread <= 739) then "zeo-ledger or zeo-rt PR"
  elif .thread == 740 then "zeoapp"
  elif (.thread == 5 or .thread == 741 or .thread == 742) then "ducktyper or profrod"
  else "UNKNOWN" end;
. as $i | (.body // "") as $b | ($b | firstline) as $f | ($b | lines | length) as $n | ($b | coderatio) as $cr |
( if (.kind == "review" or .kind == "review-comment") and $n <= 2 then ["discussion", "short review", "V1"]
  elif .author == "rodriveracom" then
    ( if ($b | fmv("genre")) == "ruling" then ["ruling", ($b | fmv("legacy_name")), "O1"]
      elif ($b | fmv("genre")) == "ruling-response" then ["ruling", "elders review: " + ($b | fmv("title"))[0:90], "O18"]
      elif .thread == 734 and .kind == "body" then ["charter", "ZEO-LEDGER-SOW-01 rev 1", "O2"]
      elif ($b | fmv("sow")) != "" then ["report", "stream " + ($b | fmv("sow")) + " (posted by the operator)", "O3"]
      elif ($b | fmv("doc")) != "" then ["ruling", "unnumbered elder record: " + ($b | fmv("doc")) + " rev " + ($b | fmv("rev")) + " (" + ($b | fmv("status")) + ")", "O4"]
      elif ($f | test("ruling R-\\d+|^R-\\d+ —|— R-\\d+:"; "i")) then ["ruling", ($f | capture("R-(?<n>\\d+)") | "R-" + .n), "O5"]
      elif ($f | test("runbook"; "i")) then ["directive", "elder runbook: remaining acts", "O6"]
      elif ($f | test("elder review|elder ruling|elders review|^Principal — elder"; "i")) then ["ruling", "unnumbered elder review" + (if ($f | rnums) != "" then "; names " + ($f | rnums) else "" end), "O7"]
      elif ($f | test("^FROM: Steward")) then ["ruling", "unnumbered elder review (Steward, DuckTyper)", "O8"]
      elif ($f | test("Steward Directive")) then ["directive", "Steward (elders) directive: " + $f[0:60], "O9"]
      elif ($f | test("Comic Layer")) then ["directive", "operator directive: " + $f[0:70], "O10"]
      elif ($f | test("^(❯|~/|rodbot@|ssh |import |Admitted zero-employee runtime root|\\[profrod_|gh pr merge|/bin/bash)")) or ($f | test("^\\s*(rodbot@Mac-mini|~/code)")) or $cr >= 0.6 then ["evidence", "operator-pasted terminal output or code", "O11"]
      elif ($f | test("^(Operator|operator here|Operator:|Principal:|Read-only|Inspect current|Complete a live|R-7:|Rev 8 route|Steward determination|R-30 is re-issued|Provider readback)"; "i")) then ["directive", "operator: " + $f[0:60], "O12"]
      elif ($f | test("^(You are \\*\\*|Codex prompt)")) then ["directive", "operator prompt: " + $f[0:60], "O17"]
      elif ($f | test("^Principal answer")) then ["report", "stream zeo-principal (relayed by the operator)", "O13"]
      elif .kind == "body" and (.thread == 693 or .thread == 703) then ["charter", "Principal commission, issue " + (.thread | tostring), "O14"]
      elif .kind == "body" then ["directive", "operator issue body: " + $f[0:60], "O15"]
      else ["ruling", "unnumbered elder review or verdict (relayed by the operator; low confidence)", "O16"] end )
  else
    ( if .kind == "body" and .is_pr then ["projection", "the PR's own commits (" + .repo + "#" + (.thread | tostring) + ")", "S0"]
      elif ($b | test("records/[a-z0-9-]+")) and ($b | test("SOW-\\d+")) then ["projection", "record(s) " + ([$b | scan("[A-Z][A-Z-]*-SOW-\\d+")] | unique | join(" ")) + " on " + ([$b | scan("records/[a-z0-9-]+")] | unique | join(" ")), "S1"]
      elif ($f | test("^<generated>")) then ["evidence", "automated checker output", "S7"]
      elif $cr >= 0.6 or $n >= 800 then ["evidence", "seat-posted code, logs or dossier (" + ($n | tostring) + " lines)", "S2"]
      elif ($f | test("^FROM: \\w+ \\([^)]+\\)")) then ["report", "stream " + ($f | capture("FROM: (?<s>\\w+) \\((?<p>[^)]+)\\)") | (.p | ascii_downcase) + "-" + (.s | ascii_downcase)), "S3"]
      elif ($f | test("^FROM: Codex implementation session")) then ["report", "stream ducktyper (Codex implementation session)", "S4"]
      elif $n <= 2 and ($b | length) < 400 then ["discussion", "short note", "S5"]
      else ["report", "stream " + ($i | seatstream), "S6"] end )
  end ) as $c |
[.repo, (.thread | tostring), .kind, (.id | tostring), .author, .at, $c[0], $c[1], $c[2]] | @tsv
