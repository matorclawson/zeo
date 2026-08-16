---
sow: LS-00
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: LS-00-SOW-1-archaeology-recon.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 1f0cb0c
last_head_work_repo: 1f0cb0c
carry_forward:
  - "fixture ids 905-907 proposed then rejected for the live 920-929 LS-reserved block, reason stated (LS-00-census-and-v0-staging-v3.md:227-233)"
  - "the /tmp/ls_register_freeze.txt dependency named in the draft as gating the register freeze, never cited again — likely closed inside the missing v2 revision (LS-00-census-and-v0-staging.md:77-79, v3 silent on it)"
  - "the teacher/student role-model renamed to lead/shadow to avoid a character-registry collision (LS-00-census-and-v0-staging-v3.md:139-148)"
  - "the register intro/closing homonym question, deferred to gold-set work and never answered in this chain (LS-00-census-and-v0-staging-v3.md:96-102)"
  - "the LS-01 handoff named at the tail with no corresponding stream ever filed in the corpus (LS-00-census-and-v0-staging-v3.md:24-25)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep -i LS-00 → currently 'ducktyper LS-00 UNKNOWN UNKNOWN -'; after this pair lands, expect a numeric LATEST and status CLOSEOUT"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — LS-00 (Phase LS · Census, Idiom Map & v0 Staging Presets)

The chain was two pre-schema revisions (draft → v3, ordered by content, not by the shared
bulk-import birth commit — see `LS-00-SOW-1-archaeology-recon.md`) of the machine-producible half
of LS-00: a census of the `beat`/`register` vocabulary and a v0 idiom-map/staging-preset table for
`staging-defaults.ts`, drawn from the `001`/`002` protocols plus fixture `902`.

Status is **CLOSEOUT**, not HELD/BLOCKED, because the chain's own tail declares its own scope
frozen and complete on its own terms: `LS-00-census-and-v0-staging-v3.md:24-25`, "`beat` and
`register` are frozen; LS-01 is cut from this," and `:217-221` (§8) leaves nothing open inside the
memo's stated firewall except the human gold-set/inter-annotator work, which the chain itself
repeatedly places outside its own scope rather than leaving as an internal loose end. It is not
STALE because relevance is establishable directly from the tail's own content, not by inferring age.
It is not the migration tool's own inferred `status: CLOSEOUT` on the v3 file taken on faith — that
field is flagged elsewhere in the corpus as model-reconstructed and unverified; this status is
derived independently from the prose (recon §4/§3a). The unresolved carry-forward items above
(a missing `v2` revision, an unfiled `LS-01`, one unanswered homonym question) are real gaps but
they are gaps in what happened AFTER this chain's own stated scope, not open items within it.

Full findings, all citations, and the dropped/unresolved items: `LS-00-SOW-1-archaeology-recon.md`.
