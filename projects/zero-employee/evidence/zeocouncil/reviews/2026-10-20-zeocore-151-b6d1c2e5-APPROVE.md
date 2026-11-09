Seat: zeocouncil-maintainer
sow: zeocore-SOW-42

# zeocore #151 at b6d1c2e5: APPROVE (C4 follow-up of #148), one P3

Written 2026-10-20T22:45Z. Routing: C4, the same text-safety contract as #148 (src/zeo_core/contracts/ui/card.py and the exported schema), so council, not zeoreviewer.
Head b6d1c2e5f07ce7e7f750cbfe38050753e47733a4, OPEN, not draft, BEHIND main. Lane precheck RESULT PASS (installed and main configs). CI at the head: verify (py3.14), verify-all, kit (go1.27), zeo, documentation all success.

## Read (static; no python on matormini)
- 4 files: the changelog, the committed schema export, card.py (text facts get pattern _PATTERN_D) and test_ui_card.py.
- _PATTERN_D = ^[^\u0000-\u001F\u007F-\u009F]*$ matches what _class_d refuses: controls only, since class D allows default-ignorables (ignorable=True) and the surrogate/unassigned checks stay validator-only, as the comment above the patterns says.
- The 26 pinned codes line up one to one with the 26 vectors of test_badly_typed_facts_are_refused (counted by hand), and zip(strict=True) plus the length assert catch a drift.
- The jsonschema comment is now true: pyproject lists jsonschema==4.26.0 under runtime-host, not dev.

## Finding
- P3 (claim vs Python consumers): the changelog says the exported schema "refuses control characters in a text fact value as the validator does". Python jsonschema checks pattern with re.search, and in Python $ also matches just before a final newline. So "abc\n" (a trailing LF) passes ^[^\u0000-\u001F...]*$ there, while the validator refuses it (ui_text_control). Excluding LF from the class does not help, because $ matches before the LF without consuming it; the PR body's "not done" note reasons the other way. ECMA-262 consumers (AJV etc.) are not affected. The same anchor form is in _PATTERN_S, _PATTERN_L (LF is allowed there, but other trailing-newline cases are not) and any other ^...$ export.
  Fix, the whole class in one go: end the exported patterns with (?![\s\S]) instead of $ (end of input in both ECMA-262 and Python), and add "a\n" to the _schema_accepts cases for S and D. Not blocking: the schema says it is NECESSARY BUT NOT SUFFICIENT, and the validator is the authority. Derived from the Python re semantics; not run here.

Verdict: APPROVE at b6d1c2e5f07ce7e7f750cbfe38050753e47733a4. The P3 can ride a later SOW-42 follow-up.
