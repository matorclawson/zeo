# CHARTER — GUIDE-SWEEP: bring COMIC_SCRIPTING_GUIDE.md to canon

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** ACTIVE — charter issued, awaiting stream boot
**Issued by:** Master Claude (CTO) · **For:** GUIDE-SWEEP (fresh bounded stream) · **SOWs in:** `sow/guide-sweep/`
**Authority chain:** Directive 1 §6 (the sweep spec) · Directive 2 §2/§6/§11 (canon vocabulary + registry) · RULING-002 · RULING-003 (+ its Sparring amendment)

## Why (the failure this prevents)
`COMIC_SCRIPTING_GUIDE.md` is a COMPILER INPUT — it is fed whole into a model context before any
script is written. It carries retired vocabulary and prescriptions for a dead format; every future
script inherits whatever it says, and staleness there propagates at daily cadence. This sweep makes
the guide match ruled canon, once, with dated supersession markers.

## DoD
The guide, updated in place (it is a fixed-path index doc — §5 exception: revision history in a
header block, every change dated, superseded rules get `valid_to:` markers, never deletion), such
that a model reading it authors against current canon. One SOW records the sweep with a ledger
claim whose check is falsifiable (see gate below).

## The sweep items (each grounded in a ruled source — cite it in the edit)
1. **Vocabulary purge (D2 §2 — F5 is RESOLVED, canon names are final, not interim):**
   "Protocol" as a format name → the three canon names exactly: comic slides / comic episodes /
   HUDs (with the tier ladder). "Sovereign Agent Architectures" → gone from all canon.
2. **Cast roles (D1 §6b):** Quackster = the Trickster (asks the awkward questions everyone is
   thinking; his questions drive episodes) — "Alchemist" retired with valid_to. Mator = the
   Builder (literal execution; every edge case begins with him doing exactly what he was told).
   Rod = the Teacher (carries the theorist lineage).
3. **Adopted lexicon rules as authoring constraints (D1 §2):** R-MG2 hook-not-logo; R-MG3
   stagger-not-simultaneous. R-MG1 never-silent enters with the RULING-003 nuance: on the episode
   path the ENGINE satisfies it (automatic music bed in materialize) — the authoring constraint is
   "per-moment music:/sfx: are overrides; do not fight the bed," not "you must author bgm."
4. **The structure LIBRARY framing (D2 §1/§6/§11.1-2 — F3 is DEMOTED):** the five-beat question
   arc is the ARGUMENT SPINE for comic episodes (publicly promised; not the model's to vary); the
   4-slide hook/intro/explainer/CTA arc maps to it in an EXPLICIT mapping table that lands as the
   comic-slides registry entry — one entry in a library keyed to content type, not THE mapping.
5. **Cinematic defaults re-target (RULING-003 action 3):** the per-slide-type camera/BGM
   prescriptions were written for the protocol format, whose corpus is dead (2 files). They retire
   with a dated valid_to naming the format's death as the reason. The moments-format reality
   replaces them: camera is per-moment (`hold` is a legitimate value; fixtures hold by design),
   audio is engine-defaulted with authored overrides.

## Method + scope fence
- **Recon first: locate and read the guide IN FULL before any edit** (full-file replacement only
  after a full read — §4; and the guide's actual current text may differ from every summary of it,
  including this charter's: falsify the charter's cause against the bytes, Rev 13 Fold 1).
- Worktree per the §10 ritual; work_repo: sovereignagents-platform. Guide edits only — NO code,
  NO schema, NO other docs. Anything discovered that needs a code change is FLAGGED in the SOW,
  never fixed here (circle of control).
- Anchored count-checked edits or a full-file rewrite only after the full read; truncation guard
  mandatory; wc -l before/after in the SOW.
- **Gate:** `make verify` green after the edit (the guide may be read by build tooling —
  content-collections — so the gate run is the regression check), PLUS a falsifiable content
  check in the ledger, e.g.: `grep -c 'Protocol' COMIC_SCRIPTING_GUIDE.md → 0 outside valid_to
  markers; grep -c 'Alchemist' → 0 outside valid_to; the mapping table present at <section>`.
  Self-lint the SOW before filing.

## Escalation triggers (stop and ask, don't improvise)
- The guide's live text contradicts a ruled source above → escalate with both cited.
- The mapping-table reconciliation (item 4) has a genuine fork the rulings do not settle →
  RULING-REQUESTED with the fork stated; do not pick silently.
- Any sweep item would require touching code or schema → flag, hold that item, continue the rest.

*— Master Claude (CTO), 2026-07-14. Read the guide, then make it tell the truth the rulings
already settled — dated, supersession-marked, gate-green, filed.*
