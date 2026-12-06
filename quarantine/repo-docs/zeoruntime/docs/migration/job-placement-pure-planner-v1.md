# Pure job-placement planner

Created: 2026-10-13. Workplan: Runtime SOW392/397. Source preparation only.

`internal/jobplacement.Select` ranks supplied resource snapshots and returns a
candidate or named host findings. It performs no provider call, reservation,
SSH, process launch, filesystem write or installed CLI change. A candidate is
not admission; the runner provider must atomically recheck the actual claim,
generation, isolation and window policy before starting an attempt.

Development hosts are preferred over operations fallback, with exact free/total
resource ratios and deterministic host IDs. CPU, memory and scratch must all
fit. Native, retained and external demand must be included; incomplete or stale
capacity is refused. Isolation registration and clock quality must be explicit.

Operations fallback requires a fresh authenticated owner/generation policy and
explicit fallback permission. An expanded protected interval refuses placement;
the next expanded start shortens the proposed runner stop deadline. The runner
must actually enforce that deadline and reap the attempt: this planner does not
implement termination, clock synchronization, policy signatures or UID custody.
One occupied shared operations runner is refused, preserving the Council's
per-attempt UID or single-Mat-attempt constraint without serializing development.

No actual runner identity, remote submission interface or signed result is
adopted by this package. The proposed plain-SSH first slice still needs explicit
reconciliation with the Council's existing isolation requirement. Provider
claims, start/abandon fencing, journal, log/artifact return and CPU settlement
remain separate work. The existing `zeo capacity` provider-quota command is
unchanged. PR249's reviewed schema compatibility change merged as
`c3ad3b869d293818307974e8b75a8c8c83299fa3`; this scheduler slice now uses that
main as its qualification base. Source merge does not admit a runner or
install this CLI.

The successor refuses operations fallback with `protected_window_overlap`
when the full requested timeout cannot fit before the expanded window.
It never plans a partial execution solely to fill spare operations capacity.

## Cross-host forecast and seat movement

`SelectForecast` uses the canonical phase forecast's bounded interval and
claim model. The input binds a request digest and each absolute phase estimate
to its host and observation incarnation. Ordinary job candidates rank by
estimated finish, then host ID, with development and operations fallback
handled before ranking. The sum includes transfer, setup, execution, drain,
return and uncertainty. The whole request timeout still has to fit its
protected windows, deadline and evidence validity. The candidate returns its
estimated finish separately from that hard bound and preserves the generation
identities for owner revalidation. Missing forecasts for compatible
development hosts cannot establish operations fallback room.

`seat_move` is accepted on this forecast entry point with an explicitly
registered target and owner-bound source/target overlap. The existing
immediate selector, generic phase forecast, backfill and phase-contract
adapter retain their interfaces and do not accept actor moves through an
ordinary job kind. A move uses owner-projected seat session headroom and
conservative residual capacity across the whole horizon. Its CPU, memory and
storage request covers the target peak while retained source demand remains
charged. Logical demand that shares a physical volume is added before
comparison. Residual disk on requested physical volumes ranks first, then
residual CPU, residual memory, explicit owner move preference and host ID.
An exact target can never fall back to another host.

This is a pure choice over owner inputs. The receiving owner still binds
request content, reserves, quotas, placement policy, the overlap and exact
reservation generations, and verifies the current snapshot before acting.
There is no seat movement, provider retry policy, new authority or live
capacity change in this increment.
