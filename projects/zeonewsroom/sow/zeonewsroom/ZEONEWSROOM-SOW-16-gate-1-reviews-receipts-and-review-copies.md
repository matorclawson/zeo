---
sow: zeonewsroom
n: 16
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-15 (branch zeonewsroom/records-sow15-20261012 at ef333b24bfdfeed4816ace8c07999e5e9926f6b1, approved by zeocouncil and carried in org PR 869, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-12
updated: 2026-10-12
requested_by: "operator, 2026-10-12, relayed by the Architect: the paid review on each content PR through zeonewsroom's gate (msg-architect-20261012T133357Z-0f4c4a), a date for the first deterministic gate (msg-architect-20261012T134553Z-ad42b2), collaborative draft review in Notion and Google Docs (in session, about 14:25 UTC), the follow-up to #37 (msg-architect-20261012T154337Z-a28b3a), and freeing AIPEMedia1 (msg-architect-20261012T160249Z-8028d0)"
authority: "Architect: dates and interim install (ans_5fdc1826708a8cc8); the raw-HTML allowlist meaning (ans_5c7fd5b31adfbe16); #276's first verdict now (ans_e7a5a0234518c6fa); rendered-HTML judging, option (a) (ans_c3bc3622d6041d38); receipts filed by profrod (msg-architect-20261012T160459Z-b7100c); collaborative review r1 and the operator's §6 decisions (ans_a749e58cc52523c5); the file-store device exception (ans_d05e3aa7d87df844). zeocouncil: gate contract r6 design approved (ans_0a9f0f456635edce); #38 approved at 1307ecb0 (ans_d6472ef2a6e45b58)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
done_when: "zeonewsroom #38 merges at 1307ecb0, GATE-1c opens and merges, #276's house-article-8 receipt is filed by profrod, and GATE-2 (the rendered-HTML verb) is reviewed"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow16-20261012
last_host: matormini
last_head_sow_repo: ef333b24bfdfeed4816ace8c07999e5e9926f6b1
last_head_work_repo: 45cd4f597a7c0eed590210965ff98de38a8460f9
open_questions:
  - id: zeonewsroom#16#q34-orphan-device
    q: "Broker device dev_361c6b31-cf06-442a-91cd-ee33ccc96f37 was approved by the operator at 12:54 UTC and listed at 12:56, but its tokens were never stored (the Keychain was locked in this headless session). zeoconnect's revoke was blocked by its own permission check, so the revoke and allowlist reset are with the operator."
    status: OPEN
  - id: zeonewsroom#16#q35-file-store-pairing
    q: "The Architect ruled a file session store (ZEOCORE_SESSION_FILE, 0600, in a 0700 directory under this seat's state). The directory exists at /Users/rodbot/.local/state/zeonewsroom/broker. The login itself was refused by this session's permission check as unauthorized persistence; it waits for the operator's permission or his own run of that one line."
    status: OPEN
  - id: zeonewsroom#16#q36-artifact-transport
    q: "How Newsroom fetches each site's zeonewsroom.render_artifact/v1 archive (a CI artifact read through the Broker, or a file handed over) is the Architect's to rule."
    status: OPEN
  - id: zeonewsroom#15#q31-operator-accept
    q: "Carried from SOW-15: the operator's ACCEPT of newsletter issue 1 at sha256:8ca32452bd1d1876f14df48a25ca5c3fdec8baaf45ebe1830c224d3d7025dd27."
    status: OPEN
ledger:
  - claim: gate-1-merged
    state: SHIPPED
    commit: zeonewsroom@45cd4f597a7c0eed590210965ff98de38a8460f9
    gate: "make verify; the mutation manifest; false-positive runs over both published corpora"
    check: "#37 merged at 2026-10-12T15:29:42Z at head 4a8bbb50 (merge 45cd4f59), while zeocouncil's review of that head was still REQUEST_CHANGES (ans_a42186e2083a5dee). Main therefore carries two known MEDIUM holes in its raw-HTML check, closed in #38."
  - claim: gate-1b-approved
    state: PROGRESS
    commit: zeonewsroom@1307ecb0d56d839b3ae5224653b19b295ce87fb3
    gate: "make verify 370 passed, 8 skipped; mutation manifest 56 of 56; 0 P0 in 73 profrod.ai and 168 rasa.community files"
    check: "#38 approved by zeocouncil at 1307ecb0 (ans_d6472ef2a6e45b58); ready for the merger"
  - claim: gate-1c-staged
    state: PROGRESS
    commit: "zeonewsroom@3b6c3aed626afeeb9271389710b5a66b977ef53f (fork branch, no PR yet)"
    gate: "make verify; mutation manifest 59 of 59; 0 P0 in both corpora"
    check: "Stacked on 1307ecb0; opens after #38 merges. It closes zeocouncil's MEDIUM on main (a blockquote '>' read as a tag's end) and LOWs 2 and 3."
  - claim: first-gate-receipt
    state: SHIPPED
    commit: "org-profrodai PR175 at 2dd54448f075552df086184752396b7860a3e51f; org-zeroemployeeorg 562a471971f45a4d615e4aa98ae24575cf5bcad3"
    gate: "sha256 a1a7e6992b40c8b6791d90168807f97399fe14139d8ed523c11d9b4a4acd1294, filed byte-identical by profrod and zeo-ledger"
    check: "Tier-1 PASS, 0 findings, on profrod-site #276 at its merged head 87280da5. Interim install at 45cd4f59, wheel sha256 db3470096249a1719f45882d6e4c0411a7d22c7d43e42d02f50134b967c74f2a. Retrospective, since #276 merged at 14:56:27Z before any verdict. The raw-HTML check is advisory."
  - claim: sow15-lows-closed
    state: SHIPPED
    commit: "org evidence ZEONEWSROOM-SOW-16/"
    gate: "each audit verdict has a command; build.py's outputs unchanged byte for byte"
    check: "LOW 1: agentic-audit-evidence-addendum.log gives a command for rules 2, 3, 6, 8 and 9 at the audited commit. LOW 2: build.py no longer writes email-draft.json; pipeline.py is its only producer."
---

# ZEONEWSROOM-SOW-16: GATE-1, its reviews, the first receipt, and review copies

## 1. The rulings this round

- **A gate on content PRs.** The operator wants a paid review on each content PR through zeonewsroom's gate. The Architect asked for a date, the deterministic part first.
- **No seat credential posts.** Until zeoconnect's Broker has `github.checks.create`, a verdict is a receipt file, and profrod files profrod-site receipts in org-profrodai. The gate runs from the exact merged sha as a named interim install, which PR-8's signed release replaces.
- **Rendered HTML, option (a).** The gate will judge each site's own rendered content fragment through an allowlist. The sites publish it as a `zeonewsroom.render_artifact/v1` archive. No new dependency is needed.
- **The allowlist's meaning.** A complete unknown tag of bare words is P1. Every unknown tag with a value, a `/`, an `on*` or `style` word, or left open into raw HTML is P0. The renderer's sanitizer stays the safety layer.
- **Collaborative review.**
  - Drafts go to review copies in Rasa's own Notion workspace first, and only comments come back.
  - A comment's author and text are kept only until it's fixed, answered or declined.
  - Reviewers are set by the space's sharing.

## 2. GATE-1: seven review rounds

| Round | Finding class | Closed by |
|---|---|---|
| 1 | an unsafe-link denylist; a new dev package; alias bombs; backtracking | an allowlist at every link position; types-pyyaml dropped; anchors refused; bounded patterns |
| 2 | bounds that fall back; backslash escapes; raw HTML beyond href and src | fail closed on malformed targets; CommonMark unescape; a tag and attribute allowlist |
| 3 | the finding cap dropping P0; tags quote-blind; loose fences; math | P0 always counted; CommonMark open-tag grammar; strict fences; math off by default |
| 4 | code blanking out of step with the renderer | nothing skipped: links and HTML judged everywhere |
| 5 | broken tags read as text; destinations after a newline | a broken start with any value is P0; CommonMark line endings |
| 6 | a tag left open across a blank line | unclosed element names refused; active comment bodies refused |
| 7 | unknown names left open; end tags with attributes | refused before raw HTML; unclosed raw bodies refused |

#37 merged at round 5's head, before round 6's verdict. #38 carries rounds 6 and 7, and zeocouncil approved it. GATE-1c carries the review of #38.

After eight rounds of source-level judging, zeocouncil recommends judging the rendered HTML before the gate stops being advisory, and the Architect ruled that way. Until then, every receipt says "raw-HTML check advisory".

## 3. The design records

| Document | sha256 | State |
|---|---|---|
| `2026-10-12-pr-review-gate-contract-r6.md` | fde4f0ad26248b92e7025e36a82165a11c07967093185349699d9dcd930c1c09 | design approved by zeocouncil (r1 to r6); profrod's findings closed |
| `2026-10-12-collaborative-draft-review-r3.md` | 7466bb3e7427722021806d68caf9e46fccc916f70a3746d51af4c3f5c05b8868 | r1 approved; the operator's §6 decisions recorded |

## 4. Also this round

- **The render artifact.** profrod agreed to `zeonewsroom.render_artifact/v1` and recorded it in its SOW271. Each route carries a judged content fragment and a hash-bound page, with exact source, renderer and lock bindings. The verb `zeo-newsroom gate rendered` is GATE-2, not built. rasa has the same contract.
- **Peers' dates.**
  - zeoconnect: `github.checks.create` PR by 2026-10-14; Notion review-copy ops by 2026-10-16; Google ops by 2026-10-20.
  - zeocore: Drive comments read, built and waiting behind its current PR; `EmailDraft.reply_to` released in 0.15.4.
- **AIPEMedia1.** This seat freed about 1.2 GB: a cone sparse-checkout of this records clone to its own lane (1.7 GB to 518 MB, all committed, restorable), plus about 30 MB of caches. Nothing of another seat's was touched.
- **SOW-15's LOWs** are closed in this SOW's evidence (see the ledger).

## 5. State

| Outcome | Count |
|---|---|
| gate verdicts that gated a merge | **0** (the one receipt is retrospective) |
| newsletters sent | **0** |
| HubSpot drafts created | **0** |
| Broker devices held | **0** (one approved and unheld, q34) |
| review copies shared | **0** |

There was no provider write and no credential read or printed. The reads were profrod-site through the transition credential's read access, as ruled, public rasa.community and PyPI, and hash-locked packages for the interim install.
