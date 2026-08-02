---
ruling: "050"
title: "The mypy-A cluster dispositions — five clusters ruled, the DoD refined to green-except-chartered-deferrals, types-requests approved, dict[str,Any] house convention set"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-07-mypy-clusters-escalation-handover.md
created: 2026-07-22
updated: 2026-07-22
landing_commit: self
binds: [repo-hygiene, quackverse]
genre: ruling
---

# The mypy-A cluster dispositions (files what was ruled in chat — the substance is unchanged)

## The fork as posed (repo-hygiene SOW-07 / Rev 28 §A; re-escalated SOW-09 / Rev 30 §A)
mypy-A (`mypy -p quack_core`, strict) baseline 335; batch 1 landed 335→331 (quackverse@a717fac9).
The remaining 331 split into five clusters, several carrying real type-correctness or contract-design
decisions above a greening stream's scope. The stream escalated with measured sizes and a lean per
cluster; Master ruled in chat; SOW-08 §A recorded the dispositions verbatim; SOW-09 correctly
refused to grind against chat and re-escalated the FILING. This ruling is that filing. Where this
ruling and SOW-08 §A's recorded dispositions disagree, THIS ruling governs (it is the durable act);
no disagreement is known or intended.

## The bytes it was ruled against
`[BYTES-READ: SOW-07 §A cluster sizes (RH-RECON-68, measured on tree at 331): arg-type 68, call-arg
60, assignment 44, str 42, no-any-return 32, import-untyped 22, attr-defined 20, no-untyped-def 18,
index 17, union-attr 12, return-value 12; contracts/+core arg-type = 29, call-arg = 0; integrations
arg-type/call-arg ≈ 99. SOW-09 verification that no ruling had landed.]`

## The ruling (imperative, per cluster)

**Cluster 1 — 29 arg-type in `contracts/` + `core/`: DEFERRED, not repo-hygiene's.**
Retyping contract construction (e.g. `contracts/envelopes/result.py:218` splatting a
`dict[str,object]` into the typed `CapabilityResult` dataclass) is contract DESIGN, inside the
stream's hard scope exclusion (public-API/contract changes). Deferred to the `contracts-typing`
charter (filed beside this ruling). repo-hygiene applies **scoped `# type: ignore[arg-type]` with a
reason-comment naming the charter** on exactly these sites so its DoD is not hostage to a charter it
does not own. The ignores come out when `contracts-typing` lands — the transitional-ignore-with-
named-endpoint pattern (the banner precedent).

**Cluster 2 — ~99 arg-type/call-arg in `integrations/` (llms, pandoc, google): IN-CHARTER.**
Fixing existing integration code to be type-correct is greening, not contract change. Mandatory
per-batch proof, non-negotiable: **mypy set-diff down + (tests green OR AST-neutral)**. A pure-
annotation fix proves by set-diff alone; any fix touching runtime (a cast, a guard, a coercion)
needs tests green. Any single fix provable neither way ESCALATES individually; the rest grind.
Batched by sub-package.

**Cluster 3 — 22 import-untyped: per sub-case.**
- `requests` (10): **`types-requests` APPROVED as a new dev dependency** (official typeshed-
  maintained stubs; dev-only, no runtime code). The §8 new-dependency checkpoint is hereby
  satisfied AS FILED BYTES — the stream was right to refuse the chat-only approval.
- `googleapiclient.*` (9), `pypandoc` (1), `google_auth_oauthlib` (1): no upstream stubs exist →
  **scoped `# type: ignore[import-untyped]`** on the import line with reason-comment "no upstream
  type stubs available".
- `quack_core.lib.registry` (1): **RECON, never a blind ignore** — a FIRST-PARTY module mypy cannot
  analyze is a signal (missing `py.typed`? package-base/path issue?). One recon block; a trivial fix
  (a missing marker) is in-scope; a structural cause files as a `repo-restructure` finding.

**Cluster 4 — 18 no-untyped-def: grind all of it.**
The clean `-> None`/`-> ReturnType` subset is unambiguous. For bare-generics, the house typing
convention is RULED: **`dict[str, Any]` (and `Sequence[dict[str, Any]]` etc.) is acceptable** where
a precise type is not obvious — it states "untyped mapping" honestly rather than forcing per-site
type design at a hygiene stage. Obvious precise types remain preferred where they exist.

**Cluster 5 — 4 var-annotated: AFTER cluster 3.**
The 3 Gmail sites annotate against the then-explicit googleapiclient ignore boundary; the
`html_to_md.py:432` tuple-unpack needs a prior declaration line (a 2–3 line structural edit, proven
with care, not a 1-line annotation).

**The DoD, refined (binding):** repo-hygiene's Stage-5 target is **`make verify` green from a fresh
checkout EXCEPT explicitly-chartered deferrals** — currently exactly the 29 cluster-1 sites carrying
charter-pointing ignores. Green-except-chartered-deferrals IS the DoD; the stream is not blocked on
a charter it does not own.

**Grind order (from the stream's own §C/§D, ratified):** cluster 4 clean-returns → cluster 3
(types-requests, scoped ignores, registry recon) → cluster 5 → cluster 2 batched. Every batch proven
with the row-shift-immune set-diff (the proven copy at `org/tools/stream-instruments/`, seeded
beside this ruling; SOW-07 §E remains the frozen origin pin).

## What this does NOT rule
- It does not touch cluster 1's design — that is `contracts-typing`'s charter.
- It does not alter the hard scope boundary (no module moves, no public-API change).
- It does not lift the operator's hold BY ITSELF — the hold's stated condition (dispositions as
  bytes) is satisfied by this filing; the LIFT is the operator's confirmation.

## Execution it clears
On this ruling's landing + the operator's confirmation, repo-hygiene grinds the four cleared
clusters in the ratified order, per-batch proven, citing this RULING-NNN; SOW-07's request closes on
the board via this ruling's requested_by.
