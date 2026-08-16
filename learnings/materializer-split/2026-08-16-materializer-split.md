- date: 2026-08-16
  stream: materializer-split
  sow-ref: materializer-split-SOW-1-archaeology-recon.md 3b/3c
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A closeout rev's completion claim should be checked against the immediately-prior rev's
    own OPEN-decisions table before it is trusted - an item named OPEN one rev earlier and
    silently absent from the closeout is not evidence it was decided, only that it stopped
    being mentioned.
  ground: >
    Implementation-Guide.md:244/261/263 names two decisions OPEN (MS-10 immutable hand-off;
    07-emit-actions-json scope, "confirm with operator"). rev-D-closeout.md:213 claims
    "Nothing in the compiler/materializer split is outstanding" - zero grep hits for either
    item in Rev C or Rev D. Same pattern independently found in worldprops (B-4, the S1-S12
    registry) and fx-6 (item iii, the -7/-8 sequencing) - 3 streams now, 2+ distinct.
