---
sow: tmux-seat-identity-runtime
n: 2
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `FINDING`

# SOW-02: Master and Sparring restoration readiness

## Operator question and verdict

The Operator asks whether Master and Sparring can now return after the outage recovery,
recalling that unreliable tmux startup motivated the Emdash work. The outage-recovery closeout
only completed preservation, publication, integration and resource reconciliation. It did not
complete this charter or establish reliable runtime-managed seat startup.

The verified answer is: account profiles and terminal slots are available, but the runtime-owned
launch/activation/recovery path is not implemented. A manual bridge bootstrap has not been
attempted or graded in this session. No Master or Sparring was launched by this readiness check.

## Direct evidence

- Runtime main is 9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7. Its
  `docs/terminal-adoption.md:3-5` defines the package as read-only, outside lifecycle and
  organization state; `:62-65` explicitly states there is no CLI or coordinator wiring.
  Searching production cmd/internal/src for terminal-package integration and credential/activation
  types found no terminal launch or activation integration. Existing managed lifecycle drivers are
  separate; their existence does not wire this terminal slice into seat restoration.
- `python3 ~/.local/bin/zeo-tmux-seats.py check` exited 0. It verified master as matorclawson,
  sparring as profrod-sparring and principal as profrod-principal through GitHub API and SSH.
  Steward remains disabled. This verifies configured profiles, not inherited agent credentials,
  provider authentication, repository permission, organizational authority or commit attribution.
- Read-only discovery selected socket `/private/tmp/tmux-501/default`, then queried that exact
  socket. In session zeoruntime/team, pane %56 is labelled master and runs zsh, and pane %57 is
  labelled sparring and runs zsh. Both report the zero-employee main checkout. Pane %58 reports
  codex and the org checkout. Labels and process names are observations, not seat admission.
- `~/.local/bin/zeo-tmux-seats.py:405-414` creates idle shells and labels a pane before executing
  login zsh. It provides no child activation receipt. Existing-session provisioning still refuses
  retry instead of reconciling partial state.
- `~/.zshrc:82-83` loads the bridge and a process-local author environment helper. The helper
  maps each enabled account to author/committer identity, but no running child's inherited
  environment was inspected in this check. `.tmux.conf:16-21` still carries global session-name
  hooks and the historical two-account status display.
- Relay resolution returned no Master instance and only an old unrelated DuckTyper Sparring
  record. It supplies no current ZEO Runtime Master/Sparring address. No historical registry
  occupancy was released or silently replaced.

## Remaining acceptance, unchanged from the original charter

SOW-01 still governs the full program. The missing operational sequence must resolve the explicit
project/seat/actor/workspace/profile mapping, bind it before child startup, obtain a child-bound
activation receipt, and verify provider plus Git/API/SSH/HTTPS/authorship facts separately from
organizational authority. Runtime-owned topology needs durable intent and deterministic recovery.
The real acceptance is two correctly bound, reachable agents with durable handovers and safe
reconnect/restart behavior. A green terminal planning package is insufficient evidence for that
outcome. This finding does not cut the charter, authorize retiring the bridge, or claim an app
console exists.

No terminal input, process signal, provider launch, credential mutation or shared configuration
change occurred. The bridge check made read-only account/authentication probes; no secrets were
printed or filed. The next implementer must use the merged TMUX-ID-A package and existing lifecycle
objects, rather than rebuilding either from the Emdash summary.

All decisions and ruling requests this session are filed in the SOW chain: yes.
