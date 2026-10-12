---
sow: zeo-rt
project: zero-employee
n: 257
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 256
requested_by: "zeocouncil msg-zeocouncil-review-request-zeocouncil-pr3-40f9c34c: exact Phase0 source review"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zeocouncil
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/durable-continuation-20261012/council-pr3-review/checkout-764cd443
branch: zeocouncil/feat-phase0-lane-core
last_host: matormini
last_head_sow_repo: 12e6f57419bcbe6bf3465e9e6a997ba849ae256c
last_head_work_repo: 764cd443811e1bcb3265b8aea4fda1d7521060e3
next_three_acts:
  - "Return PR246 and the exact consumer findings to the Architect and owners"
  - "Return the single-session setup review section with explicit missing inputs"
  - "Continue six-outcome source increments and role projections from their reviewed interfaces"
---

# Latest Council review scope before final diagnostic

The re-review moved again: current requested PR3 head764cd443811e1bcb3265b8aea4fda1d7521060e3 is one commit after03b0e12a, and PR4 a0fef6361145e15228cec9c6c13a756eaa2e015c is rebased on it. Both original and03b0e12a have separate original native witnesses for the three RT conditions; no old result is attached to764. The latest delta adds key uniqueness, ASCII-only key checks, terminal register withdrawal and lane.lock serialization. It does not alter the three decision branches. Run the same pinned diagnostic against this exact head.

One additional precise probe is authorized by this review plan before its test patch: checkConfig deduplicates k.Public encoded strings, while Verify decodes base64.StdEncoding. Base64 newline variants may decode to the same ed25519 public key while evading string uniqueness, letting the same private key sign as two configured identities. In the owner's fixtures, use only the synthetic elder key, give a second identity the same key bytes with a line-break encoded form, populate the existing frozen/summoned records, require two attested voices and assert refusal. This is a qualification of representation equality, not reading/reusing any live key. Retain test/patch/log and do not claim the outcome until execution.

PR4's top commit data/parser is read separately. Source-static findings to return: strict loader currently accepts duplicate keys and has unbounded io.ReadAll; security-path list calls its own policy and core lane/verdict/register/journal code non-sensitive or omits them. In particular tests explicitly classify internal/lane/lane.go false. The list changes which PRs require two voices, so its own data and enforcement paths need protection or an explicitly ruled narrower policy. RT can give source findings and propose correction; its D4 policy ruling belongs to the Architect. If a blanket hash-chain deletion/forgery claim is repeated, qualify it against independent anchor/custody requirements rather than pretending SHA linkage authenticates an entire rewritten file or a valid truncated prefix.

Architect reader v7 is now qualified137dry-run decisions under originalENGholder40841, preserves v6 and is staged uniquely; no caller settings changed. Target-purpose84ca stays separately qualified/unapproved; Runtime PR246 stays approved113d7cc1. Final records D2/review request will be one exact final cycle head, preserving the previously carried dca input and all earlier evidence.
