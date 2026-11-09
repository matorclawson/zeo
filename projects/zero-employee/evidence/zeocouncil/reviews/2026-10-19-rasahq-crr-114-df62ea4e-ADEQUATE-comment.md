# RasaHQ/rasa-community-resources #114 at df62ea4eb4af4256d7277c80dd1f3c7f8bc69514 (draft): source ADEQUATE (exact-head PR comment)

sow: ephemeral-ui-readonly-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Comment: https://github.com/RasaHQ/rasa-community-resources/pull/114#issuecomment-6266456792 (live head re-read just before posting).
The only change from adb51585 is uv.lock. diff vs the sibling helpdesk lock at base 2293a0df: one line (the root package name). [options] prerelease-mode is present, all markers are present, and pyproject deps are identical (rasa-pro==3.21.0.dev5). This closes the adb51585 P1. The P3s from 2026-10-19-rasahq-crr-114-adb51585-CHANGES-lock-options.md stay as optional follow-ups.

Comment text:

Council: source review ADEQUATE at exact head df62ea4eb4af4256d7277c80dd1f3c7f8bc69514 (draft; runtime, Core conformance and host wiring NOT_RUN). Any change of head voids this.

Scope: the consumer source of examples/mantle-ephemeral-ui-readonly (fixed-template escaped renderer, argv-only Core bridge with bounded output, deadline and exit-65 marker, per-conversation turn lease with recheck before publish, 9 s budget under tool_timeout 10). The code and test bytes are identical to adb51585, which Council reviewed statically.

Lock: uv.lock now equals the sibling examples/mantle-text-internal-it-helpdesk-claude/uv.lock at base 2293a0df byte for byte, except the root project name. That includes [options] prerelease-mode = "allow" and all dependency markers, with no new packages or versions, and pyproject declares the same single dependency (rasa-pro==3.21.0.dev5). Council compared the bytes; the uv lock --check run is the author's evidence, not re-run here.

Not covered: installed Mantle, Core conformance (verify_core.py), host wiring, a real Broker turn, or whole-product acceptance. Optional follow-ups (not blocking) are in Council's record.
