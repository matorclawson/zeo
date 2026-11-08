#!/bin/bash
# mutation checks for progress-lint-v4. A mutant is KILLED only when it builds and a test assertion fails
# ("--- FAIL" in the go test output); a mutant that does not compile or does not apply is INVALID and counts
# against the run. usage: mutate.sh
export GOFLAGS=-mod=mod GOTOOLCHAIN=local GOPROXY=off GOCACHE=/Volumes/ZeoWork/zeo-ledger/tmp/gocache TMPDIR=/Volumes/ZeoWork/zeo-ledger/tmp/
SRC=/Volumes/ZeoWork/tmp/zeo-ledger/progress-lint-v4
n=0; killed=0; bad=0
W0=$(mktemp -d "$TMPDIR/mut.XXXXXX"); cp $SRC/*.go $SRC/go.mod $W0/
if ! (cd $W0 && go test -count=1 ./... >/dev/null 2>&1); then echo "BASELINE FAILS: no mutant result is valid"; find "$W0" -depth -delete; exit 1; fi
find "$W0" -depth -delete; echo "baseline: pass"
m() { # name file perl-expression (s{}{}-style, single line)
  n=$((n+1)); W=$(mktemp -d "$TMPDIR/mut.XXXXXX"); cp $SRC/*.go $SRC/go.mod $W/
  before=$(shasum -a 256 $W/$2 | cut -c1-16)
  perl -0pi -e "$3" $W/$2 2>/dev/null
  after=$(shasum -a 256 $W/$2 | cut -c1-16)
  if [ "$before" = "$after" ]; then echo "M$n $1: INVALID (did not apply)"; bad=$((bad+1))
  elif ! (cd $W && go build ./... >/dev/null 2>&1); then echo "M$n $1: INVALID (does not compile)"; bad=$((bad+1))
  else
    out=$(cd $W && nice -n 10 go test -count=1 ./... 2>&1)
    if echo "$out" | grep -q "panic:"; then echo "M$n $1: INVALID (panic, not an assertion)"; bad=$((bad+1))
    elif echo "$out" | grep -qE "git [a-z-]+ .*(exit status|fatal)"; then echo "M$n $1: INVALID (test setup failure)"; bad=$((bad+1))
    elif echo "$out" | grep -q "^--- FAIL"; then echo "M$n $1: killed"; killed=$((killed+1)); else echo "M$n $1: SURVIVED"; bad=$((bad+1)); fi
  fi
  find "$W" -depth -delete 2>/dev/null
}
# main.go
m "diff-filter drops M"            main.go 's{ACMRT}{ACRT}'
m "exceptions refusal exits 0"     main.go 's{(REFUSE:", err\)\n\t\t\treturn )1}{${1}0}'
m "pin mismatch exits 0"           main.go 's{(pinned sha256"\)\n\t\t\treturn )1}{${1}0}'
m "run error exits 0"              main.go 's{(ERROR:", err\)\n\t\treturn )2}{${1}0}'
m "unknown flag exits 2"           main.go 's{(fs.Parse\(args\); err != nil \{\n\t\treturn )64}{${1}2}'
m "blob hex class widened"         main.go 's{0-9a-f\]\{40\}}{0-9a-z]{40}}'
m "cap off by one"                 main.go 's{len\(m\) > MaxExceptionRows}{len(m) > MaxExceptionRows+1}'
m "expiry ignored"                 main.go 's{if f\[5\] < td \{}{if false \{}'
m "expires before created ignored" main.go 's{if f\[5\] < f\[4\] \{}{if false \{}'
m "created date not validated"     main.go 's{!validDate\(f\[4\]\) \|\| }{}'
m "expires date not validated"     main.go 's{ \|\| !validDate\(f\[5\]\)}{}'
m "CR guard dropped"               main.go 's{bytes.ContainsRune\(b, .\\r.\)}{false}'
m "mode column ignored"            main.go 's{if f\[2\] != "100644" \{}{if false \{}'
m "exception skips rule 3"         main.go 's{waive, limit = true, e.maxBytes}{waive, limit = true, 1<<30}'
m "exception mode not bound"       main.go 's{e.blob == c.blob && e.mode == c.mode}{e.blob == c.blob}'
m "twin ignores case"              main.go 's{k := strings.ToLower\(s\)}{k := s}'
m "twin check dropped"             main.go 's{len\(twin\[strings.ToLower\(c.path\)\]\) > 1}{false}'
m "no replace-objects guard"       main.go 's{"GIT_NO_REPLACE_OBJECTS=1", }{}'
m "head revision unchecked"        main.go 's{!fortyHex.MatchString\(base\) \|\| !fortyHex.MatchString\(head\)}{!fortyHex.MatchString(base)}'
m "path secret skipped non-regular" main.go 's{findings = append\(findings, CheckSecrets\(c.path, nil\)...\)}{_ = 0}'
# lint.go
m "dd guard dropped"               lint.go 's{seg == ".." \|\| }{}'
m "dot guard dropped"              lint.go 's{ \|\| seg == "."}{}'
m "empty guard dropped"            lint.go 's{ \|\| seg == ""}{}'
m "leading slash guard dropped"    lint.go 's{strings.HasPrefix\(p, "/"\) \|\| }{}'
m "backslash guard dropped"        lint.go 's{ \|\| strings.Contains\(p, "\\\\"\)}{}'
m "NUL guard dropped"              lint.go 's{ \|\| strings.ContainsRune\(p, 0\)}{}'
m "date not validated"             lint.go 's{else if !validDate\(m\[1\]\) \{}{else if false \{}'
m "Cc class dropped"               lint.go 's{unicode.Is\(unicode.Cc, r\) \|\| }{}'
m "variation selectors dropped"     lint.go 's{unicode.Is\(unicode.Variation_Selector, r\) \|\| }{}'
m "other default ignorable dropped" lint.go 's{ \|\| unicode.Is\(unicode.Other_Default_Ignorable_Code_Point, r\)}{}'
m "Cf class dropped"               lint.go 's{ \|\| unicode.Is\(unicode.Cf, r\) \|\| unicode.Is\(unicode.Zl}{ || unicode.Is(unicode.Zl}'
m "Zl Zp dropped"                  lint.go 's{ \|\| unicode.Is\(unicode.Zl, r\) \|\| unicode.Is\(unicode.Zp, r\)}{}'
m "secret path scan dropped"       lint.go 's{if n := SecretCount\(\[\]byte\(p\)\); n > 0 \{}{if n := SecretCount([]byte(p)); n > 0 && false \{}'
m "path withheld dropped"          lint.go 's{if SecretCount\(\[\]byte\(p\)\) > 0 \{\n\t\tsum}{if false \{\n\t\tsum}'
m "github_pat dropped"             lint.go 's{\tregexp.MustCompile\(`github_pat_\[A-Za-z0-9_\]\{20,\}`\),\n}{}'
m "xox dropped"                    lint.go 's{\tregexp.MustCompile\(`xox\[baprs\]-\[A-Za-z0-9-\]\{10,\}`\),\n}{}'
m "bare sk dropped"                lint.go 's{\tregexp.MustCompile\(`\\bsk-\[A-Za-z0-9\]\{20,\}`\),\n}{}'
m "ASCII segments relaxed"         lint.go 's{projects/\[A-Za-z0-9\]\[A-Za-z0-9._-\]\*/sow/\[A-Za-z0-9\]\[A-Za-z0-9._-\]\*/progress/\(}{projects/[^/]+/sow/[^/]+/progress/(}'
m "progress dir case sensitive"    lint.go 's{\(\?i\)\^projects/\[\^/\]\+/sow}{^projects/[^/]+/sow}'
echo "mutants=$n killed=$killed invalid_or_survived=$bad"
