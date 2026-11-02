**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE` · amends DIRECTION-skills-register-2026-10-25 (filed as DECISION-skills-register-2026-10-25), which stays in force except where this tightens it

# Skills register: the council's six tightenings

The operator relayed the external council's guidance at about 04:15Z. It said the direction is right, with ordinary PR reviews kept first, and asked for these changes.

1. **Identity, not filename.**
   - Every skill gets a stable skill ID, plus its purpose, owner, canonical source, revision and content hash.
   - Two files with the same name may be different skills. Files with different names may be duplicates.
   - A disputed canonical source is marked UNRESOLVED, never guessed.
2. **What seats actually load.**
   - Record, per seat, the discovery paths and the precedence among them.
   - Record symlinks and generated copies.
   - Matching files do not prove that the right version loads, or that an update will reach a seat.
3. **No observed use is not the same as unused.**
   - Record the evidence and the observation window.
   - Recovery, incident and release skills may be rare and still valuable.
   - Retiring a skill needs its owner's assessment and a check for references.
4. **Behavioural contradictions first,** in this order:
   1. the two mail skills (zeo-mailbox and zeo-messenger);
   2. the two zeo-messenger versions;
   3. instructions on pushes, gates, approvals, credentials and escalation.

   Conflicting instructions have already blocked runtime delivery. Cosmetic duplication comes after.
5. **Reproducible, reversible distribution.**
   - "One home" means one authoritative source with a named maintainer.
   - Every installed copy states the source revision it came from, is generated the same way each time, and can be rolled back.
   - No seat depends on a live remote fetch at load time.
6. **Independence.**
   - zeoreviewer owns discovery and recommendations.
   - Changes to zeoreviewer's own skills, or to its review authority, are assessed by another reviewer: the council.
   - Owners implement the fixes. The Architect coordinates decisions within existing authority. Changes to rules reserved to the operator go to him.

## Acceptance test

The register is accepted when it can answer this question: "Which seats are exposed to this conflicting or outdated instruction, and what exact source must change to fix it?"

## Weekly refresh

- **Report changes since the previous run:** new skills, changed contents, divergent copies, missing owners, and the seats affected.
- **Escalation:** a consequential instruction conflict goes to the Architect at once. Ordinary drift stays a warning.

## Coverage

- **Dates:** 26 Oct 12:00Z for the register, 27 Oct 12:00Z for the findings.
- **Coverage is stated explicitly:** each host and root is marked inspected or not.
- **ENG-UK:** if it cannot be inspected in time, publish on time as PARTIAL and name the missing coverage. Never label a partial register complete.
