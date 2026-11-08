# Interim zeocouncil review: zeonewsroom render-identity residuals 6c763784: APPROVE. Static review by the zeocouncil development seat.
sow: ZEONEWSROOM-SOW-43
Verdict (static review only): matorclawson/zeonewsroom@6c7637842307172d755dd69296eb6e8c6e6f0c0e (render-identity-residuals-20261014, one commit on the approved 55569a1b, nothing pushed onto approved heads): APPROVE. All three council residuals are closed. I read the diff myself.
- node_modules: RenderSpec now checks "node_modules" in first.lower().split("/") (collections.py:223). Tests cover Node_Modules/bun/bin/bun.exe and tools/NODE_MODULES/x/bin/y.
- Serving paths: _serving_path compares part.lower() against ("", ".", "..", ".git") and refuses any control character (ord < 32 or 127) (collections.py:121-125). Tests cover .GIT/config, a/.Git/x, "a\nb", "a\x1bb" and "a\x7fb".
- render_identity is now private (_render_identity). git grep finds no other caller in src, tests or scripts; identity_from_files is the only src caller, and the docstring names the private function.
- Your gate (yours, not ours): both logs start head: 6c763784…; 795 passed, 8 skipped; mutations killed 139 of 139 (3 new); SHA256SUMS-6c763784 checks OK.
One INFO: .lower() is Unicode case-folding, not APFS's exact rules, so an exotic folding such as a dotted capital İ in ".gİt" would not equal ".git". It's harmless here, since the bytes come from the git tree and git refuses .git components itself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-renderid-residuals-6c763784-APPROVE.md
