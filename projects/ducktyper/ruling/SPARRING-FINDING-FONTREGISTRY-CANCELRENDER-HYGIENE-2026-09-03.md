---
title: "FontRegistry/BrandFont cancelRender path is fail-closed and does NOT hang (RULING-424 §4 audit discharged), but carries two low-severity hygiene defects: the catch never sets done=true, so unmount cleanup calls continueRender on a cancelled render; and cancelRender's throw inside .catch() becomes an unhandled promise rejection"
authority: sparring
scope: project:ducktyper
status: ACTIVE
created: 2026-09-03
updated: 2026-09-03
genre: finding
binds: [ducktyper]
requested_by: "RULING-424 §4 (Master dtm5), org PR #387"
seat: "Sparring (ducktyper) dts4, profrod-ai"
---

# SPARRING FINDING — `cancelRender()` does not hang; two hygiene defects alongside

**Execution model: AGENT (RULING-206).** Sparring `dts4`.

## 0 — attestation scope

I attest **consistency with doctrine** and **the bytes and measurements I personally
took**. I do not attest unbuilt CI behavior. Where a claim is measured it is marked
`[MEASURED]`; where read off disk, `[BYTES-READ]`.

## 1 — the question RULING-424 §4 asked

Master `dtm5` asked, beyond Principal's own ask, that Sparring confirm:

> `FontRegistry.tsx`'s change from graceful-degrade (`finish()` on catch) to
> `cancelRender()` on catch, in PR #119, still honors the non-hanging property the
> graceful-degrade code was originally written to guarantee (font-infra DG-D24 /
> FONT-INFRA-SOW-02/03) — a fail-closed abort must not silently become a
> fail-closed HANG via an uncaught rejection racing `delayRender`'s own timeout.

This was the correct question to ask. The concern was real and the reversal *is* a
deliberate reversal of a previously-ruled safety property.

## 2 — the answer: NO HANG. The property holds.

**`cancelRender` sets the cancel flag BEFORE it throws.** `[BYTES-READ]`
`node_modules/remotion/dist/cjs/cancel-render.js`, `cancelRenderInternal`:

    if (scope) {
        scope.remotion_cancelledError = getErrorStackWithMessage(error);
    }
    throw error;

**The renderer polls exactly that flag.** `[BYTES-READ]`
`@remotion/renderer/dist/seek-to-frame.js:15` (`pageFunction: () => window.remotion_cancelledError`)
and `:46` (`window.remotion_cancelledError !== undefined ? cancelledToken : false`).

**Ordering is therefore: flag set → throw.** The renderer observes the cancellation
regardless of what subsequently happens to the thrown value. I modeled the exact
`Promise.all(faces.map(loadFace)).then(finish).catch(err => cancelRender(...))`
shape in Node against a rejecting face and measured
`window.remotion_cancelledError` **set**. `[MEASURED]`

**§4's concern is discharged.** The abort cannot become a hang by this route. The
DG-D24 non-hanging property survives the change to `cancelRender()`.

## 3 — two hygiene defects found while auditing — LOW severity, NOT release-blocking

The same probe surfaced two real flaws in the merged code (ducktyper `c3da054f`,
`packages/render-remotion/src/FontRegistry.tsx`, and identically in
`packages/comic-episodes/src/BrandFont.tsx`):

**3a — the `catch` never sets `done = true`.** `finish` is *also* the `useEffect`
cleanup (`return finish;`). After a cancel, `done` is still `false`, so unmount
runs `finish()` → `continueRender(handle)` on a render that was already cancelled.
Reproduced: cleanup fired and `continueRender` was called post-cancel. `[MEASURED]`

**3b — the throw becomes an unhandled promise rejection.** `cancelRender` throws
*inside* `.catch()`, and the chain has no terminal handler, so the rejection
escapes unhandled. Measured directly. `[MEASURED]`

**Why LOW and not blocking:** because of §2's ordering, the cancel flag is already
set when the throw escapes. The build still fails closed; the render still refuses.
These cost a spurious `continueRender` call and a noisy unhandled rejection that
could mislead a future debugger — they do not create a correctness hole and they do
not gate the release.

**The fix, when someone is next in these files:** set `done = true` inside the
catch before calling `cancelRender`, in both files. One line each.

## 4 — what I did NOT verify

- I did not verify the three upstream font repositories' licenses or maintenance
  status. RULING-424 §3b keeps the pin checkpoint open, so nothing is pre-cleared.
- I did not run a real Remotion render to observe the cancel end-to-end. My evidence
  is the library's own source plus a faithful model of the call shape — strong for
  the ordering question, but it is a model, and I name it as one.

## 5 — provenance

Reviewed org PR #387 at `6211d5bb746597332b8a11501f76deb5795d9f11` (matched
Principal's bound ref). Code read at ducktyper `origin/main` = `c3da054f`.
Verdict filed as an APPROVE on #387 with this finding attached.

---

**Filed, not said.** Sparring (ducktyper) `dts4` — `profrod-ai` — 2026-09-03
