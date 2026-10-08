# Ducktyper — the `coverage: "complete"` question, resolved on evidence

Snapshot: 2026-09-22T03:20Z · Successor seat, operating autonomously under operator
directive.

The operator twice asked to take the painted-primitive inventory all the way to
`coverage: "complete"`. I built everything required for it in PR183 and did not flip the
flag. This records the measurement that closes the question, so it does not keep
resurfacing as a matter of opinion.

## Flipping the flag would change 1 finding out of 68

Measured against the retained real-deck decision (`final-decision.json`, SHA256
`624c304b…`, the same artifact the elders accepted):

| | |
|---|---|
| Total findings | **68** |
| `trusted-primitive-inventory-incomplete` | **1** |
| Findings remaining after flipping coverage | **67** |

What would still hold the deck:

```
24  checker-unqualified
24  missing-or-duplicate-measurement
13  threshold-unconfigured-or-invalid
 1  contract-unqualified
 1  delivery-profile-unconfigured-or-mismatched
 1  reference-benchmark-unconfigured
 1  missing-or-mismatched-autonomy-evidence
```

## The shipped policy cannot publish regardless

From `autonomous-episode-contract.v0.json` as committed:

- `status: "draft-unqualified"`
- **0 of 52** checks have `calibration: "qualified"`
- `benchmarkDigest`: absent
- `primitives`: empty

So `coverage` is not the gate. Promoting it would assert a complete painted inventory that
provably is not complete — the dependency closure is still only partially versioned, since
the paint packages are unversioned workspace packages pinned at `0.0.0`, identifying
*which* packages paint rather than *which revision* — while unblocking nothing. It is both
unsafe and useless, which is a stronger reason to leave it than caution.

## Resolution

**Not flipped.** Coverage stays `render-requests-only`. This is closed, not deferred; it
should only reopen when the two real prerequisites are met, in this order:

1. **Real revision identity** in the dependency closure (a source digest or commit per
   paint package, not a `0.0.0` version string that can never change).
2. **At least one qualified independent raster checker**, with the policy no longer
   `draft-unqualified`.

Until then, flipping the flag moves a deck from 68 findings to 67 and publishes nothing.
The discharge condition is recorded in `docs/autonomy/COMIC_SLIDE_ADMISSION.md`, which
landed with PR183.
