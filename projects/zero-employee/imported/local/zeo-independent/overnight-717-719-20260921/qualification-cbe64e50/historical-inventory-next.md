Historical scope inventory — next implementation basis,2026-09-22.

Inspected authoritative source:
- organization/work.go AdmitPacket validates effect then writeWork writes each
  immutable packet separately. No shared inventory snapshot lock/generation.
  LoadPacket/listWork use weaker generic reads; readAnalysisWork uses bounded
  private regular owner/single-link files and canonical readback.
- RulingRequestScopes inventories only historical ask admissions, not all work.
  Packet.Validate(project) depends on current declared seats, so removed roles
  cannot be silently dropped when interpreting retained historical obligations.
- Cross-lane read policy permits same organization/record repository; audit
  currently names one target. Global views need actual target disclosure audit.

Preferred next foundation to investigate/implement:
A disposable scope index derived from immutable reachable Git history, not a
new independent authority and not just the current tree. Record repository
remains authoritative and offline clones can rebuild it. Require complete
(non-shallow) history and disabled replacement/graft influence. Keep one fixed
head under the existing checkout lock. Never claim complete inventory if source
history is incomplete or unavailable.

A bounded streaming raw Git history reader can discover added immutable records:
git log --root --full-history --diff-merges=separate --no-renames
  --diff-filter=A --raw --no-abbrev -z --format=%H <head> -- projects
Read-only inspection on the existing checkout confirmed NUL grammar:
40hex commit NUL; newline + :oldmode newmode oldoid newoid A NUL; path NUL.
No candidate was compiled or run. Parser must be strict/bounded, handle roots,
merges/duplicates and reject unsafe recognized records; don't parse arbitrary
prose as an envelope. Historical canonical charter scope + genesis digest become
derived inventory entries. For each scope, validate complete current-head lane
and require the same first charter. Missing whole lanes and changed genesis
then refuse rather than vanish. Validate unreturned scopes before returning a
bounded page; cursor binds the exact immutable head, project and ordering key.
Use disk-backed dedup/index rather than retaining all records/scopes in memory.
Future service routing must audit every actual disclosed scope and preserve
cross-organization refusal; inventory locators do not authorize work.

Acceptance fixtures: multiple scopes/project filters; root/merge history;
whole-lane deletion; delete/recreate same Scope with different genesis;
rename/corrupt machine records; unsafe/incomplete history; stable snapshot page
under concurrent append; old cursors; unreturned corruption; private index
cleanup/cancellation; fresh full offline clone without GitHub.
This is a foundation for global blocked/project views, not completion of their
current-authority next-actor logic or the complete A8 lifecycle projection.

Scope audit reminder: source already contains reviewartifact/findings.go and
synthesis.go, organization review disposition targets/journal and service
architect_visibility.go disposition facts. Do not infer their absence from an
old summary saying broader A4/A5 work remains. Inspect actual integration and
acceptance coverage before adding or duplicating functionality. The main
ci-review-reliability-20260921.md is chronological (1700+lines); early statements
saying untested/not yet wired can be superseded by later sections and qualified
commits. Full issue completion still requires production/native/operator proof.
