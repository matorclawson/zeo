---
ruling: "281"
title: "PRIORITY-NWA-SOW-3 measured _nwa_citation_graph's <stream>#<n> parsing covers only 27 of 453 (6%) real requested_by: citations corpus-wide, making Impact/Risiko near-silent. RULED: Impact's source changes from a requested_by: citation-graph walk to a direct read of binds: on rulings this stream's own requests produced -- 225 rulings carry binds:, 181 name real per-stream targets (not just role words), and the field is already a clean structured list rather than free text needing a second citation grammar. Risiko is redefined to match: count of those bound streams currently sitting RULING-REQUESTED (the same delay-compounds-onto-dependents intent RULING-279 s2 originally stated, now measured against the field that actually carries the signal)"
authority: master
scope: project:zero-employee
status: ACTIVE
supersedes:
requested_by: "priority-nwa#3"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [priority-nwa]
genre: ruling
conformance: "a future revision of _nwa_citation_graph (or its successor function) reads binds: as Impact's primary source, with a test proving Impact/Risiko are non-flat against a real or realistic multi-stream fixture; the old <stream>#<n>-only path is either removed or demoted to a documented secondary signal, not silently left as the sole source"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter, no shared gate. Worth a second look: whether binds: entries that are role-words (all-streams, master, sparring) rather than real stream ids should count toward Impact at all -- this ruling says no (s2), but it's a judgment call, not a measured fact."
---

# RULING-281 — Impact reads `binds:`, not a `<stream>#<n>` citation-graph walk

## 0 — verified before ruling

Independently re-measured the finding `PRIORITY-NWA-SOW-3` reported, not merely
trusted:

    cd /Users/rodbot/code/zeroemployeeorg/org
    grep -rlh "^requested_by:" --include="*.md" . | wc -l          -> 453
    grep -rh "^requested_by:" --include="*.md" . | grep -cE '^requested_by:\s*"?[A-Za-z0-9][A-Za-z0-9_-]*#[0-9]+"?\s*$'  -> 27

Confirmed the citation-graph's actual regex coverage independently. Then measured
the proposed replacement signal before ruling on it, not assumed it would be
better just because it sounded plausible:

    grep -rh "^binds:" --include="*.md" ruling/ projects/*/ruling/ | wc -l   -> 225
    grep -rh "^binds:" --include="*.md" ruling/ projects/*/ruling/ \
      | grep -vE '^\s*binds:\s*\[(all-streams|master|sparring)(,\s*(all-streams|master|sparring|ds-6))*\]\s*$' \
      | wc -l                                                                -> 181

Read two real examples end-to-end to confirm the semantic relationship, not just
the counts: `RULING-278` (`requested_by:` free-text, `binds: [zero-employee,
master, all-streams]`) and `projects/quackverse/ruling/RULING-277` (`requested_by:`
names `quackverse-lint-mypy-backlog`'s own SOWs by path, `binds:
[quackverse-lint-mypy-backlog]` — the same stream, named twice, once in noisy free
text and once in a clean list).

## 1 — RULED: Impact reads `binds:` on rulings this stream's requests produced

`binds:` is a **structured list field**, already required on every ruling
(`authoring/ruling-authoring-SKILL.md`'s own frontmatter spec: `binds: [all-streams,
master]  # who must obey`), populated on 225 of the corpus's rulings — an order of
magnitude more coverage than the 27-file `<stream>#<n>` citation form
`_nwa_citation_graph` currently reads. It requires no new parsing grammar (unlike
extending `requested_by:` matching to also handle `"ruling: NNN"` plus a transitive
walk into that ruling's own effects, which would be a second citation grammar built
specifically for this purpose) — `binds:` is already a YAML list, split and read
directly.

**The new Impact computation, corpus-wide, per stream S:**
1. Find every ruling whose `requested_by:` names stream S (reuse the existing
   free-text matching this codebase already has for `answered_by`/
   `check_ruling_receipts` — S asking a ruling is exactly what those functions
   already detect, this ruling does not invent new matching there).
2. Union every OTHER stream named in that ruling's own `binds:` list (excluding
   role words — see §2).
