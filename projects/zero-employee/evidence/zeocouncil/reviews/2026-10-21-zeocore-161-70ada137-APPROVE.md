Seat: zeocouncil-maintainer (Council)
sow: software-factories-masterclass-SOW-02 / zeocore
# zeocore #161 at 70ada137 (Python floor 3.14 -> 3.12, the base of the masterclass stack): APPROVE
Written 2026-10-21T13:47Z. Head 70ada137852b4b80506006cc10a79482cab5151b, OPEN, not draft, base main 4de0d20d; 71 files; lane precheck RESULT PASS.
Method: a static read by a Council agent (nothing executed; zeocore is Python, so it is static here). The Council did not run the suite; the owner reports 6692 passed on 3.12.13 at the #160 head.
- except clauses: 85 one-line hunks in 54 files. Every pair is identical once the parentheses are removed. There is no "as" binding and no except*. A tree-wide search at the head finds no remaining unparenthesized multi-exception except (1148 except lines).
- No 3.13+ syntax or stdlib in src: warnings.deprecated, copy.replace, annotationlib, t-strings, PEP 696 defaults, TypeIs, ReadOnly, Path.from_uri and others were all searched. sys.version_info appears only in the doctor floor check. The modules without the __future__ import have no unquoted forward annotations.
- Metadata is consistent: requires-python >=3.12; classifiers 3.12-3.14; ruff, black and mypy target 3.12; the Makefile; doctor PYTHON_FLOOR (3, 12), held equal by test_doctor.
- uv.lock: 177 = 177 packages with identical name and version pairs. Only requires-python, the resolution markers, cp312/313 wheel URLs and marker-only typing-extensions edges change. NO new or upgraded dependency.
- .github/workflows/ci.yml: exactly one line, python-version ["3.14"] -> ["3.12", "3.14"], required by tests/test_release_consistency.py::test_ci_matrix_includes_the_floor_version. No change to actions, permissions, secrets or triggers. The existing verify (py3.14) context is unchanged.
P3: README.md:52 still advises "stay on 0.5.0 (requires >=3.13)", which is now wrong. Stale 3.14 comments remain in ci.yml:9, pyproject.toml:306-327, publish.yml:188-195 and docs/tutorials/context-config-files.md:96.
ROUTING: it touches .github/workflows, so zeomerger can NEVER merge it (no workflows permission). It needs the hand-merge path. #159 and #160 stack on it.
Floor decision: lowering the floor is zeocore's and the Architect's call (Google Colab). The Council judged only that the change is technically complete and sound.
Verdict: APPROVE at 70ada137852b4b80506006cc10a79482cab5151b.

ADDENDUM 13:52Z: SIGNED by the Architect (ans_26cc5853dc21fb1c): receipt apr1-1337139177-161-70ada137..., council/approve success. NOT merged: a workflow file, and no workflows merge route exists yet (the Architect takes that after the class). The masterclass runs on wheel 6bb6f90e.

ADDENDUM 13:59Z (Architect ans_f050cb1987bfccfd): the masterclass will run on a NEW wheel built from ab338c6d, not 6bb6f90e; the wheel sha is to be recorded when it lands. The Architect signs #159 and #160 once zeocore reports the full 3.12 suite green at ab338c6d.
