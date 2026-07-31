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