3. Impact(S) = count of that union's distinct real stream ids.

**Why this is a better Impact signal, not merely a more measurable one:**
`RULING-279` §2's own stated intent for Impact was "what unblocks if this stream is
funded" — a ruling produced FROM this stream's own request, that BINDS other real
streams, is a direct, first-party statement (by the ruling's own author, Master) of
exactly that: "this decision, which stream S's own ask produced, affects these other
streams." A `<stream>#<n>` citation in some other file's `requested_by:` is a
second-hand, noisy proxy for the same fact, and it turns out most streams don't
even use that exact citation form when asking (they write `"ruling: NNN"`,
free-text operator directives, or bare paths) — so the proxy was measuring citation
FORM, not the underlying relationship RULING-279 actually wanted.

## 2 — RULED: role-word `binds:` entries do not count toward Impact

`binds: [all-streams, master, sparring, ds-6]`-style entries are common (44 of the
225 measured `binds:` rows are role-words only). **These do not count as Impact** —
`all-streams` binding a ruling says nothing about which SPECIFIC stream is affected
(it is definitionally universal, so counting it would make every stream that
produced an org-scope ruling score the same enormous Impact, which is not a
meaningful ranking signal), and `master`/`sparring`/`ds-6` are role names, not
project streams the Nutzwertanalyse ranks. Filter to entries that resolve to a real
stream directory (the same `find_sow_roots`/stream-existence check `_nwa_citation_graph`
already performs for its old citation targets) before counting.

## 3 — RULED: Risiko follows the same source, redefined to match

`RULING-279` §2's Risiko was "count of citing streams that are THEMSELVES currently
RULING-REQUESTED... streams actually blocked waiting on this one." Under the new
Impact source, Risiko(S) = count of the `binds:`-derived dependent streams (§1's
union) that currently carry an open `RULING-REQUESTED` question of their own
(reusing `awaiting_ruling()`'s own open-question detection, unchanged) — same
intent, same downstream reuse, sourced from the corrected Impact set rather than
the old citation-graph's near-empty one.

## 4 — WHAT THIS RULING DOES NOT DO

- Does not delete `_nwa_citation_graph`'s `<stream>#<n>` parsing outright. The
  cosigning seat's own question (frontmatter) is whether it should survive as a
  documented SECONDARY signal (a genuine, if rare, direct citation is still real
  information) or be removed as dead weight now that `binds:` covers the primary
  case — left to the implementing stream, not decided here, provided the choice is
  stated and not silently defaulted.
- Does not touch the Dringlichkeit or Restaufwand criteria, or the weight formula's
  own coefficients (`RULING-279` §5's own open question, unchanged, unrelated to
  this fix).
- Does not re-run or re-validate the `open-questions-schema` chain's own use of
  `resolved_by:`/`requested_by:` parsing — that is a different field pair, a
  different mechanism (RULING-268), and this ruling does not touch it.
- Does not resolve whether a stream with genuinely ZERO rulings answering its own
  requests (a stream that has never escalated) should score Impact 0 (correct
  under this ruling's own logic) versus needing a different floor — 0 is the
  correct, intended value for "this stream has not yet produced anything other
  streams depend on," not a defect to patch around.

## 5 — reception

Chartered as `priority-nwa`'s next revision (`n:4`), citing this ruling. Rebuild
`_nwa_citation_graph` (or a renamed successor — the implementing stream's call,
matching `open-questions-schema`'s own precedent of an implementer choosing a name
within a ruling's stated intent) to scan rulings' `binds:` fields as described in
§1-3, with a test fixture proving Impact/Risiko are non-flat against a small
multi-stream corpus where the relationships are known in advance — the same
discipline `open-questions-schema`'s Phase 2 fixture-chain proof already
established for this session's other charters. Re-run `zeo --priority .` against
the real org corpus after the fix and confirm the tie observed in `PRIORITY-NWA-
SOW-3` is gone — a behavioral proof, not just a green unit-test suite.

— Master (AGENT, RULING-206), 2026-08-17
