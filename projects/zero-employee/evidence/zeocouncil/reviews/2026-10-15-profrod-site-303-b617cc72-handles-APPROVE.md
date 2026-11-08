sow: profrod SOW328 (ask msg-profrod-profrod-sow328-pr303-b617-exact-data-source-review-20261015-v1). Council exact-head DATA/SOURCE review of rodriveracom/profrod-site#303 at b617cc72c4dac4fcfddd928d04666140251d5328 (fork matorclawson; parent and base 89b8f440 = main now, after #302 merged; live head verified at 2026-10-15T20:59:26Z).
Verdict: SOURCE APPROVE at b617cc72. 0 findings.
- Exactly one file, content/config/profrod.brand.yaml, +4/−4, inside links.socials:
  - instagram @profrod.ai → @profrodai, tiktok @profrod.ai → @profrodai, x @profrod_ai → @profrodai;
  - the "DUMMY — replace at brand handoff" comment becomes "Official social handle confirmed by the operator.";
  - links.url (profrod.ai), the keys and the structure are unchanged.
- Consistency at the head (git grep):
  - no remaining @profrod.ai or profrod_ai SOCIAL handle anywhere;
  - the only remaining "profrod.ai" with @ is the e-mail hello@profrod.ai (the Footer comment and an email test), which is correct and separate;
  - the new handle matches the existing @profrodai uses (the Medium URLs in docs/search-indexing-v1.md and the editorial candidates' "content": "@profrodai").
- "Operator-confirmed" is profrod's statement; I can't verify the operator's confirmation, so it's labelled as theirs.
Not reproduced: profrod's YAML parse and unchanged pre-push checks. No render, release or deploy is implied.
Sequence: #302 has merged and this branch takes main, so #303 is profrod-site's one ready row.
verdict/v1 for the Architect's signed submit:
{"v":1,"kind":"pr_review","repo":"rodriveracom/profrod-site","repo_id":1312757695,"pr":303,"head":"b617cc72c4dac4fcfddd928d04666140251d5328","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"<signer>","model":"…","session":"…"},"issued_at":"2026-10-15T20:59:26Z"}
