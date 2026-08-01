# learnings - motion-elements - 2026-08-01

- date: 2026-08-01
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-10 section 1
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    Model-first must name the OBJECT as well as the ACT. A correct motion on
    the wrong object still fails, and it fails invisibly - the physics reads
    as sound because it IS sound, just applied to the wrong noun.
  ground: >
    Sharpens the SOW-6 section 3 finding, which named only the act. IndexCard
    v1 modelled dealing correctly and completely - skims in laterally, lands
    rotated, settles without rebound, shadow tightening on arrival - and the
    operator said "it looks more like an envelope". The motion was right; the
    noun was wrong. One inset rule near the top IS an envelope flap seam; what
    identifies a ruled card is a COUNT (many lines) and an EXTENT (edge to
    edge), neither of which is a shape. Second instance in the same stream:
    ChalkWriteOn v1 modelled chalk DEPOSITION, physically correct, when the
    object was A TYPEFACE - and the spec already reserved one. Both times the
    operator's question surfaced it, not the seat's own reasoning.

- date: 2026-08-01
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-10, block ME-SITE-78
  kind: craft
  genre: learnings
  lesson: >
    When a layout clamp can silently drop elements, COMPUTE the layout before
    shipping and print the result. A component rendering fewer things than its
    prop declares is a silent falsehood, not a visible bug.
  ground: >
    IndexCard v2 clamps body rules that would ride onto the bottom corner
    radius. At defaults that could have dropped rules with nothing red
    anywhere - the card would simply have had fewer lines than `rules: 6`
    says. Computed instead: pitch 0.0443, six rules from -0.0797 to +0.1417,
    clamp at +0.1740, so 6 of 6 render. Same class as SOW-6 section 2's
    texture dial, which was fully wired and had no effect at the value anyone
    would use.

- date: 2026-08-01
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-12 section 5
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    The relay is not the ground IN THE CRITICISM DIRECTION TOO. Re-read off
    disk before flagging a defect in someone else's artifact, not only before
    citing one as authority - a false flag costs the flagger's credibility and
    the flagged seat's time.
  ground: >
    TWO SEATS, one class, four days. MOTION-ELEMENTS-SOW-9 section 2: this seat
    asserted that RULING-010's requested_by held a placeholder and would leave
    SOW-8 rendering OPEN - from a relay paste, in the same message that called
    relay pastes instruments. The filed bytes carried a real path.
    RULING-012 section 8: the PROFROD Master flagged RB8_PLACEHOLDER and
    AMEND_PLACEHOLDER, measured on disk, and found neither survives - "both
    flags were raised from relayed text". RULING-011 section 0(a) already
    mechanizes the CITATION direction; this recurrence is the argument for the
    criticism direction, which section 8 states in terms.

- date: 2026-08-01
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-12 section 3
  kind: craft
  genre: learnings
  lesson: >
    A preview surface must render by the SAME mechanism as production. When a
    ruling permits a cheaper dev-only path, the cost is the review surface's
    authority - and every perceptual verdict is taken on that surface.
  ground: >
    RULING-012 section 7(b) permits either a build plugin or a dev-only font
    load for Vite dev mode, and leaves the choice to the stream. Chose the
    plugin. Ground: `make verify` was green on ALL FIVE ChalkDustPuff revisions
    including the two the operator rejected as confetti and fireworks - the eye
    is the verdict precisely because it looks at the real thing. A dev-only
    load would have made /motion-preview a different mechanism than what ships,
    which is the lying-instrument class this stream already paid for at SOW-6
    section 2 (a texture dial fully wired and doing nothing).

- date: 2026-08-01
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-13 section 3
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A compliance probe must measure the RULE, not a proxy for it. Before
    reporting a check as pass/fail, state what a FAILURE would look like - if
    you cannot, the probe is measuring something else and its greens are
    worthless.
  ground: >
    RULING-011 section 5 governs an ornament's WEIGHT, set by the caller. This
    seat probed it with `grep -c opacity` on comment-stripped source and printed
    the result as pass/fail in FOUR consecutive blocks. That counts ALL alpha -
    including density bands, deposition variance, paper shadows and ledger
    banding, which are the physical model and not weight decisions. The
    corrected probe, `grep -n 'opacity='`, found 12 attributes across 6
    elements, every one on a path/rect/inner-g and none on a root svg. Worse:
    the four newest elements have NO opacity attributes at all, so the bad probe
    returned zero and this seat reported PASS four times - the number right, the
    check measuring something else. Same family as SOW-6 section 2's texture
    dial and SOW-10's corner clamp. A first attempt at the fix greped
    '<svg[^>]*opacity', which CANNOT match across multi-line JSX attributes -
    a check that cannot fail, caught before use.

- date: 2026-08-01
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-13 section 4(a), block ME-VERIFY-102
  kind: gotcha
  genre: learnings
  lesson: >
    A paste that has worked ten times is not permitted. CLAUDE.md section 2 bans
    loops in pastes outright; surviving the ban is not complying with it, and
    the failure arrives as a mangled half-execution rather than an error.
  ground: >
    ME-VERIFY-102 died with `zsh: parse error near \n` on a multi-line
    `for f in ...; do ... done`. Loops had appeared in several earlier blocks
    this session and had happened to survive, which is exactly why the rule
    stopped feeling like a rule. The same block also carried a stray
    `</parameter>` token from paste contamination - harmless in a read-only
    block, and in a mutating one it is a stray argument past an &&.

- date: 2026-08-01
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-15 section 0, block ME-VERIFY-111
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    AN EMPTY PROBE REGION IS NOT A NULL RESULT. Silence carries no information
    about whether the check ran. Prefer `ls` on a known directory over `find`
    across a tree, and make a zero-match distinguishable from a no-run - a
    printed count or a sentinel inside the same command.
  ground: >
    THIRD instance this session, and the worst. `find <org> -name 'RULING-015*'`
    printed nothing; this seat read the emptiness as absence and stated in prose
    that a Master's filed ruling "does not exist on disk" and "does not exist
    for me" under RULING-014's channel rule. `ls -l` found it immediately -
    10475 bytes - and `find` on the narrow directory MATCHED. The two earlier
    instances produced wrong engineering (the ChalkArc filename search at
    SOW-11 section 6, the unfalsifiable '<svg[^>]*opacity' grep at SOW-13
    section 4c); this one produced a public claim that a filed act did not
    exist. RULING-014 A1(d)'s question is the through-line and is asked BEFORE
    the check runs: does the scope of what I am reading match the scope of what
    I am claiming?

- date: 2026-08-01
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-15 section 2
  kind: gotcha
  genre: learnings
  lesson: >
    Enumerate `ls ruling/ projects/<project>/ruling/` - BOTH homes. The ruling
    counter is FLAT across them, so a single-directory listing is structurally
    incapable of seeing half the corpus, and it fails silently by returning a
    plausible list.
  ground: >
    RULING-014 section 3. This seat adopted the enumeration habit from its own
    diary at SOW-9 and had been running the single-directory form ever since.
    Run correctly at ME-READ-115: sixteen rulings across two homes, 001-003 and
    013-014 at root, 004-013 and 015 under projects/. The defective version had
    hidden RULING-013 (two different files at that integer) and RULING-014 - the
    latter being the ruling that states this duty. RULING-014 section 0 records
    the identical defect in the Master's own minting block, which collided an
    integer while filing a ruling about enumeration.
