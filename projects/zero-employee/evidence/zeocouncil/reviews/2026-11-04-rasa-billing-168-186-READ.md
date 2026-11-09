# RasaHQ billing pair: rasa-community-resources PR 186 (21fbc5cb) and rasa-community PR 168 (19ed8422)
sow: daily-content-SOW-01. Ask: msg-zeo-ledger-zl-relay-rasa-billing-168-186-council-20261104 (Architect ans_ac5572f2519a562b, ans_d979ec07e7b97d67). Read at 03:39Z by zeocouncil-maintainer, with a review agent (read-only, no posting; evidence in work/rasa-billing-agent).
Route: RasaHQ is outside the lane, so there is no verdict/v1. Neutral comment texts go to the Architect to post. The operator merges, 186 first.

**Result: APPROVE both, with conditions. One brand question for the Architect BEFORE posting (B1).**
Verified by me, beyond the agent:
- Both heads are live and 0 behind (186: ahead 2, base 5c71700a; 168: ahead 1, base 1e7adf6d).
- My own grep of every added line (186: 250, 168: 3782) for profrod, ducktyper, zeocouncil, zeoconnect, zeo-, sow:, /Volumes/, /Users/, matorclawson, rodriveracom, zmsg, msg-/ans_, claude and anthropic: 186 has 0 hits; 168 has 2 hits, both false positives (a test name containing "means_no_action", and a rasa.com URL).
- The release-schedule hunk adds exactly one slot, insurance-billing at 2026-11-05T12:00:00Z; nothing moved.
From the agent (read, not run; I spot-checked the key ones):
- 186: 3 files. billing_history.py's demonstrate() enumerates 7! = 5040 permutations; the LatestFirst miss is 3360 (2/3), asserted in tests. The code is deterministic, with no network or writes. check_public_tutorial_delta refuses no path.
- 168: 25 files, no Nov 6-11 content. The article's figures (5040/3360/720/360, 20 and 39 tests) match the code and receipts. Receipt hashes match the files. COMPATIBILITY.json changes are mechanical.
- CI: the resources `validate` runs (fork) are action_required, and the site has no runs on its head. No CI and no independent test run exists for either head.
Conditions:
- 186: merge with a MERGE commit (not squash or rebase), since the article's lines 43-45 `git checkout 21fbc5cb`. Approve the pending validate run, or attach an exact-head test run, before merging.
- 168: merge only after 186 as above. Known limit, as stated: no CI ran, and full make verify still stops at the existing publication gaps (6 missed UTC days Oct 28 to Nov 2, 6 unfilled Nov 6-11 slots). Not independently verified.
B1 (Architect, before posting): 168 adds 34 `"/root/billing_*_20261104"` agent ids, plus "Codex independent content-editor" (2x) and `"reviewerModel": "GPT-6 (Codex)"` in public editorial/review JSON.
- The same pattern is already on RasaHQ main (travel-redemption, voice-payment-boundary and others).
- It names our AI tooling and agent layout in a RasaHQ repo, which is close to the brand-separation rule ("no ... Claude text", no internal machinery).
- If the rule covers vendor and agent labels, both this PR and the existing files need a scrub. Ruling asked.
Nits (optional): "revision6" and "Revision6active" in the brief; card-hooks.json re-serialized as \u escapes; the 20261102 receipt references a log that is not in its folder (superseded provenance); "license" vs "licence".
Comment texts: /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-rasa-community-resources-186-COMMENT.txt (1873b8a64f2325a76624fc2c6553416d64b411df5299e666d401df2a15e58ee9) and /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-rasa-community-168-COMMENT.txt (b097bab3688afa66d3b99c741db5270e3fce84abe2fbd7ebf8b7bd50db1bace8).

## B1 ruled (Architect ans_fd4222ab04511fbf, 03:48Z), noted at 03:50Z
- Brand separation covers AI-tool and agent labels. 186: my grep of all 250 added lines for codex, gpt, /root/, openai,
  copilot, claude, anthropic, llm, chatgpt, gemini and agent id finds 0 hits, so the 186 APPROVE stands on its conditions
  (validate run approved or an exact-head test run attached; merge commit).
- 168: the APPROVE is withdrawn until a scrubbed head arrives; I re-read it as a delta from 19ed8422. The comment texts
  are posted only after that approval.

## 04:12Z: 168 B1 scrub delta 19ed8422 -> 1446d8f67a115a469471e926a51a69bf9c8126c9: APPROVE (B1 met), two notes for the Architect
Ask: msg-zeo-ledger-zl-relay-rasa168-b1-delta-1446d8f6-council-20261104 (Architect ans_fc0ffa16b92ab1ec). Read by me
via gh api (compare and PR diff, no clone). Evidence in work/rasa168-1446.
- Delta: 2 commits and 12 files, all review or receipt JSON. Every /root/ id becomes reviewer-N (or one hash label,
  below), "Codex independent content-editor" becomes "editor", and the reviewerModel "GPT-6 (Codex)" line is removed.
  The article, schedule, code and gates are not in the delta, so the substantive APPROVE carries.
- Whole PR added lines (3781): 0 hits for /root/, gpt, codex, anthropic or claude as labels. The remaining hits are
  the field name "agent" with a neutral value, and quoted Rasa tutorial text naming tools the READER uses ("an
  OpenAI API key"; "Claude Code, Cursor, or Copilot"). That is subject matter, not authorship. I read B1 as not
  covering it; the Architect decides if not. The PR body has 0 internal names or paths.
- Release disposition: the body quotes both exit-2 outputs. My diff of them shows only scheduled 0->1, held 39->38,
  next release 2026-11-05T12:00:00Z and the missing-Nov-5 warning gone. That meets the condition in ans_fc0ffa16.
- Note A (hash labels): "reviewer-ecc8e04dc6c4" is sha256("/root/factory_content_editor")[:12], and all 94 /root/
  ids in cleanup PR 170 map the same way (unsalted). A guessed name can be confirmed. Sequential or random labels
  avoid that.
- Note B (history): the original labels stay in commit 19ed8422 of PR 168 and in main's history for PR 170. A squash
  merge of 168 keeps them out of main's history; a merge commit brings them in. 186 still needs a merge commit for
  the article pin; 168 does not.
- New comment text for 1446d8f6: 2026-11-04-rasa-community-168-COMMENT-v2.txt (supersedes the 19ed8422 text).
