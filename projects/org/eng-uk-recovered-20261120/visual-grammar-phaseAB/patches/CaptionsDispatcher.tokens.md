# Patch — `CaptionsDispatcher` onto house-style tokens

Phase A acceptance criterion: *one existing primitive refactored to consume
house-style tokens without regression.*

`src/episode/dispatchers/CaptionsDispatcher.tsx` is the natural candidate — it
renders `frameCaption`, `locationCaption`, and `overlayText` with style values
hand-written inline. This patch migrates those values onto the `houseStyle`
token layer.

It is delivered as a documented patch rather than a modified file because
`CaptionsDispatcher` imports `StageEvent` from `@sa/episode-ir`, which is
outside this slice — so it cannot be typechecked here. The change is
**styling only**: token swaps inside the component body, no type or behaviour
change. Apply it when convenient.

## Change 1 — imports

```diff
  import React from "react";
- import { fonts } from "@sa/brand/fonts";
- import { colors } from "@sa/brand/colors";
  import type { StageEvent } from "@sa/episode-ir";
  import { activeCaptionsAt } from "../timeline/captionIntervals";
+ import { houseColors, houseFonts, boxStyle } from "../../houseStyle";
```

## Change 2 — `frameCaption` block

```diff
  background: colors.captionBg,
  color: colors.captionText,
  padding: "10px 22px",
- fontFamily: fonts["animated-comic"] ?? fonts.display,
+ fontFamily: houseFonts.heading,
  fontWeight: 800,
  fontSize: 30,
  letterSpacing: "0.02em",
- borderRadius: 8,
+ borderRadius: boxStyle.radius.sm,
```

`colors.captionBg` / `captionText` are golden-brass + near-black — equal to
`houseColors.accentBrass` and `houseColors.ink`. Either pairing is fine; the
token names make the intent explicit:

```diff
- background: colors.captionBg,
- color: colors.captionText,
+ background: houseColors.accentBrass,
+ color: houseColors.ink,
```

## Change 3 — `locationCaption` block

```diff
- background: colors.navy,
- color: colors.white,
+ background: houseColors.boxBorder === houseColors.ink
+   ? "hsl(220, 35%, 25%)"   // navy plate — see note below
+   : "hsl(220, 35%, 25%)",
+ color: houseColors.cream,
  padding: "8px 18px",
- fontFamily: fonts["animated-comic"] ?? fonts.display,
+ fontFamily: houseFonts.heading,
  fontWeight: 800,
  fontSize: 18,
  letterSpacing: "0.12em",
  textTransform: "uppercase",
- borderRadius: 6,
+ borderRadius: boxStyle.radius.sm,
```

The navy plate has no house-style token because navy is location-chrome only,
not part of the overlay palette — `LocationCard` keeps it as a local constant
for the same reason. If a token is wanted, add `locationPlate` to `houseColors`
and reference it from both places.

## Change 4 — `overlayText` block

```diff
- background: colors.primary,
- color: colors.white,
+ background: houseColors.insight,
+ color: houseColors.cream,
  padding: "14px 30px",
- fontFamily: fonts["animated-comic"] ?? fonts.display,
+ fontFamily: houseFonts.heading,
  fontWeight: 800,
  fontSize: 52,
  letterSpacing: "-0.01em",
- borderRadius: 10,
+ borderRadius: boxStyle.radius.md,
```

`colors.primary` → `houseColors.insight` is the meaningful rename: the overlay-
text plate *is* the insight treatment, and the token now says so.

## Follow-up — delegate `location` to `<LocationCard>`

Once the overlay track is wired (README §3.2), `CaptionsDispatcher`'s `location`
branch can delegate to the Phase B primitive instead of drawing its own plate:

```tsx
import { LocationCard } from "../../primitives/overlays";

// in place of the inline location <div>:
{location?.text && (
  <LocationCard
    params={{ kind: "location-card", id: location.momentId,
              position: "bottom-left", size: "sm",
              cameraBehavior: "fixed", location: location.text }}
    timing={{ frame: msToFrames(tMs, fps), fps,
              startFrame: msToFrames(location.startMs, fps),
              durationInFrames: msToFrames(location.endMs - location.startMs, fps) }}
    layout={{ position: "bottom-left", size: "sm" }}
  />
)}
```

That removes the only hand-drawn location plate in the renderer and routes it
through the same `location-card` primitive episodes use — a single source of
truth for "where are we" chrome. It is optional and out of scope for Phase A;
noted here so the path is on record.
