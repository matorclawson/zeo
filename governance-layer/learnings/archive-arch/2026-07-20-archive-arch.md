- date: 2026-07-20
  stream: archive-arch
  sow-ref: SOW-01 / RULING-037 s2 (blocks AA-FIX-15, AA-DIAG-17; sows@93c3486)
  kind: gotcha
  genre: learnings
  lesson: >
    An author's self-check that proves PRESENCE passes the letter while the claim
    needs BEHAVIOR - and the gap ships the defect. The fix is a content-addressed
    check in the self-gate, not "be more careful": mechanize the behavior the claim
    actually asserts.
  ground: >
    Paid twice in one session. (1) commit: self cleared my container parse-check
    because it verified the commit FIELD EXISTED, not that it was content-addressed;
    RULING-037 s2 caught the self it let through. (2) I re-exported the corrected file
    and assumed the DOWNLOAD carried it, verifying my container not the artifact the
    operator received - AA-DIAG-17 [4] showed Downloads still read commit: self. Same
    disease, two layers: verify the ground the instrument claims, not the instrument's
    green. Gate added: content-addressed-commit assertion in the parse-verify (AA-FIX-15).
- date: 2026-07-20
  stream: archive-arch
  sow-ref: SOW-02 / RULING-040 s2 (echoes RULING-037 A1 misfiling; sows@97999df)
  kind: gotcha
  genre: learnings
  lesson: >
    An amendment SHARPENS an existing decision; it never MAKES a new one. A verdict
    filed inside another ruling's amendment is unfindable to the request-answer loop -
    no requested_by names the asking artifact there, so the board can never see the
    request as answered. A new decision takes a new RULING number whose requested_by
    names the asking path; amendments carry sharpenings, corrections, echoes - never
    verdicts.
  ground: >
    RULING-037 A1 recorded this seat's stand-down verdict first, AS AN AMENDMENT
    (RULING-004 amend/supersede rule violated). Caught by the operator; RULING-040
    re-filed it as its own numbered ruling with requested_by naming SOW-02 by path,
    A1 left as a dated echo (append-don't-revert). Same disease as commit: self and the
    download-staleness miss earlier this session, one register up: the machine-findable
    FORM of a thing is what makes it exist to the fleet - a verdict the loop cannot find
    is a verdict that was not filed, exactly as a decision made in chat was not decided.

- date: 2026-07-20
  stream: archive-arch
  sow-ref: SOW-04 (block AA-VER-08)
  kind: gotcha
  genre: learnings
  lesson: >
    A validation probe can pass-looking while proving nothing: sed -n 1,4p clipped
    sow-lint output to its always-identical governance preamble, and rc through a pipe
    read sed exit not sow-lint exit. Both hid the discriminating signal.
  ground: >
    AA-VER-08 returned byte-identical first-4-lines and rc=0 for both a visible and an
    invisible file; caught at read-time, AA-VER-09 redid it (full output + unpiped rc)
    and the discriminator validated. Recurrence count against CLAUDE.md s2 (rc-through-a-
    pipe + read-the-whole-output), an existing rule that bit a careful reader anyway.

- date: 2026-07-20
  stream: archive-arch
  sow-ref: SOW-04 (blocks AA-VER-06, AA-VER-09)
  kind: craft
  genre: learnings
  lesson: >
    When a tool exposes no per-item query mode you reconstruct its predicate by hand,
    and that reconstruction is an UNVALIDATED instrument until you A/A it against the
    tool's own aggregate boundary before any count it produces supersedes a prior one.
  ground: >
    sow-lint 0.10.0 has no per-file visibility mode (AA-VER-06), so the Class-B invisible
    count rested on a hand-written has_frontmatter predicate. AA-VER-09 A/A-diagnosed it
    against the tool's own skipped-no-frontmatter boundary - a known-visible file must
    grade, a known-invisible file must skip - before 135/47 filed as superseding
    DS5-DIAG-302. Reusable for the Class-A A1.1 sampling next.

- date: 2026-07-21
  stream: archive-arch
  sow-ref: SOW-06 (AA-VER-16/17)
  kind: gotcha
  genre: learnings
  lesson: >
    grep-present is not board-grades. Comparing a grep count against a tool's
    grading verdict is comparing two instruments; the diff is meaningless until
    the reconstructed predicate is A/A-validated against the tool's own boundary.
  ground: >
    AA-VER-16 grep of schema_rev across ducktyper/sow flagged voice-cast/ep01/font-infra
    as schema-bearing and looked like a mass refutation of SOW-01's Class-A census; the
    A/A control (hud SKIPs, voice-cast GRADES, own SOW-01 GRADES) showed the predicate
    held and the real delta was one stream, not many. Presence-vs-behavior (s6) at the
    instrument-comparison layer; A/A-validate-before-supersede reused from SOW-04.
