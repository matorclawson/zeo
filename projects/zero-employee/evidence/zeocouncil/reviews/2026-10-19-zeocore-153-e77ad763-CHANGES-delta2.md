# zeocore #153 at e77ad763483a21bbd4a4e244e73dd0db4013e44e: CHANGES (one P2, pre-existing, stated as a complete class); delta 2 otherwise MET

sow: zeocore-SOW-41. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static. Delta 293b86c1..e77ad763: one commit, 5 files. Gate log bound to the head: exit 0, 6501 passed (test_newsletter_hidden 98/98). Regression-clean (no _cleaning.py, _noise.py or noise.json change; diagnostics keys unchanged).
MET:
- P2-1: the whitelist is removed; an unknown later value is kept and counted. Traced for -webkit-box, the !important pairs, block flow, env(x), bogus and the visibility forms. A sole display:none still drops; display:none;display:block is kept.
- P2-2: the sentence is scoped to the listed keys, with the not-detected list.
- P3-f, P3-g and P3-i.
- P3-h: 33 rows, all real guards, assertion-gated classification in mutate.py; killed=33, survived=0, errors=0; the hidden_kind _readable row is killed.
## P2 (pre-existing; Council should have named this class in round one)
The how-to says "Every element-local display or visibility form is therefore either dropped or counted". That is false for NON-LITERAL values:
- <p style="--h:none;display:var(--h)">TEXT</p>: the browser substitutes, so it is display:none. _final returns "var(--h)", so the element is kept with ALL-ZERO diagnostics.
- The same for --v:hidden;visibility:var(--v), display:var(--x,none) and display:env(x,none).
COMPLETE CLASS: any final display or visibility value that is not a plain keyword identifier, meaning anything containing "(" (var, env, attr, calc and any future function) or a custom-property reference. Such an element must be COUNTED (inline_display / inline_visibility), never silent.
Fix: count whenever the final value contains "(" or does not match ^[a-z-]+$. Tests for --h:none;display:var(--h), its visibility equivalent, a var fallback and env(x,none). The existing var tests pass only because display:none appears earlier in the same style.
This is Council's complete statement for "zero means none seen" on element-local display/visibility. The next round checks this class and the delta only.
## P3 (not conditions)
- Keep per-mutant pytest E-lines in the bundle (today only summary lines).
- Pin the over-drop the _readable guard prevents: <p style="color:red/*;display:none;*/">TEXT</p> is kept (traced correct; add the test).
- List the two remaining limits: whitespace inside a keyword ("no ne"), and \s matching NBSP and VT.
- The duplicate "closed <details>" bullet.
Verdict: CHANGES.

SUPERSEDED 2026-10-19 ~13:20Z: the class wording "any final display/visibility value" was incomplete; the corrected class is "any display/visibility declaration whose value is not a plain keyword" (record 2026-10-19-zeocore-153-155d8b9a-CHANGES-council-wording.md).
