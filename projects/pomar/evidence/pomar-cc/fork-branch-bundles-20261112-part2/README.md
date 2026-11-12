# Bundle #2 + DELETE-REFS.tsv: remaining local-branch tips

sow: POMAR-CC-SOW-37. Operator junk-vs-gold directive, 12 Nov 2026.

This is bundle #2: the remaining local-branch tips in
`/Users/rodbot/zeo/code/org-pomar-cc` not already covered by bundle #1
(see `../fork-branch-bundles-20261112/`). My own safety check refuses
`git branch -D` on these directly, so per the Architect's correction
message, the refused deletes are listed in `DELETE-REFS.tsv` in this
folder instead of attempted here.

Built the same way as bundle #1, after the same lesson learned: a first,
unbounded `git bundle create` run would have pulled in each ref's entire
reachable history. This one was built directly with the correct boundary,
`git bundle create <path> <refs> ^origin/main`, bounding it to only commits
not already reachable from gold main.

## The bundle (7 refs)

`remaining-refs-20261112.bundle`, `git bundle verify` returned OK. sha256:
`76ba1add3ffe71966a1e8260a25fc03a9a779ba6a5e96f466bdf260255f88b7d`.

| Branch (org-pomar-cc, local) | Tip SHA |
|---|---|
| evidence/track3-uvlock-timeline-20261101 | 7193071e61694de1adcc6c2c269a8b5d9110aa87 |
| pomar-cc/evidence-receipt-stream-split-20261101 | a3e8195fe072d0fe6e014527634f5159036ed138 |
| pomar-cc/evidence-witness-sessiond-combined-20261101 | 273b359e18f30e6e523847ab25b73037b091e198 |
| pomar-cc/sow37-council-report-20261020 | afd36bd16c9bd4883d950808600d4406bdddf2be |
| records/pomar-cc-sow34 | 6d3013e002b35577abb8a2ff91d1df14e91e42e3 |
| reports/pomar-cc-checkpoint-20261101 | 8fe731429acff0781c5514b2409918bb26967e69 |
| reports/pomar-cc-checkpoint-20261101-v2 | a4d9020f56fb00db6442f5ccdf21c6141d22f0c1 |

`records/pomar-cc-sow34` is classified JUNK-DEAD, not GOLD: its own
commit (against its parent) created the original, first-ever filing of
SOW-37 (rev 1, 2026-10-17), body byte-identical to what later landed and
was then revised (rev 2, HELD) on current gold main. No unique content
survives it; it is bundled here as a safety net only, not because it is
suspected to hold anything worth recovering.

## Ancestors of gold main (no bundle needed, 6 more refs)

Each confirmed directly with `git merge-base --is-ancestor <tip> origin/main`:

| Branch (org-pomar-cc, local) | Tip SHA |
|---|---|
| checkpoint-20261105 | 4d30790b44a7cb6fce0fe105b359293cda6394fb |
| main | 5cfe5542e10c5456207e1166eddbf9da1af470f7 |
| pomar-cc/records-32-37 | 61e7a474219fd68772f7057156483345bb61ae4e |
| pomar-cc/sow37-delivery-checkpoint-20261021 | 17a72842f5972516bbdd4cb80131ea1a171de767 |
| records/pomar-cc-sow24 | b97e25da9d49c940bb154b5f4fc99722378a02e3 |
| records/pomar-cc-sow30 | 6f8c03f53dd7b5b71ad7c0ffdd4bac8a89aba180 |

## DELETE-REFS.tsv

Covers all 41 refs this cycle found JUNK-MERGED but could not self-delete
(29 local in `org-pomar-cc`, 12 fork in `matorclawson/org-zeroemployeeorg`
-- `pomar-cc/sow36-37-status-fix-20261112` is excluded throughout: it is
live, PR #2299 open). Every row's `bundle_path`/`bundle_sha256` points to
whichever of the two bundles (or `ancestor-of-gold-main` / `n/a` for a
literal-ancestor tip needing no bundle) actually covers that exact tip.
Format matches the Architect's own correction message: header
`repo_path\tkind\tref\texpected_tip\tbundle_path\tbundle_sha256`, `kind`
is `local` or `fork`, `ref` is the full `refs/heads/...` name, `expected_tip`
is the full 40-hex SHA.
