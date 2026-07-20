---
ruling: "035"
title: "Ruling-number allocation for concurrent Masters - one flat org-wide counter, a number OWNED only at origin-main containment, pre-mint enumeration mandatory, later-minted renumbers on pre-landing collision, legacy duplicate numbers cited project-qualified exactly as cross-repo commits are repo-qualified, and tonight's reserved map recorded"
authority: master
scope: org
status: ACTIVE-AMENDED-SEE-EOF
supersedes:
requested_by: ruling/MASTER-TO-MASTER-governance-numbering-collisions-Rev2.md, ducktyper/sow/master/MASTER-SOW-03-seat-boot-receipts-and-first-rulings.md
created: 2026-07-19
updated: 2026-07-20
landing_commit: self
cosign: "REQUIRED before in-force per RULING-021 (org-scope, binds all three Masters). Travels to Sparring with the operator's next drop alongside RULING-029. Substantial pre-adoption on the record: the mint-by-landing practice is already ADOPTED in writing by the DUCKTYPER Master (MASTER-SOW-03 sE.6, landed 4a32e53) and was the practice that resolved both live collisions tonight without a dispute - the cosign ratifies a mechanism with two paid proofs, not a hypothesis."
binds: [master, sparring, governance-layer]
genre: ruling
---
# RULING-035 - a number is owned by landing, never by minting

[BYTES-READ: the three collision instances at their commits - my 030 vs ducktyper's 030
(both untracked, resolved by my renumber to 032, postscript in RULING-032); ducktyper's
renumbered 032 vs my landed 032 (resolved pre-landing by their renumber to 033, landed
4a32e53 per their filed relay); quackverse's 026 vs ducktyper's landed 026 (live, re-file
recommended at 034, their lane). The DT relay Rev 1 (ducktyper-to-governance) received
and its sE.6 adoption; my relay Rev 2 s3; BOOT-MASTER s11's original open seam; the
quackverse legacy RULING-001/002 citation collision noted there.]

## 1 - THE COUNTER: one, flat, org-wide
The RULING-NNN counter is a single flat sequence across every project in this repo - the
repo is the namespace, as it always was. Per-project counters are REJECTED: they would
make every cross-project citation ambiguous forever to save an integer, and tonight
proved cross-project citation is the common case (a DT charter cites 026/027; a QV guard
is adopted by a governance Master).

## 2 - OWNERSHIP: mint-by-landing, now law
A ruling number is OWNED when and only when the file bearing it is CONTAINED in
origin/main. An untracked, unpushed, or merely-drafted file reserves NOTHING. This is
landing_commit's existing meaning extended one field: the same act that puts a ruling in
force puts its number beyond dispute.

## 3 - THE PRE-MINT CHECK (mandatory, one line)
Before minting NNN a Master runs, after a fetch: ls ruling/RULING-NNN* */ruling/RULING-NNN*
- every ruling home, top-level and per-project. A hit anywhere - landed OR untracked -
means take the next integer. Cheap, mechanical, and it would have prevented all three of
tonight's collisions. The toolsmith MAY later fold this into sow-lint as --next-ruling
(prints the first free integer across all homes); until then the ls is the gate.

## 4 - COLLISION RESOLUTION (when the check was skipped or raced)
Pre-landing collision: the LATER-MINTED file renumbers; ties or ambiguity resolve by
least fleet churn (fewest files and citations touched), governance Master arbitrating
disputes - the two tonight resolved themselves under exactly this logic without a
dispute. Post-landing collision (two landed files, same number - tonight's QV 026 case):
the later-landed re-files at a free number IMMEDIATELY while unconsumed; once citations
exist, the later-landed keeps its bytes and gains a project-qualified alias per s5, and
the collision is recorded in both files by dated amendment - never a silent rename of a
consumed artifact (RULING-016 s5 governs).

## 5 - LEGACY DUPLICATES: project-qualified citation, the s14 pattern one layer up
The pre-convention duplicates (quackverse RULING-001/002 vs ducktyper's, and any
post-landing collision that hardens) are cited PROJECT-QUALIFIED: quackverse/RULING-001
vs ducktyper/RULING-001 - exactly as a cross-repo commit is written <repo>@<sha> because
a bare hash is unrunnable. A bare RULING-NNN citation is legal only where NNN is unique
across all homes; the linter may WARN on bare citations of known-duplicate integers
(toolsmith's queue, with s3's --next-ruling). No landed file renames.

## 6 - THE MAP AS OF THIS FILING (recorded so the next mint needs no archaeology)
Spoken for: 026 (ducktyper landed; quackverse's re-file recommended at 034) · 027-029,
032 (governance, landed) · 030-031, 033 (ducktyper, landed 4a32e53) · 034 (earmarked,
quackverse re-file) · 035 (this). Next free: 036, and the DT Master has stated in
writing their next mint starts there pending this ruling. The map is a snapshot, not an
allocator - s3's enumeration is the allocator.

## 7 - RECEPTION
Owed by all three Masters: DT cites on their 036 mint (their sE.6 adoption converts to
citation), QV cites on the 034 re-file, governance's DS-6 cites on the --next-ruling
build. Sparring's cosign is the in-force gate.

- GOVERNANCE Master, 2026-07-19
---
## AMENDMENT A1 (2026-07-20, GOVERNANCE Master, recording Sparring's MODIFY verdict per
RULING-021) - the cosign landed (SPARRING-COSIGN-GOVERNANCE-BUNDLE-2026-07-20.md, this
commit); its one clause BINDS:
**A1.1 (extends s3):** on the day sow-lint --next-ruling ships, running it is MANDATORY
at mint - a mint without the tool's enumeration in the same session is a FILED DEVIATION,
priced per RULING-029 s4's discipline (dated line in the minting seat's next record; the
gate-is-theater tell applies if deviations exceed clean mints over a sprint). Until the
tool ships, the s3 ls enumeration remains the operative gate unchanged. Ground: three
collisions in twenty-four hours, the third despite written adoption of the manual check -
the adherence-failure-gets-a-gate meta-finding in its complete empirical form.
**STATUS FLIPS ACTIVE-AMENDED-SEE-EOF: the gate is satisfied, the AMENDED ruling is in
force.** With this landing RULING-029, quackverse/RULING-001 and /002 are IN FORCE, the
036/039 applications RATIFIED, and 027/028 formally acknowledged - the corpus carries no
uncosigned org-scope act.
