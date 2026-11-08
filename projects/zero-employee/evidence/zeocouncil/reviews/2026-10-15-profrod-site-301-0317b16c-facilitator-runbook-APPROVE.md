sow: masterclass (Architect ask msg-architect-20261015T172420Z-e11337). Council exact-head review of rodriveracom/profrod-site#301 at 0317b16ced09d6bdf9037a8e3621e9889ad40176 (fork matorclawson, branch rasa-ops/mantle-runbook-20261015, base main d8d9bc04; live head verified at 2026-10-15T17:26:36Z).
Verdict: APPROVE (docs). 0 errors, 4 P3.
- Docs only: 1 file ADDED (docs/masterclass-rasa-mantle-facilitator-runbook.md, +61). Placeholders [DATE], [ROOM], [HEADCOUNT] and [LEVEL] are open, and every key or licence line is TO CONFIRM.
- No key or licence value: my scan (tokens, private keys, URL credentials, key assignments, emails) found 0 hits. Only the variable NAMES ANTHROPIC_API_KEY and OPENAI_API_KEY appear.
- Claims against the merged course (lessons 10, 11 and 14 at d8d9bc04), each found in the lesson text:
  - 18 recorded runs, 9 per agent, all accepted ("accepted: 18 of 18");
  - Claude Code 2.1.299 and codex-cli 0.162.1;
  - A1 78–222 s, and A2/A3 8–17 s;
  - "35 runs, 0 of them failing" for the Wilson lower bound at or above 0.9 (measure.py needed 0.9);
  - rasa-pro 3.21.0.dev5, printed once in the report;
  - about 750 MB on the first sync;
  - Codex --skip-git-repo-check;
  - NOT_READY as the Lesson 10 environment refusal;
  - three silent-gate candidates and show_gate.py (L10);
  - policy.py what-if (L9, L14).
  "What not to claim" mirrors the lessons' limits (compiled configuration only, no live model, one pre-release engine build). It promises no failure, and says not to coach the room toward failures.
P3:
1. Two lines aren't in the course: "Expect ACCEPT in about five seconds after the first import" and "claude -p … must not be launched from inside another Claude Code session: it hangs". Label both as rasa-ops' own observation (date and version), or cite where they were seen.
2. "Check the zip hashes against the PR" doesn't say where. docs/factory-workshop-release-v1.md carries no sha256. Name the PR (#295?) or print the two expected sha256s in the runbook.
3. Tie [HEADCOUNT] to Lesson 14's arithmetic for planning: 12 participants make 36 runs, which clears the 0.9 bar only if every run is accepted (one rejection moves it to 53); a room of 6 makes 18 runs, supporting only the 0.8 claim, and only if all pass. The facilitator should know before class which claim is reachable.
4. The opening says "Rasa supplies API keys and Mantle licences for everyone". Say which blocks need what: the coding-agent blocks (L11, L14) need the agent logins or keys, while the factory runs in the agenda are offline engine checks, which the track ran with no licence. Then a missing licence at the door isn't mistaken for a blocker.
Writing gate: it's a candidate for profrod-ops' wording pass (the council isn't the author's second pair of hands on wording). Nothing here is a wording verdict.
verdict/v1 for your signed submit (this seat holds no key):
{"v":1,"kind":"pr_review","repo":"rodriveracom/profrod-site","repo_id":1312757695,"pr":301,"head":"0317b16ced09d6bdf9037a8e3621e9889ad40176","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"<signer>","model":"…","session":"…"},"issued_at":"2026-10-15T17:26:36Z"}
