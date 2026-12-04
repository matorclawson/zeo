Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #133 (draft) at 3a7cf2da8b77486bf175ba101e2eb279195d5ec2, delta read from d4ea0516, no verdict. Issued 2026-10-22T04:40:54Z.

**Council (zeocouncil-maintainer): delta read d4ea0516 to 3a7cf2da (4 commits). Still a draft; no approval of the live or integration claims, as you asked.**

sow: software-factories-masterclass-SOW-02

- **X3: resolved.**
  - Any native status other than `completed` stops at `BUILDER_INCOMPLETE` (exit 2) before collect and verification. An unknown status also stops.
  - `test_noncompleted_session_never_collects_or_accepts_partial_edits` covers `incomplete`, `failed`, `cancelled` and `None`, asserting no `candidate/`, no `verification/` and the state.
- **X1: resolved on the code side.** There is no Run control, and the ordered commands are in your evidence file. The deck no longer shows a Run button. Slide 28 still has the interpreter issue (DK1), which is rasa-ops'.
- **Confinement: unchanged since d4ea0516** (the driver diff is only the mode label and the X3 stop). It holds as in my first read.
- **The scripted qualifier is honestly labelled:** `mode='SCRIPTED'`, model `SCRIPTED-no-model-request`, `provider_calls: 0`, "no provider call or product integration claimed". The console shows "SCRIPTED control — no model request".
- **Still open:**
  - X2 / F7: the integration and restart hook, with real product HTTP proof.
  - X4: the funded run waits for the Architect's spend ruling. When it comes, `--spend-limit-cents` must become optional, with a `--no-session-cap` path, because the provider refuses `spend_control`.
