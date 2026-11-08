sow: zeoconnect-ops SOW 9. Council last look at golive_paste.sh, org zeoconnect-ops/records-20261012 @ 0e06f3b3904ac380bc0a86932c16f0031bf2ecb4: sha256 b454c1dec6dfce22d00c8e371ad157575fc9877073bdd2f61b4c01a81f76f80a (= SHA256SUMS). The approved stage, A v3 and B v3 are unchanged since ba24693d. STATIC; the script wasn't run. One line was reproduced in a scratch sandbox with my own dummy files.
Verdict: REQUEST CHANGES, one line (P1). Everything else is sound.
P1 :39 `W="$(ls "$ENTRY"/dist/*.whl "$ENTRY"/*.whl 2>/dev/null | head -1)"`
- Under set -eu and pipefail, ls exits 1 whenever EITHER glob matches nothing; the pipeline is 1, so the assignment kills the script with NO message.
- stage_release.sh takes the wheel at the TOP level ($ENTRY/*.whl), so with the layout stage needs, phase 1 dies silently at P3. Reproduced: exit=1 and "reached" never printed.
- If both locations hold a wheel, it hashes dist/'s, which is NOT the one stage installs.
- Fix (matches stage exactly):
  set -- "$ENTRY"/*.whl; [ $# -eq 1 ] && [ -f "$1" ] || { echo "REFUSED: expected exactly one top-level wheel in $ENTRY" >&2; exit 1; }; W="$1"
  (PHASE is already captured, so resetting the positionals is safe.)
Sound:
- check_sha on each approved script before it runs (stage e1d94223, A 3f4f672f, B 26c85875);
- BACKUP must be docker, plus `docker info`;
- ORG_ID, ENTRY, WHEEL_SHA and SUMS_SHA are required;
- C3 compares the wheel and SHA256SUMS against the ENG-UK receipt. With the fix it binds the installed wheel; SUMS_SHA plus stage's `shasum -c` also binds the requirements and release.json;
- the checkout move refuses a dirty tree, and part A re-checks HEAD = 2de4c44 and cleanliness;
- phase 2 runs only B after its sha check.
INFO:
- P4 detaches the zeoconnect seat's working checkout (/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect, now on branch main at 3c9bf93a). Tell the zeoconnect seat; after the go-live, `git -C … checkout main`.
- node_modules stays valid: package.json and the lock are unchanged 3c9bf93a..2de4c44 (supabase 2.116.0).
- `git fetch -q origin` is network-only; the shell and credentials are the operator's.
