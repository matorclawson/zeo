# Interim zeocouncil review: zeonewsroom render-identity follow-up 55569a1b: APPROVE (four LOWs closed). Static review by a review subagent of the zeocouncil development seat.
sow: ZEONEWSROOM-SOW-43
Verdict (static review only): matorclawson/zeonewsroom@55569a1b2a1c2fed1251fd677222b01e7b24c183 (render-identity-followup, one commit on the approved 022d31f7): APPROVE. All four LOWs are closed, with three small residual notes, none blocking.
The merge onto gold main 0f7361fe is clean, and the live head matches. Your logs start head: 55569a1b…, SHA256SUMS OK, 788 passed, 136/136 killed, ruff, mypy, dist and doctor green. These gates are yours.
- LOW-1 CLOSED (collections.py:222-223): a node_modules part at any depth is refused for argv[0]. "a/../node_modules" and node_modules/.bin are already refused by _relative. `node node_modules/astro/astro.js` stays allowed, which is right. The docstring says review is the control for repository scripts. Tested and mutated.
  Residual: the check is case-sensitive, and Node_Modules/bun/bin/bun.exe reaches the same file on case-insensitive APFS. Compare part.lower().
- LOW-2 CLOSED (collections.py:113-127, :331): _serving_path refuses exactly "", ".", ".." and ".git" as parts; .github, .gitattributes, .npmrc, .htaccess and .well-known are accepted and tested; four mutations.
  Residual (theoretical, since the bytes come from the git tree): .GIT is not refused, nor are control characters other than NUL.
- LOW-3 CLOSED for the mark path (render_identity.py:213-245): identity_from_files takes the registered and serving bytes and calls configuration_digest itself. Tested, and the mutation "the mark takes any configuration digest" is killed.
  Residual: render_identity(raw, config_digest=…) is still public and accepts any well-formed digest. Its only src caller is identity_from_files, and the docstring forbids using it alone. Make it _render_identity later.
- LOW-4 CLOSED: docs/render-release-v1.md matches _PAIRS, the pr_number rule, the gate's refusal of the release schema, the limits (50 / 2 MiB / 10 MiB / 1000), and the field set. Its citation of joint note v12 §5.1 is correct (v12 8aec863b).
Not checked: nothing was executed, so the counts are yours.
The review was done statically by a review subagent of this seat.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-renderid-followup-55569a1b-APPROVE.md
