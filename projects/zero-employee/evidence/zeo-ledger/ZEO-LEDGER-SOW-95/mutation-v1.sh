#!/bin/bash
# mutation-v1.sh - disables each zmsgd boundary guard in a fresh scratch copy and checks that its test fails.
set -u
SRC=/Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
BASE=/Volumes/ZeoWork/tmp/claude-zeo-ledger/claude-501/-Volumes-AIPEMedia1-code-zeroemployeeorg-org-ledger/d787af4e-c06a-4bc6-ac62-8ce79b161a47/scratchpad/mut
mkdir -p "$BASE"
killed=0; survived=0
mut() {
  local d; d=$(mktemp -d "$BASE/m.XXXXXX")
  cp -R "$SRC/go.mod" "$SRC/bin" "$SRC/cmd" "$d/"
  local before; before=$(shasum -a 256 "$d/cmd/zmsgd/main.go")
  perl -0pi -e "$1" "$d/cmd/zmsgd/main.go"
  if [ "$(shasum -a 256 "$d/cmd/zmsgd/main.go")" = "$before" ]; then echo "NOT APPLIED: $3"; survived=$((survived+1)); return; fi
  if ( cd "$d" && go test -count=1 -run "^$2\$" ./cmd/zmsgd >/dev/null 2>&1 ); then echo "SURVIVED (bad): $3"; survived=$((survived+1)); else echo "killed (good): $3"; killed=$((killed+1)); fi
}
mut 's/r\.Header\.Get\("Origin"\) != "" \|\| //' TestOriginHeaderIsRefused 'origin check removed'
mut 's/mt != "application\/json"/false/' TestTextPlainPostIsRefused 'content-type check removed'
mut 's/if !validHosts\(\)\[r\.Host\]/if false/' TestForeignHostHeaderIsRefused 'host check removed'
mut 's/verb = "show"/verb = "read"/' TestGetMessageDoesNotAcknowledge 'GET acknowledges again'
mut 's/http\.MaxBytesReader\(w, r\.Body, maxBody\)/io.LimitReader(r.Body, maxBody)/' TestOversizedValidPrefixIsRefused 'truncating reader'
mut 's/if err := noDuplicateNames\(b\); err != nil \{\n\t\treturn err\n\t\}//' TestDuplicateNamesAreRefused 'duplicate check removed'
mut 's/!reqIDRE\.MatchString\(a\.RequestID\)/a.RequestID != "" \&\& !reqIDRE.MatchString(a.RequestID)/' TestSendWithoutRequestIDIsRefused 'request_id optional'
mut 's/if n\.Name != p\.name \{/if false {/' TestRenamedNodeIsRefused 'name binding removed'
mut 's/if prev, ok := seen\[s\]; ok \{/if prev, ok := seen[s]; ok \&\& false {/' TestASeatOnTwoNodesRefusesEveryone 'one-node rule removed'
mut 's/"ZMAIL_ROOT=" \+ \*root, //' TestHostileServiceEnvironmentDoesNotReachTheCLI 'fixed CLI root removed'
mut 's/if _, ok := r\.URL\.Query\(\)\["instance"\]; ok \{/if false {/' TestIdentityFromQueryIsRefused 'query identity check removed'
mut 's/len\(vals\) != 1 \|\| //' TestDuplicateIdentityHeaderIsRefused 'single-header check removed'
echo "killed $killed, survived $survived"
