---
sow: zeonewsroom
n: 48
rev: a
supersedes: "nothing; builds on ZEONEWSROOM-SOW-43 (joint note v12) and ZEONEWSROOM-SOW-23 to SOW-26"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "the operator, 2026-10-14 about 19:50 UTC, through the Architect: RULING-rasa-newsletter-preview-cms-design-friday-test-v1 (sha256 20a266ec)"
authority: "that ruling: the operator sees and says yes to every issue as readers see it; a test goes to him every Friday"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council and the Architect approve the Friday test and yes-gate design, and the first Friday test of issue 2 reaches only the operator"
restaufwand: 4   # (1) the design is approved, (2) zeoconnect builds the digest-bound test send, (3) the operator grants the two scopes and names his address, (4) the Friday test runs
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow48-20261014
last_host: matormini
last_head_sow_repo: 3d02fba204b47270ced9cac4364c099a866863b5
last_head_work_repo: c45d062d8068636e7942c368d85b247cad5afdb5
open_questions:
  - id: zeonewsroom#48#q80-interim-yes
    q: "May the operator's yes for issue 2 be his message through the Architect naming the digest, with the send approved by the Architect as a manual Broker operation, until zeo-rt's verifier lands? For the Architect."
    status: RESOLVED
    answer: "the Architect, ruling 4202b8d0: for issue 2 only, his yes is his chat message, recorded against the read-back draft digest; the operator sends the test and the send from HubSpot"
  - id: zeonewsroom#48#q81-retest-after-edit
    q: "Is a new test send required for every new issue digest (proposed: yes), or may a wording edit reuse the previous test? For the council."
    status: RESOLVED
    answer: "the council: yes, every new digest gets its own test, wording edits included"
  - id: zeonewsroom#48#q82-broker-test-list-guard
    q: "Will the Broker itself refuse a test send to a list of more than one member or to a member that does not hash to the registered address? For zeoconnect."
    status: OPEN
  - id: zeonewsroom#48#q83-draft-read
    q: "Is there, or can there be by Friday 2026-10-16, a Broker read of a HubSpot draft's send-affecting fields, so Newsroom can recompute the digest? For zeoconnect."
    status: RESOLVED
    answer: "zeoconnect (ans_53888dfdf6e8fbfa): no such read exists today and it cannot honestly exist by Friday; hubspot.newsletter.read_draft is designed (sha256 c727f986...) and needs the council, a PR and the allowlist ruling. Issue 2 uses the create-time provider_content_digest and the operator's test, not a read-back."
  - id: zeonewsroom#48#q84-create-draft-authority
    q: "What authorizes create_draft for issue 2 while the Desk refuses a human verdict in production? Proposed: the Architect's recorded go as a manual Broker operation naming the issue digest. For the Architect."
    status: OPEN
  - id: zeonewsroom#48#q85-tier-and-lists
    q: "Which HubSpot Marketing Hub tier does Rasa have, and which list id or ids does the Monday send go to? For the operator, through the Architect."
    status: OPEN
  - id: zeonewsroom#48#q86-issue2-bind
    q: "Is it acceptable that issue 2's yes is bound to the test email viewed at a time plus the create-time digest for subject, content and preview text, with edits only through create_draft (design v2)? For the Architect."
    status: OPEN
ledger:
  - claim: friday-test-and-yes-gate-design-v0
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-48/friday-test-and-yes-gate-design-v0.md"
    gate: "none: a design; nothing built, called or sent; no credential read"
    check: "Defines the issue version and its digest, the seven-step sequence, the five conditions of the real send, the one-member test list guard and what Friday 2026-10-16 needs."
  - claim: friday-test-and-yes-gate-design-v1
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-48/friday-test-and-yes-gate-design-v1.md (v0 immutable beside it)"
    gate: "none: a design; nothing built, called or sent; no credential read"
    check: "Folds the council's D1 to D4 and q81, the Architect's q80 ruling (the operator tests and sends from HubSpot for issue 2) and zeoconnect's answer; adds the read-back digest, the yes binding digest, lists and window, and no re-send on uncertainty."
  - claim: friday-test-and-yes-gate-design-v2
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-48/friday-test-and-yes-gate-design-v2-issue2-fallback.md (v0 and v1 immutable beside it)"
    gate: "none: a design; nothing built, called or sent; no credential read"
    check: "States what issue 2's yes can bind without a draft read, and how edits through create_draft keep the evidence as strong as the facts allow."
---

# ZEONEWSROOM-SOW-48: the Friday test send and the yes gate

Design for the operator's ruling of 2026-10-14. See the evidence note for the full text.
