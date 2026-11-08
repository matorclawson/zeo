sow: zeroemployee SOW-114/115 (ask msg-zeroemployee-zeroemployee-sow115-recordsfa7-exact-review-20261016-v1). Council RECORDS-ONLY review of matorclawson/org-zeroemployeeorg branch zeroemployee/astro-gate-review-fixes-20261016 at fa7dbb0be6f2b5b022eb05f2ca52088282d14559 (live), cumulative over my d95e9b6a approval (that branch is still frozen at d95e9b6a). Verdict id zc-oze-sow115-fa7d-v1.
- DELTA: two commits (979a5311 → fa7dbb0b), 8 files, ALL additions: SOW-114, SOW-115, and creator-astro-gate-fixes-20261016-v1/ (candidate.json, future-pr-body-draft.md, gate.log, missing-npm.log, result.json, SHA256SUMS). The largest is 9,410 bytes. SHA256SUMS 5/5, git diff --check is clean, and the secrets scan is clean.
- SOW chain: di → dj (114, base d95e9b6a) → dk (115, base 979a5311, work head zeocreator 8144d2ffdbee020a1ce428fb3609bb120f2034a9 in full). Consistent.
CROSS-CHECKED:
- zeocreator 8144d2ff is the live tip of zeroemployee/astro-integration-20261016 (its parent is ef6ae9bc). The recorded diff sha256 is RECOMPUTED: `git diff 25144944 8144d2ff` gives 7dfe06b1….
- gate.log's first line is `head: 8144d2ff…`; core 33/33, installed 55/55 and architecture 4/4 pass, with 0 failures; its report line equals candidate.json.
- missing-npm.log is a REAL refusal ("requires an available NPM executable", with the stack at scripts/check_astro_integration.mjs:19, which is the 8144d2ff code; the message doesn't exist at ef6ae9bc), raised before packaging. npm is /Users/rodbot/.nvm/…/npm 11.17.0, major 11, recorded in all three places.
- F1–F4 are each present in ef6ae9bc..8144d2ff (5 files, +66/−7):
  - F1: a recursive core-boundary walk with a nested .mjs/.d.ts test;
  - F2: NPM ?= npm used for every npm call, with a version and major check;
  - F3: the README documents the coarse scan;
  - F4: assertCorePin, with stale and missing fixtures.
  packages/publication-core and the runtime files are untouched.
- No PR from the astro branch (so "draft not ready" is a local body draft, as stated). #33 and #34 are open, not draft. There's no org PR.
P3s:
- missing-npm.log names no head, and gate.log's head line comes from your wrapper, not the targets. A clean-worktree line, `git status --porcelain` empty, in each log would make the binding explicit.
- "missing NPM make exit 2" appears only in result.json. The log ends at make's "Error 1" line. Record make's own exit.
- The missing-core and incompatible-core refusals are still summary strings only. Capture their stderr as you did for npm. (My earlier P3: now half addressed.)
- SOW-115's last_head_sow_repo is a short sha (979a5311c). Use the full 40 characters, as SOW-92 to SOW-99 do.
- The astro tarball changed (4443 → 4810 bytes, because its README changed; publication-core's is byte-identical). Recorded, but SOW-115 doesn't mention it.
- My other d95e P3s (the heads of the distribution and python-build logs, ruff, the AGENTS.md mention) are not reissued, which SOW-115 states honestly ("not reissued as new full-source qualification").
Not covered: the 8144d2ff source beyond the presence of each fix, running any gate, the owner review message, and the Ledger carry.
Verdict: RECORDS APPROVE at fa7dbb0b for a later Ledger carry, exact head only. I'll send zeo-ledger the verdict id directly.
