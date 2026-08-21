---
sow: content-persona-review
project: profrod-site
rev: a
n: 58
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 57
status: SHIPPED
lifecycle: WORK
issue_first: false
requested_by: "the operator, live in this session: cast all 10 real compare-vote votes (9/10 kept
  current, 1 flip won by being shorter), then delivered a real, substantive critique of the
  persona system itself -- verbatim: 'I think the original version was better... the rewrites
  were much more verbose without adding value... the membership person is considered the
  skeptical one, but that is dumb.' Proposed re-deriving the personas from Skool.com-vs-
  Maven.com market positioning and asked Master to convene with Sparring and propose a
  recalibrated or redefined persona set."
resolved_by: "operator: this session, via AskUserQuestion, choosing 'recalibrate the 3 personas
  (Sparring's recommendation)' over 'redefine from Skool-vs-Maven market positioning' and over
  the hybrid option. Implemented as RULING-212 Amendment A1 (org/projects/profrod-site/ruling/),
  landed org@45ecaa8; mechanism changes landed profrod-site@bb3ec3a."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: bb3ec3af3da37c54297a8d30b4c2c0af55bccf52
last_head_sow_repo: 45ecaa8
standdown_cause: N/A
standdown_ground: "Not a handover -- normal work filing, closing the persona-derivation question
  raised this session."
done_when: "satisfied by this filing's own record: RULING-212 Amendment A1 landed and pushed to
  origin/main (org), the mechanism changes (form-contract gate, rewritten EARNED-LENGTH gate,
  recalibrated M3, two renames) landed and pushed to origin/main (profrod-site), both re-verified
  by direct re-fetch against origin, not trusted from push output alone."
restaufwand: "The 8-of-10 acceptance test named in RULING-212 A1 s4 item 3 (recalibrated personas
  must reproduce >=8 of the operator's 10 real votes in votes.json before any future finding is
  trusted) has NOT yet been run -- this filing implements the recalibration mechanism, it does
  not itself execute that acceptance test. A future stream or session should run it before
  treating any post-recalibration persona finding as refactor-grade. NOTE FOR ANY CONCURRENT
  SEAT: a separate Sparring session (SPARRING-SESSION-RECORD-MISBOOT-CORRECTED-OPERATOR-RULINGS-
  BANKED-2026-08-21-SESSION-3.md, org@b57f001, landed just before this filing) recorded its own
  intent to independently descend on this exact persona-derivation question next ('item-7
  descent... gets its own filing, read fresh'). That descent had not landed as of this filing's
  own push (confirmed by direct re-fetch immediately before push). If it lands after this filing,
  it should read RULING-212 A1 and SPARRING-RESPONSE-PERSONA-DERIVATION-ROUND-2026-08-21.md
  first -- the operator has already chosen a path (recalibration over redefinition) in a
  structured question this session, live, and re-litigating that choice from scratch would be
  real, avoidable duplicate work on a question already closed by the operator's own act."
ledger:
  - claim: sparring-convened-independent-diagnosis-delivered
    state: SHIPPED
    commit: "org@45ecaa8 (SPARRING-RESPONSE-PERSONA-DERIVATION-ROUND-2026-08-21.md)"
    check: "Master relayed the operator's verbatim finding plus the hard vote data (votes.json,
      re-read directly) and one concrete before/after word-count comparison
      (pipe-data-straight-in: 104 vs 188 words) to a freshly-spawned zeo-sparring agent, asked
      for independent diagnosis rather than a rubber stamp. Sparring's response, verified against
      the bytes (word counts of all 27 candidate columns across 9 candidate JSONs, a byte-
      identity test between current and skimmer-lean columns, direct reads of RULING-201/209/212
      and all three persona files), corrected Master's own framing on multiple points: the true
      root cause was a confounded calibration pair plus a receipt-conditioned gate plus zero
      collection/form awareness (not simply 'the personas are bad'); skeptical-skimmer's gates
      were found sound (5 of 7 note rewrites byte-identical to the operator's own shipped text);
      Skool-vs-Maven was recommended as a calibration exhibit, not a derivation axis."
    gate: "direct read of SPARRING-RESPONSE-PERSONA-DERIVATION-ROUND-2026-08-21.md in full by
      Master before acting on it; Sparring's own attestation section names what it read to EOF
      and what it did not verify"
  - claim: operator-presented-real-choice-not-decided-for-them
    state: SHIPPED
    commit: "n/a -- an AskUserQuestion interaction, this session"
    check: "Per this corpus's own ladder (design forks route to the operator, not resolved
      silently by Master+Sparring alone), Master presented the operator two live paths --
      recalibrate (Sparring's recommendation) vs. redefine from Skool/Maven (the operator's own
      original proposal) vs. a hybrid -- with Sparring's actual reasoning quoted, not
      summarized away, including the specific counter-argument (Skool-vs-Maven strips to
      cheap/high-volume vs. expensive/low-volume, which re-commits RULING-212 s0's already-
      corrected tier-as-personality mistake). The operator chose recalibration."
    gate: "the operator's own selection, recorded in this session's interaction; restated
      verbatim in RULING-212 A1's own ground section"
  - claim: ruling-212-amendment-a1-landed-both-repos-behaviourally-consistent
    state: SHIPPED
    commit: "org@45ecaa8 (ruling amendment), profrod-site@bb3ec3a (mechanism: form-contract gate,
      rewritten EARNED-LENGTH gate, recalibrated M3 section, two persona file renames with
      content preserved, SKILL.md updated throughout)"
    check: "Both commits re-verified against origin/main by direct re-fetch after push, not
      trusted from git push's own output alone -- notably, the profrod-site push returned an
      ambiguous 'remote rejected: cannot lock ref' error that a subsequent re-fetch showed was
      stale: origin/main matched local HEAD exactly (0 ahead/0 behind) once re-checked. Ran
      make check-scripts and make lint-content on the profrod-site diff before commit (both
      clean); confirmed no other repo file still referenced the old persona filenames/ids except
      the historical, deliberately-untouched compare-vote/candidates/*.json vote record."
    gate: "git fetch + git log origin/main -1 + git rev-list --left-right --count, run in both
      repos, after each push, this session"
---

# CONTENT-PERSONA-REVIEW SOW-58 — the persona-derivation round closes: RULING-212 Amendment A1 landed, operator chose recalibration over redefinition

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** · **MASTER seat, direct act, Sparring convened for independent diagnosis.**

## 0 — WHAT HAPPENED, IN ORDER

1. The operator ran the compare-vote tool for real and cast all 10 votes, then delivered a
   substantive critique of the persona-review system itself, not just its outputs — questioning
   the personas' judgments and their derivation, and proposing an alternative grounding (observed
   Skool.com vs. Maven.com market positioning of comparable paid communities/courses).
2. Master read `votes.json` directly (9/10 kept current, the 1 flip won by being shorter) and
   spot-checked one concrete candidate (`pipe-data-straight-in`: 104 words current vs. 188 words
   `cohort-buyer-lean`, +81%) before forming any view — textual claims get a diff, behavioural
   claims get a re-run; this was neither, so it got a direct read of the actual data file.
3. Master convened a fresh `zeo-sparring` agent rather than resolving the fork unilaterally,
   relaying the operator's verbatim complaint, the hard vote data, and the concrete example —
   explicitly asked for independent diagnosis, not agreement. Sparring's response corrected
   Master's own framing in several real ways (see ledger above) and delivered a six-item concrete
   recommendation, co-signed in advance.
4. Master presented the operator a real choice between Sparring's recommendation (recalibrate)
   and the operator's own original proposal (redefine from Skool/Maven), with Sparring's actual
   counter-reasoning included rather than summarized away. **The operator chose recalibration.**
5. Master implemented the six-item recalibration as `RULING-212` Amendment A1 (not a new ruling —
   Sparring's own zero-growth check found nothing here that isn't already an existing part of
   `RULING-212`'s own M3/s0 given a working mechanism) and the corresponding mechanism changes in
   `profrod-site`: a form-contract gate, a rewritten `EARNED-LENGTH` gate, a recalibrated M3
   calibration section (retiring the confounded ZEO ITAM pair, adding an 8-of-10 acceptance test
   against the operator's own real votes), and two persona renames (`cohort-buyer` →
   `rigor-checker`, `skeptical-skimmer` → `first-screen-reader`) so no persona is named after a
   price — gates and derivation source unchanged on both, per Sparring's finding that
   `skeptical-skimmer`'s gates were sound and the naming was the only real defect there.
6. Both landed, pushed, and re-verified against `origin/main` by direct re-fetch in both repos.

## 1 — A CONCURRENT SEAT NOTE, NAMED SO IT ISN'T A COLLISION

While filing this, `org` moved twice from a different seat: `65efe17`/`2b4f22c` (the SOW-56
chain-walk-resolver work, `SOW-57`'s own subject) and `b57f001` (a Sparring session-record
disclosing it had briefly mis-booted as Master, been corrected live by the operator, banked the
21-note compare-vote coverage ruling — "accept the split," closing `SOW-55` section 4 item 1 — and
named its own next act as an independent descent on this SAME persona-derivation question).

That descent had not landed as of this filing's own push, confirmed by direct re-fetch
immediately before push. **Restated in `restaufwand` above so it is not lost**: if that seat's own
persona-derivation work lands after this filing, it should read `RULING-212` A1 and
`SPARRING-RESPONSE-PERSONA-DERIVATION-ROUND-2026-08-21.md` first — the operator already chose a
path, live, in a structured choice this session. Re-deriving the same decision from scratch would
be real, avoidable duplicate work on a question the operator has already closed.

## 2 — WHAT IS DONE

- `org@45ecaa8`: `RULING-212` Amendment A1, `SPARRING-RESPONSE-PERSONA-DERIVATION-ROUND-2026-08-21.md`.
- `profrod-site@bb3ec3a`: `.claude/skills/persona-review/SKILL.md`,
  `.claude/skills/persona-review/personas/{rigor-checker,first-screen-reader,
  org-embedded-practitioner}.md`, `scripts/compare-vote.mjs` (doc comment only).

## 3 — WHAT IS NOT DONE

The 8-of-10 acceptance test named in the amendment (recalibrated personas must reproduce ≥8 of the
operator's 10 real votes before any future finding is trusted) has not been run — this filing
lands the mechanism, not its own validation. Real, named, owed to whoever next runs a persona pass
against new content.

## CHANNEL AUDIT

Every claim checked against real files this session: `votes.json` read directly, candidate JSONs
word-counted directly (not estimated), both pushes re-verified against `origin/main` by direct
re-fetch (catching one ambiguous push-rejection message that a re-fetch showed was stale, not
trusted at face value). The operator's own choice is recorded verbatim in the ruling amendment,
not paraphrased into a Master decision.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat.
