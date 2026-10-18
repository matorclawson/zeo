---
design: pomar-seat-delivery-contract-v4
project: zero-employee
genre: design
created: 2026-10-16
updated: 2026-10-16
status: OPEN
supersedes_design: pomar-seat-delivery-contract-v3
---

# A nonce-bearing tool effect with exclusive pilot input

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT owner amendment, no pilot activation.

sow: zeo-rt#671, continuing670/669/665/668. Council zc-rt669-pomar-v1v2-v1
agrees v1 and the v2 intent, requires C1 and C2 in the owner's source SOW
before implementation, and recommends C3/C4. This amendment adopts all four;
every v1 incarnation/custody/framing/unknown/idempotency gate remains in force.
Pomar and pomar-cc own implementation after the ProfRod incident; Runtime
reviews. The cancelled reseat remains cancelled.

QUESTION:
Does this exact pilot receipt close C1-C4 while leaving the adapters, installed
producer coverage and operational receiving to the owners' separate review?

APPROACHES:
- name: Prove one tool effect with a fresh nonce and controlled input paths
  evidence: A screen echo or mail reply cannot distinguish submitted text from
    execution, and a concurrent mail waker can cause the observed action.
  tradeoff: Requires an independent observer and exclusive pilot input attribution;
    unknown coverage yields NOT_PROVED. Recommended.
- name: Time an echo while leaving other wakers unaccounted for
  evidence: Cannot attribute an action to the adapter or exclude replay.
  tradeoff: Rejected as delivery proof.

NOT DECIDING HERE:
No live wake disablement, pilot start, service/profile/session mutation, raw
keystroke route, paid authority, new credential or installed producer claim.

The pilot message contains a fresh cryptographically generated 128-bit nonce,
never reused, and requests one bounded reversible tool action whose observable effect contains that nonce. The selected
example is `zmsg send <independent-observer> --id pilot-<nonce> --body <nonce>`,
with the required SOW reference and exactly agreed sender/receiver authority.
Alternatively the reviewed owner SOW can name a workspace-owned file effect containing that same nonce;
it must explicitly choose one before the run. An independent observer records
the actual durable message/file effect, operation ID, body hash, exact seat
incarnation, SOW and nonce. Quoted message text, screen echo, inferred work,
mere STORED/SUBMITTED receipt or the target's assertion is not a tool receipt.

The window is the entire 60-second idle pre-window through the independent receipt.
For this seat and window, the operational owner must first qualify disabling
or coalescing every other wake path, including Claude zmsg wake hooks and the
Codex queued-message service. No mail is sent to the seat during the window other than the pilot message.
The receipt enumerates the PTY/API input clients and input sources able to
reach that exact incarnation; the tested adapter is the only client able to reach the incarnation. Any other
client able to reach it, including an attached but quiet operator client, makes
the result NOT_PROVED(input_coverage_unknown or other_input_observed).
If other input is observed or complete input-path coverage is unavailable,
the result is NOT_PROVED. This requirement authorizes no change by this draft;
the source/operational SOW must obtain its own reviewed owner binding.

At send time qualified `pomar seat status` must prove exact-incarnation ALIVE
and IDLE with complete required coverage for the preceding 60 seconds, no open
foreground tool, background call or pending self-wake. Partial, stale, unknown
or busy input is NOT_IDLE_CASE, excluded from the idle timing claim. It must
not be recast as a successful or failed idle run.

The 120-second interval begins at the owner's DURABLY_STORED observation and
ends at the independent tool-effect receipt, on one named monotonic clock
basis and host/boot incarnation. A cross-host variant must independently bind
both clocks to one reference and show at most 1-second skew; otherwise timing
is UNKNOWN. Wall timestamps alone do not prove elapsed time after clock jumps.
Success requires the latency upper bound, including clock/skew uncertainty, to
be at most 120 seconds. An unproved threshold is timing UNKNOWN.
The receipt records both endpoints, latency, clock evidence and all prior
operation/body/incarnation/SOW bindings. No input by another seat is permitted.

Failure taxonomy is explicit: NOT_PROVED(timeout, nonce_missing_or_wrong,
other_input_observed, input_coverage_unknown, identity_or_incarnation_mismatch,
clock_unknown), plus NOT_IDLE_CASE. An uncertain send retains its same durable
operation and cannot mint another nonce/operation as a retry. A later pilot is
a new separately approved run, preserving this original result. Success proves
only this exact adapter/incarnation/controlled idle case, not general wake,
read, task completion, a busy case or operational fleet adoption.


Council zc-rt670-pomar-v3-v1 agrees v3 shape, requiring P2-1 and recommending
P3-1 through P3-4; this immutable amendment adopts every item before the owner
source SOW. The generic unsigned exact-image premerge design remains queued
AFTER ProfRod release (Architect142634Z). A later explicitly unparked one-off
preflight ruling, cited as144114Z-af6898 by its owner, is a separate scoped
receiving/execution question and grants no pilot/wake/session or generic class
adoption through this contract. No implementation or live effect occurs here.
