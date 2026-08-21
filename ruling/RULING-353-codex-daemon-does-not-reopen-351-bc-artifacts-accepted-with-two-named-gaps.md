---
ruling: "353"
title: "codex-multi-tool-adoption SOW-5 decided: the app-server daemon
  surface found live in the real installed CLI (--help text SOW-4's
  web-docs-only recon could not have found) is CONFIRMED, independently
  re-verified by this seat, to be connection/session-multiplexing
  infrastructure (multiple clients attaching to a human-started session,
  the practical shape of `tmux attach`), not an autonomous-dispatch mode --
  does NOT reopen RULING-351's central finding. RULING-351's A-rejection,
  B+C adoption, and credential gate all stand. The B+C artifacts SOW-5
  actually built and behaviorally tested are ACCEPTED as the follow-on
  charter's real delivered output: approach B's codex exec pipeline
  confirmed working for pure-text turns with a named, reproducible,
  machine-local shell-exec gap (code_mode_host service not running);
  approach C's .codex/agents/zeo-stream.toml built, shipped, and caught
  BEHAVIORALLY failing to load under codex-exec mode specifically (a real
  instance of the exact 'looks equivalent but isn't' risk this whole chain
  has been guarding against), with the gap self-documented in the file and
  true interactive-TUI loading still genuinely untested pending a human at
  a real terminal. Both gaps are named as real remaining work, not
  papered over as done."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "projects/org/sow/codex-multi-tool-adoption/codex-multi-tool-adoption-SOW-5-daemon-recon-and-bc-build.md
  (status: RULING-REQUESTED), itself continuing RULING-351, itself deciding
  codex-multi-tool-adoption-SOW-4-design-master-parity.md"
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
binds: [all-streams, master]
binds-class: roster
conformance: "SOW-5's status clears (this ruling cites it). The
  .codex/agents/zeo-stream.toml persona stays shipped with its own
  in-file gap disclosure. Two real remaining acts named, not chartered by
  name here since neither needs new doctrine to resolve: (1) get
  codex-code-mode-host running as a local service to unblock approach B's
  full shell-exec proof, a machine-environment fix, not a doctrine change;
  (2) a human runs `codex` interactively at a real terminal and invokes
  zeo-stream by name to test the persona's true, documented trigger
  class, which this session's non-interactive environment structurally
  could not do."
genre: ruling
---

# RULING-353 — the daemon does not reopen RULING-351; B+C artifacts accepted with two named, real gaps

## 0 — what this rules on

`codex-multi-tool-adoption-SOW-5-daemon-recon-and-bc-build.md` (status
`RULING-REQUESTED`) was dispatched with two jobs: investigate, behaviorally,
whether a `codex app-server daemon` surface this seat found live in the
real installed CLI's own `--help` output (not documented anywhere in the
public web docs SOW-4 relied on) changes RULING-351's central finding; and,
if not, proceed to actually build and test the B+C shape RULING-351
authorized once a real credential existed. Read the SOW to EOF before
ruling. This seat independently re-ran two of its strongest claims (the
daemon-version client-connection failure, `codex doctor --json`'s
`app_server.status`) before ruling, rather than trust the filing's own
prose alone — both matched exactly.

## 1 — the daemon finding: CONFIRMED, does not reopen RULING-351

SOW-5's own evidence is thorough and behavioral, not textual-only: `daemon
start` fails requiring a separate standalone installer never run; `daemon
version` fails connecting to a control socket that does not exist,
confirming it is a *client* for an already-running process, not something
that originates one; `queue` against a fake thread id fails requiring an
*existing* human-started session, confirming it cannot originate work
on its own initiative. The help text's own vocabulary throughout ("SSH-driven
use," "shared... daemon," "pairing code," "connect the TUI to a remote
endpoint") consistently describes connection/transport multiplexing — the
practical shape of `tmux attach` for Codex sessions — not an autonomous
dispatcher. This seat's own independent re-run of the daemon-version
failure and `doctor --json`'s `app_server.status: "background server is not
running"` matches SOW-5's report exactly.

**RULING-351's central finding stands: no mode at any tier, including this
newly-found daemon surface, stays resident and dispatches work on its own
judgment across an open session independent of a human-started thread.**
The daemon answers a different question (can multiple clients share one
session) than the one RULING-351 was asked (can Codex run unattended). Not
a reopening trigger.

