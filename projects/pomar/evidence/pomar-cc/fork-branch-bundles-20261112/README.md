# Fork-branch bundle, pre-deletion safety net

sow: POMAR-CC-SOW-37. Operator junk-vs-gold directive, 12 Nov 2026, point 3:
"Fork remote branches (refs, not folders): you may delete them yourself
after you preserve their tips in one verified git bundle (git bundle
verify OK, sha256 recorded) under zeo-evidence."

`/Volumes/ZeoWorkCS` (where `zeo-evidence` lives) is not attached to this
host (ENG-UK-0006) in this session -- confirmed via `ls /Volumes/`, no
external volume present. Substituting the established GitHub
evidence-folder convention used throughout this seat's prior cleanup
cycles, rather than silently skipping the preservation step.

## Revision note

A first version of this bundle (`git bundle create <path> <all 13 refs>`,
no boundary) came out at 621 MB and GitHub's push rejected it outright
(100 MB file-size limit, confirmed by the remote's own `GH001` error on
push). That bundle also bundled the *entire* reachable history from each
ref's root, not just each branch's own unique commits -- far more than
the bundle needed to carry. Rebuilt with an explicit boundary excluding
everything already reachable from gold main (`git bundle create <path>
<refs> ^origin/main`), which correctly limits the bundle to only the
commits that are NOT already on gold main. Result: 144653 bytes.

One side effect of the correct boundary: 3 of the original 13 refs
dropped out of the bundle entirely, because `git bundle create` found
zero commits unique to them once bounded by `^origin/main` -- their tips
are literal ancestors of gold main (confirmed directly below), so they
need no bundle at all; gold main's own history already contains them,
byte-for-byte, reachable by anyone who clones it.

## Classification correction (12 Nov, after zeocouncil's read)

zeocouncil's whole-documentary read
(`msg-zeocouncil-zc-pomarcc-2303-2305-changes-20261112`) found that 5 of
these 10 refs are **not** merged by content either: their unique commits
add real files that exist nowhere on gold main, by path or by blob,
which the original PR #2301 gold-sweep did not carry. A verified bundle
preserving a ref's tip is not the same claim as its content being on
main -- "a bundle is NOT enough," per the Architect's ruling
(`msg-architect-architect-pomarcc-five-prs-rulings-20261112`).

Those 5 refs' missing content (16 files total, cross-checked file-by-file
against fresh `origin/main` before landing) was committed to PR #2301
(commit `72a2cbabde03316a67d18a1ece0661ee0aa24944`, APPROVE'd by
zeoreviewer's round-2 read) -- but, per the same round-2 read
(`msg-zeoreviewer-zrv-pomarcc-round2-exact-deltas-20261112`), **PR #2301
is still OPEN, not merged**; the actual gold `main` tip at review time
(`1429a8be...`) has 0 of these 16 paths. Marked below as "recovery
pending merge via PR #2301" -- correcting this README's own earlier,
premature "landed" language, which conflated "committed to an open PR"
with "on gold main."

## The bundle (10 refs)

`junk-merged-fork-branches-20261112.bundle`, `git bundle verify` returned
OK. sha256:
`83dcd8eea7ad3ac6eae5c1d30a33256746296871ef4ad8b60e8a3bcce951afb5`. Kept
unchanged as archival evidence of these tips, independent of the
classification correction above.

| Branch (matorclawson/org-zeroemployeeorg) | Tip SHA | Classification |
|---|---|---|
| evidence/pomar-cc-pr159-gate-logs-20261029 | f07deb2fe61b99845f1fe4c1fd3d52d0528ff209 | recovery pending merge via PR #2301 (`72a2cbab`) |
| records/pomar-cc | d0b4b2849e7ff8e895839857c79d1dd38a96b127 | recovery pending merge via PR #2301 (`72a2cbab`) |
| reports/pomar-cc-checkpoint-20261025 | 683f6027bc0ff6674cd468f796cc138d33874203 | byte-identical on gold main |
| reports/pomar-cc-checkpoint-20261027 | 4f42bb8ced64d20e6e1d24b7f0f2f46b407493ef | byte-identical on gold main |
| reports/pomar-cc-checkpoint-20261029 | 6fb4c0b9b94afafe8ef65e58c181afdf2c48089f | byte-identical on gold main |
| reports/pomar-cc-checkpoint-20261031 | c35d39254e78a87a248b86e9c392da5dde02445d | byte-identical on gold main |
| reports/pomar-cc-checkpoint-20261101-v3 | f741a1eac84a346358b07de901a050687dd4ffb8 | recovery pending merge via PR #2301 (`72a2cbab`) |
| reports/pomar-cc-delivery-checkpoint-20261021 | 2d5c3020658e0eeff713a53ac7ed3f5a57bbb84f | recovery pending merge via PR #2301 (`72a2cbab`) |
| reports/pomar-cc-delivery-checkpoint-20261023 | dc10f940a815839bbb27caddccd3d7cbf75e7bba | recovery pending merge via PR #2301 (`72a2cbab`) |
| reports/pomar-cc-eng-uk-offline-handover-20261022 | cca75e8ad46cbca3a7cda37492ef1401a9d922cf | byte-identical on gold main |

## Ancestors of gold main (no bundle needed, 3 refs)

Each confirmed directly with `git merge-base --is-ancestor <tip> origin/main`:

| Branch (matorclawson/org-zeroemployeeorg) | Tip SHA |
|---|---|
| pomar-cc/checkpoint-series-rescue-20261111 | 659b67bb5be3836f6303f386b91740ed56116aee |
| pomar-cc/cleanup-20261107 | 718ca145779ddbe79545cd141a0644e4b76d86cb |
| pomar-cc/sow33-rescue-20261111 | 7cdaff6825681c5e237a38ba5a57cfa24099a967 |

`pomar-cc/sow36-37-status-fix-20261112` was deliberately left out of this
bundle -- it has an open PR (#2299) and remains live, not a deletion
candidate.

Of the 13 branches listed above, 8 (the 5 byte-identical refs plus the 3
ancestor-verified ones) are proposed for deletion from the fork once
this evidence is confirmed published. The other 5 (`recovery pending
merge via PR #2301` above) are NOT yet proposed for deletion -- their
content exists only in PR #2301's open, unmerged commit, not on gold
main. Deletion hold retained on those 5 until #2301 actually merges and
the files are confirmed present on gold `main` itself, not just
committed to a PR branch.
