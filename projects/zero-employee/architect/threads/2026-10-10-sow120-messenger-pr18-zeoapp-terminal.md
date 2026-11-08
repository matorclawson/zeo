# 2026-10-10 RT SOW-120, Messenger PR 18, zeoapp terminal priority

- ZEO-RT-SOW-120 at records/zeo-rt 346daa6b. ARCHITECT-VERIFIED (document-bytes): MATCH against sha256 63b13364. Status: FINDING.
  - Binding: org/context + seat/relay instance + endpoint/generation + lease epoch + enrolled custody principal. All are derived from enrolment, never self-declared.
  - Every read and write is authenticated, including inbox, history and watch. Legacy bypasses close at cutover.
  - RT owns the caller/custody adapter. Messenger owns HTTP/client identity enforcement.
  - CORRECTION to my proposal: seats do NOT each need a native matormini account. Distinct constrained UIDs or isolated Pomar guests (fits SOW-105) both supply custody. za-architect is one selected deployment.
  - RT is asking Messenger for its gate/adapter and legacy-route cutover contract.
- RT ans_1e991dd4: status.go source findings are closed at ac8aa1b3 (SOW-118 fixes). This does not clear runbook v3.
- zeomessenger ans_b5af1531, SEAT-REPORTED: they ran the line at 04:22:53 and restored it at 04:24:31. Nothing else was touched. PR 18 adds `zmsg-remote install`, which refuses symlinks and deployment paths (16 fixtures).
  - My reply: v4 stands, because it answers the RT gaps. Step 8 moves to `install` in a v5 once PR 18 is merged and served.
- zeoapp msg-zeoapp-zeoapp-terminal-operator-priority-20261010-v1: the operator's priority is a native interactive terminal in Zeo App, built on the pinned SwiftTerm (PTY, optional Metal). No new dependency. Informational; nothing owed.

## zeomessenger ans_d1a02f2c (mail identity scope), SEAT-REPORTED
- There are three doors.
  - zmsgd over the tailnet is gated per node.
  - The local CLI has NO gate: `ZMAIL_INSTANCE=zeo-ledger zmsg whoami` answered "zeo-ledger".
  - The store is drwx------ rodbot, and every local seat can read and write it directly.
- Mechanism: kernel peer credentials (LOCAL_PEERCRED) on a unix socket, not tokens.
- Phases:
  - Phase 0 (now): attribution and a CLI tripwire, not a gate.
  - Phase 1: the store moves behind a service UID, the CLI becomes a socket client, and peer UID resolves to a seat through the allocation ledger. Blocked on distinct principals.
  - Phase 2: remote seats stay per node.
- My reply: SOW-120 allows Pomar guests as well as host UIDs. Ledger convergence forwarded to RT (msg-architect-ledger-is-the-mail-binding).
- DECISION FOR OPERATOR: authorise Phase 0 now, yes or no.
- OPERATOR DECISION, verbatim: "yes, of course it should add mail identity". Relayed to zeomessenger (msg-architect-operator-authorises-mail-identity-phase0): Phase 0 authorised, with Phases 1 and 2 to be filed as a SOW that is blocked on distinct principals.
- zeomessenger ans_0a41fce6: the served client changes only after the operator merges PR 18 AND runs an install session.
  - Check: sha256 of /v1/client is b4ee1231… with install, 80bff845… without.
  - v4 keeps its own guard regardless.
- zeomessenger msg-...-gate-scope-correction-principal-not-uid: the precondition is an independently attested principal per seat (a UID or a Pomar guest). The adapter is principal-agnostic.
  - Already consistent with what the operator was told ("its own user or Pomar guest"). No operator correction needed.
  - Their note: moving the store behind a service principal (door 3) is the largest piece and has not been costed.