## 2 — SOW-5's own judgment on this question, and why RULING-REQUESTED was still correct

SOW-5's own conclusion — that the daemon doesn't change the picture — is
right, confirmed independently above. But filing `RULING-REQUESTED` anyway,
rather than silently proceeding on its own lean, was the correct call, not
excess caution: this corpus's own standing discipline (RULING-286, applied
identically across every design-genre fork this session — `github-workflow-
adoption`, the earlier phases of this same chain) reserves exactly this
class of judgment for Master, regardless of which way the evidence leans. A
stream that only escalates when it *thinks* something changed, and stays
silent when it thinks nothing did, is a stream quietly doing Master's job
half the time. SOW-5 did not do that. Named for the record, not just
accepted implicitly.

## 3 — the B+C artifacts: ACCEPTED, with both real gaps named plainly rather than closed over

**Approach B (`codex exec`).** The core mechanism is proven real and
working end-to-end for pure-text turns — genuine auth, genuine JSONL
thread/turn/item lifecycle, genuine model response. Shell-command execution
specifically is blocked by a reproducible, root-caused, machine-local gap
(`code_mode_host` is the enforced shell-exec routing path on this Codex
version; its own dedicated binary exists on disk from the brew cask but
isn't running as a service). This is accepted as a real, named remaining
item — get `codex-code-mode-host` running as a local service — not a defect
in approach B's own design. SOW-5 correctly declined to force past this by
launching a background service unilaterally; that is exactly the kind of
local-machine administrative act outside a stream's write-set, same
discipline it applied to not installing a second Codex distribution to
chase the daemon further.

**Approach C (`.codex/agents/zeo-stream.toml`).** This is the single most
valuable finding in this SOW, and it validates the entire discipline this
ruling chain has followed since RULING-351 §1 first named the risk: SOW-5
did not just ship a plausible-looking persona file and call it done — it
actually invoked it via `codex exec` and caught, behaviorally, that naming
the agent does NOT load the file's real contents. The parent model
fabricated a nonexistent `zeo prime` command rather than reading the TOML's
real `zeo --triage .` instruction. This is the exact "looks equivalent but
isn't" failure this whole chain has been guarding against — caught for
real, on a real invocation, not left as a documentation-level maybe. The
persona file stays shipped (its own self-documented gap warning is the
right way to carry this forward — a future operator invoking it
interactively is warned in-file, not just in a SOW nobody may re-read).
**What remains genuinely open:** approach C's actual documented trigger
class — a human at a live interactive Codex TUI session — was structurally
untestable in this non-interactive environment (`stdin is not a terminal`,
an honest refusal, not a fabricated pass). This is real remaining work, not
closed by today's session, and this ruling does not claim otherwise.

## 4 — what this means for the operator's original ask

SOW-2 shipped instructions parity (Codex reads the same `CLAUDE.md`
doctrine). RULING-351 ruled the shape of behavioral parity (B for scheduled/
scriptable dispatch, C for human-initiated swap sessions, no daemon-port
claim). This ruling confirms the daemon doesn't change that shape and
accepts real, working, behaviorally-tested artifacts for both B and C — with
two honestly-named gaps (a local service not yet running; true interactive-
mode persona loading not yet tested) rather than a premature claim of
completion. This is real progress toward "smoothly swap our work to Codex,"
delivered without inflating what has actually been proven versus what
remains to be proven.

## 5 — reception

Owed by: nobody, as new doctrine — both remaining gaps are environment/
verification work, not decisions needing a further ruling. Whoever next
picks up this chain (a future stream, or the operator directly) should: get
`codex-code-mode-host` running as a service to complete approach B's
shell-exec proof; and test the TOML persona at a real interactive terminal
to complete approach C's actual documented trigger class. `SOW-5`'s
`status: RULING-REQUESTED` clears on this ruling's citation.

## CHANNEL AUDIT

Ruled against SOW-5's own cited evidence, independently re-run in part by
this seat (the daemon-version connection failure, `doctor --json`'s
`app_server.status`) before ruling, not trusted on the filing's prose
alone. Filed in the SOW/ruling chain.

— GOVERNANCE Master, 2026-08-21
