---
name: Fix consent panel layout
overview: Fix the clipped consent buttons by moving the action row out of the narrow text column, swap the button colors so green means accept and red means decline, and turn the panel into a properly contained mobile bottom sheet.
todos:
  - id: layout-fix
    content: Move the consent actions into a full-width block and replace size=lg padding so no button clips
    status: completed
  - id: color-swap
    content: Make Accept green and Decline red, keeping identical prominence, and align the newsletter buttons
    status: completed
  - id: mobile-sheet
    content: Convert the panel to a flush mobile bottom sheet with height containment and safe-area padding
    status: completed
  - id: tests-verify
    content: Update and extend the consent tests, then run make verify and check the responsive widths
    status: completed
isProject: false
---

nothing here

## Why the button is cut off

In [src/components/CookieConsent.tsx](src/components/CookieConsent.tsx) both consent buttons use `size="lg"`, which the variant table in [src/components/ui/button.tsx](src/components/ui/button.tsx) defines as `h-12 rounded-xl px-8 text-base`. Combined with `whitespace-nowrap` in the base class, each button has a min-content width of roughly 184px and cannot shrink.

They live inside the text column beside the illustration:

```175:191:src/components/CookieConsent.tsx
            className="index-card pointer-events-auto relative w-full max-w-lg overflow-hidden rounded-[6px] border border-foreground/15 shadow-elevated focus:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2"
```

At the `sm` breakpoint that column is only about 300px wide (512px card, minus 28px/48px padding, minus the 112px image and 24px gap), so the pair needs ~380px and `overflow-hidden` clips the second button. The newsletter step's row is borderline for the same reason.

## 1. Move the actions to a full-width block

- Restructure the consent step so the illustration and copy remain the `sm:flex-row` row, and the button row plus the "Privacy choices" footnote become full-width siblings beneath it inside a `flex flex-col gap-5` wrapper. The buttons then get the card's full content width instead of the leftover column.
- Replace `size="lg"` on all panel buttons with the default size plus explicit `h-12 px-4 text-sm`, and add `min-w-0 basis-0 grow` so they share width and can shrink. Keep both consent buttons in the same row element and give them identical sizing classes, since the test asserts equal prominence.
- Apply the same treatment to the newsletter row ("Send me the newsletter" and "Skip and continue") and the "Close" button.

## 2. Intuitive colors

- Accept analytics becomes `variant="teal"` (`bg-secondary`, Chalkboard Green).
- Decline analytics becomes the default variant (`bg-primary`, Sweater Red).
- Both stay solid with identical geometry, so neither choice is the quiet one and the consent stays valid.
- Within this panel the rule becomes: green for affirmative, red only for declining analytics, outline for neutral. So the newsletter submit moves to green and "Close" becomes `variant="outline"`.

## 3. Mobile bottom sheet and containment

- Wrapper: drop mobile padding so the sheet is flush, keeping insets only from `sm` up, for example `fixed inset-x-0 bottom-0 z-50 flex justify-center sm:justify-end sm:p-6`.
- Panel: full width with rounded top corners on mobile (`rounded-t-2xl rounded-b-none`), reverting to `sm:max-w-lg sm:rounded-[6px]`.
- Height: make the panel `flex flex-col` with `max-h-[85dvh]` (and a `sm:max-h-[calc(100dvh-3rem)]` ceiling), keep `overflow-hidden` for the corner radius and the top rule bar, and move `overflow-y-auto` onto the padded content so long copy scrolls instead of overflowing short viewports.
- Add bottom safe-area padding on the card, mirroring the existing convention in [src/components/FloatingDock.tsx](src/components/FloatingDock.tsx): `bottom-[calc(1rem+env(safe-area-inset-bottom))]`.
- Ensure stacked buttons stay full width with 48px touch targets. While the sheet is open on mobile it will sit over the floating dock, which is acceptable because the sheet is non-modal and dismissible.

## 4. Tests

Update [src/components/CookieConsent.test.tsx](src/components/CookieConsent.test.tsx), where the prominence test currently asserts the old colors:

```117:118:src/components/CookieConsent.test.tsx
    expect(accept.className).toMatch(/\bbg-primary\b/);
    expect(decline.className).toMatch(/\bbg-secondary\b/);
```

- Swap those two assertions so accept is `bg-secondary` and decline is `bg-primary`, keeping the existing `sizingClasses` equality and shared-parent checks.
- Add a regression guard that neither consent button carries `px-8`, since that padding plus `whitespace-nowrap` is what caused the clipping.
- Add a check that the panel is scroll-contained (a `max-h-` constraint with `overflow-y-auto` content), noting that jsdom cannot measure real layout.

## 5. Verification

- Run `make verify` with Node 22 (`export PATH="$HOME/.nvm/versions/node/v22.23.1/bin:$PATH"`), since the content-collections step fails on the default Node 18.
- Visually confirm at 360px, 390px, 768px, and 1440px that both buttons are fully visible and nothing bleeds past the card, that the sheet scrolls rather than overflowing a short viewport, and that the reduced-motion path still opens and records a choice.
- No change to consent behaviour, so the strict opt-in gating and the copy in [src/pages/Privacy.tsx](src/pages/Privacy.tsx) and [ANALYTICS.md](ANALYTICS.md) stay as they are.