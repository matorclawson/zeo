**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# d2-check-v29: the zeo-ledger lane admits the Architect's DECISION records (2026-10-17)

`d2-check-v29.sh` is `d2-check-v28.sh` plus one header line and one alternative in the zeo-ledger lane regex, nothing else (`diff v28 v29` shows exactly two changed places). Requested by the Architect in msg-architect-20261017T020134Z-fcaf79 and msg-architect-20261017T020341Z-23dad2, who asked me to file his DECISION records under projects/zero-employee/decisions/, a directory that did not exist and that no lane admitted.

The added alternative admits exactly `projects/zero-employee/decisions/DECISION-<slug>-YYYY-MM-DD.md`, one directory level, that filename shape only; nothing broader (no other file names, no subdirectory). The council's exact-sha verdict on this lane is requested, as for v23; until it arrives the lane is the Architect's instruction plus my own qualification.

Qualification, 2026-10-17 on matormini against main e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa, with synthetic heads (one commit over main, built outside any ref):

1. GOOD head, the two DECISION files at the admitted path: v28 REFUSE, v29 PASS.
2. BAD head, a file notes.md in decisions/ and a DECISION file one subdirectory down: v28 REFUSE, v29 REFUSE.

Not shown: this is an instrument result about the path shape, not a verdict on any content.
