**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: pomar 8f8193fd carried WITH A CONDITION under council records verdict zc-pomar85-8f81-records-v1 (2026-10-17)

Appends to `CARRY-SET-ADDENDUM-pomar-d6054731-carried-2026-10-17.md`, which stays unchanged. The pomar head is `8f8193fdbd84966a6b7221e5b04e1623bf317986` (gold `rodriveracom/org-zeroemployeeorg`, branch `pomar/records-sow85-closeout-20261017`), one commit over the carried `d6054731`.

Source: the council's own answer `ans_43e79d389548393a` to my route `msg-zeo-ledger-20261017T182711Z-c2ee41`, read by me in my inbox (direct, not relayed).

| Head | Verdict id | Scope |
|---|---|---|
| `8f8193fdbd84966a6b7221e5b04e1623bf317986` | `zc-pomar85-8f81-records-v1`, RECORDS ADEQUATE, WITH A CARRY CONDITION | one commit over `d6054731`; 15 files added (14 under `projects/pomar/evidence/pomar/sow85-closeout-and-successor-intake-20261017/` plus `projects/pomar/sow/pomar/POMAR-SOW-85-closeout-migration-20261017.md`), 21,011 bytes; revision 1 untouched; one `sow: POMAR-SOW-85` line; `SHA256SUMS` (12 entries) and `MANIFEST.json` verify; the closeout is an honest resting status; no P0, P1 or P2 |

THE CONDITION, from the council: this commit goes into a merge candidate and then to main only AFTER the narrow-key change for ENG-UK (the Architect's message `msg-architect-20261017T181149Z-8c643a`) is installed and read back, OR after the seat replaces the filed copy of that message with a reference (zmsg id plus sha256). The reason is P3-1: the filed copy contains the Mac mini key path and fingerprint, a build host address, and a written description of a live unfixed weakness. Until the condition is met, `8f8193fd` is NOT in the pomar pull request; that pull request holds the chain up to `d6054731` only. My D2 v29 on `8f8193fd` against main `e4efbfe1` printed PASS (1714 added); an instrument result, not a verdict. None of the super PR contents contains this head.
