Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: dt-library-SOW-01 rev2
Record: rodriveracom/dt-library #16 at a859fa4dde0dae33d0d62c1ff3dafe37e234ff05 (tree 5ef6e82a; base f3c17537 current; 2 commits, 4 files +482). Delta from 34d37a49: the catch tuple widened, plus new tests, mutants and docs. Static, by a Council agent; reviewed 17:14Z.
Verdict: CHANGES, narrow (one P2 partly open).
- P2-2 FIXED: the bytearray (L83) and EqualBoot __ne__ (L91) mutants are each killed by an assertion where only that guard refuses.
- P3-1 to P3-5 FIXED: equivalent backstops named, the float-only mutant, KeyError/LookupError/OverflowError mapped with assertion kills, request_sha256 documented, typos fixed. Matrix 21 equals the code. Evidence d22f5a82 matches.
- P2-1 PARTLY FIXED, and the gap is Council's own wording. Our fix asked for "a sealed '' equal to the request". The new test copies the bad value into the request too, so the REQUEST pass (L87) refuses before the SEALED pass (L90) runs, and a mutant dropping the sealed _shape call ("expected = _shape(" to "expected = (") survives. Real escapes would then pass: a sealed version True against a request of 1, a sealed str-subclass campaign, a sealed boot_binding with a permissive __ne__.
  Fix: tests with a VALID request and (a) a sealed version True, (b) a sealed str-subclass campaign, each refused only by the sealed pass, plus a mutant selector_sealed_shape_skipped. Correct the doc line that claims the sealed side is isolated.
