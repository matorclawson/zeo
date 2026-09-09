# Hosted render qualification failures

Created 2026-09-09. Status: FINDING.

hosted-today-light-v1.png is an original NSHostingView cached render of production
views at application 1650ad8. The material sidebar is omitted by this instrument.
The visible Day/Week label wraps; that production layout defect was corrected.

The v2 renderer did not compile: accessibilityReduceTransparency is a read-only
SwiftUI environment key. The subsequent render command incorrectly ran the stale
v1 binary. Therefore hosted-today-light-v2.png is INVALID as v2/current-code proof.
It is preserved as failure evidence, not offered as a corrected render.

Build instrument v2 refuses an existing, version-specific output binary. Renderer
v3 uses only the supported native window activation path. Build and execution are
sequentially gated. No desktop capture, lock bypass or original screenshot is
claimed by any of these hosted render attempts.
