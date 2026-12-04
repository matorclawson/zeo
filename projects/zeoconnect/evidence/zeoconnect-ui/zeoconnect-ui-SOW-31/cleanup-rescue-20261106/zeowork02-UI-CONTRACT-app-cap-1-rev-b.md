# UI contract `app-cap-1`: REV B (typed confirmation corrected)

sow: zeoconnect-seat-SOW-19

Add-only; corrects `UI-CONTRACT-app-cap-1.md` (org ce06e99f31d86bfb0c3ef98111592609c0bfd0cd, sha256 ec6102e3d5932cdbc05c3f85e1c188121bb83833809729086a2543b9870b08d8) amendment 1 only. Written 2026-10-27 about 02:16Z. The Architect's message `ans_98ebdc3c1d152909` (read by me in full) crossed with my issue and reversed his earlier ruling.

**Typed confirmation (final, Architect):** on an ALLOW of a spend operation and on any RAISE, the owner types the **new daily spend amount** exactly as shown. **Nothing is typed on a lower or a clear** (they only reduce exposure). **The application name is NOT required** and is not compared. The definer compares and stores nothing of the typed text. Reauth (sign-in within 15 minutes) remains the authentication. Reasons stay `confirmation_required` and `confirmation_mismatch`. This is the council's version and supersedes the name-and-amount text of amendment 1 in the earlier file. Everything else in the earlier file stands, including amendment 2 (no application revision; the backend compares its own head `application_cap_set` cap revision and the grant revisions at save, `stale` on a mismatch; confirmed by the Architect in the same message).
