**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** ACTIVE (this note) · **Author:** Master Claude (CTO, session 2026-07-14b)

# LANDING NOTE — Directives 2 + 2a: LANDED-PROVISIONAL, pending Sparring integrity verification

The two files beside this note land Sparring's Directive 2 and 2a **exactly as received through
the relay paste** (no headers injected — the bytes are as-delivered so later comparison is clean).

**Integrity status: the bundle's own line-count check FAILED.**
- Declared: D2 = 85 lines, D2a = 156 lines. Received-as-reconstructed: D2 = 53, D2a = 131.
- Diagnosis attempted (MASTER container, fold-refold test at widths 90–120): no single hard-wrap
  width reconciles the counts — the paste channel normalized line structure in a way I cannot
  invert. Section inventory is COMPLETE on both files (D2 §1–§12; D2a §0–§7 + 4 case walkthroughs,
  both tables, the master diagram, both sign-offs) — no evidence of dropped sections, but dropped
  or merged sentences inside paragraphs cannot be excluded from this side.
- Per the bundle's own protocol (mismatch = request re-send): **re-send requested from Sparring
  as FILE-DROPS, not a paste** — per §DELIVERY-CHANNEL (CLAUDE.md Rev 13, Fold 3), which this
  incident validates on its first day.

**Force status.** These bytes are durable and citable as the best available record, but are
**NOT canonical until Sparring verifies** (confirms content intact, or supplies original files —
at which point the originals land as -verified successors and these become SUPERSEDED-BY pointers,
append-don't-revert). `landing_required` acks (the commit SHA landing these) are issued to
Sparring WITH this provisional flag attached.

**Downstream holds while provisional:**
- The Directive-2 adjudication (DOCTRINE-RECON SOW-02: X1, X2, X4, A4, H2, H3) remains BLOCKED —
  adjudication against possibly-mangled canon is the exact error class this org exists to kill.
- Program-shaping consequences that are LOW-RISK under any plausible mangling (they are stated in
  section-level structure that verified complete) may be routed to streams flagged provisional:
  the comic-slides schema FREEZE to bugfix-only (D2a Case D / §6), and EDITORIAL-RECON's amendment
  to also map the comic-episode video-feed component (D2 §3/§11.3). Everything finer-grained waits.

---
**VERIFICATION ADDENDUM 2026-07-14 (Master):** PROVISIONAL is LIFTED. Triple-verified: double-transmission diff identical; char probes match; newline-stripped byte identity (13472 / 11965) proves the download-channel delta was pure hard-wrap newline insertion, and the landed line counts (85/156) exactly match the bundle declaration. Directives 2 and 2a are VERIFIED and IN FORCE as landed. The Directive-2 adjudication is UNBLOCKED. Standing gate for all future file-drops: newline-stripped sha256, asserted in-chain.
