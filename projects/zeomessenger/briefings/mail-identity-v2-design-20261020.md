sow: ZEOMESSENGER-SOW-26

# Mail identity v2: principal plus current assignment, enforced by the service (design for review, 2026-10-20)

Status: DESIGN, nothing built. Supersedes the "phases A/B/C" note (mail-identity/v1 draft, 2026-10-11) where they differ. Origin: the external adviser's direction of 2026-10-20 ("a UID identifies an account, not a current actor"), the Architect's 2026-10-11 requirement, the operator's seats-in-own-users ruling.

## 1. What is wrong today (measured, bin/zmsg lines 421-423)

The seat is whatever the caller says: `ZMAIL_INSTANCE`, else the tmux session name. The local path has no check; every seat runs as the same macOS user (uid 501) and can read and write the whole store. A receipt records the asserted seat. `generation` in `whoami` is read from the registry but never validated on an operation by anything the caller cannot edit. Remote seats are bound only by tailnet node (a host, not a seat).

## 2. Two checks, both made by the service

| Check | Establishes | Mechanism |
|---|---|---|
| Principal | WHO is connecting | Local: the peer uid of a unix-socket connection (kernel-reported, not caller-supplied), one macOS user per seat. Remote: a Connect-issued, short-lived token naming the principal (C23), checked against the node. |
| Assignment | WHICH seat and generation that principal may exercise NOW | A server-side binding table: principal -> (seat, generation, state). The service validates the generation on EVERY mutating operation and on reads. |

Names, tmux sessions and `ZMAIL_INSTANCE` may select a view or label a banner. They never authorise.

## 3. Replacement and fencing

Replacing a holder = one transaction on the binding table: close the old binding (state `fenced`, generation g) and open the new one (generation g+1). From that commit: every operation carrying g is refused with typed `assignment_fenced` (send, reply, ack, read, changes), including one already in flight that has not yet written (the write checks the generation inside the same store transaction). The predecessor keeps its OS account; it simply holds a fenced binding. Same UID reused by a new actor = a new binding with a new generation and a new token; the old token dies with its binding. Outstanding requests stay in the seat's mailbox (obligations belong to the seat, not the holder; see the `pending` view, PR 68).

## 4. Where it is enforced (no unrestricted side door)

1. `zmsgd` and the future SQLite service: the only writers of mail state once the store is private to a service user (`za-messenger`). Seats get no write access to the store.
2. `zmsg` (CLI) becomes a client of the service socket; it keeps working for read-only commands from files only until cutover.
3. Delegated human access (SOW-33) is a client of the same checks and is NOT enabled until 1 and the binding table are in. A delegation check must not sit beside an open alternative route.

## 5. Separate users without manual work

The operator must not create accounts by hand per seat. The isolated principal comes from the supported Runtime/Pomar isolation mechanism (question for Runtime below). Messenger consumes the result: a principal id and, locally, a uid/socket path; it does not create macOS users.

## 6. Deliverable ladder (each step has its own acceptance test)

| Step | Delivers | Acceptance |
|---|---|---|
| I1 | Binding table (registry-backed, SQLite later) and generation validation in zmsgd, shadow-tested | A request with a stale generation is refused `assignment_fenced`, also when the replacement lands mid-request; a replay of the old token after replacement is refused |
| I2 | Unix-socket peer-credential identity for local seats on one isolated test principal | A second test user cannot read, send, ack or reply as the first; `doctor` shows UNBOUND seats |
| I3 | Remote seats: Connect token checked against node and binding | Cross-seat refusal over the tailnet; revoked predecessor refused |
| I4 | Store private to `za-messenger`; CLI as a client | A seat user cannot open the store files (EPERM) yet every verb works |
| I5 | Enable the delegated human routes (SOW-33) | Server binds principal, action and conversation; no route without the check |

## 7. Open questions (owner)

- Runtime/Pomar: what is the supported way to give each seat an isolated principal (macOS user or equivalent) without a manual operator step? Who creates and retires it, and where is the principal id recorded?
- Registry owner (ZEO-RT): will the registry hold the binding table, or does Messenger own it (the store-v2 SQLite)? Recommendation: Messenger owns it in its own database (sole writer of mail state), fed by Runtime assignment events.
- Zeoconnect: token shape for non-local seats (C23): subject, audience, expiry, binding id; Messenger needs a verification key pin like the delegation case.
- Ledger: the receipt line must carry principal and generation, not only the seat; same chain, new fields (a cutover note to Ledger, never a rewrite).

## 8. What this does not change

`acknowledged` keeps its historical meaning (read, never accepted). The `pending` view and `changes` feed work with the binding table once it exists; until then their seat comes from the caller and they are gates for honest callers only, as stated in their PRs.

## 9. Answers received (2026-10-20 12:37Z)

- **Zeoconnect (zeoconnect-seat-SOW-17):** Connect issues NO token to a non-local seat today and no SOW or contract assigns one; the owner model for a seat or service subject (who enrols, revokes, rotates) is open with the Architect and Runtime/Root (zeo-rt-SOW-740). A seat token would be a NEW token type that can reuse the same signer, kid-and-digest pinning, short expiry and per-action current check (as in contract/browser-delegation-v1.md); the claims for subject, audience `messenger` and binding id or generation would have to be specified and reviewed on their side. **Consequence: step I3 is blocked on the seat owner model (zeo-rt-SOW-740) and a Connect SOW; I1 and I2 do not depend on it.**
- **Ledger:** append `principal` and `generation` as new trailing keys, never reorder or rename existing ones; a line without them is pre-v2 and stays valid; the first line with the new keys links to the prior head by the existing rule; a single cutover note (or a note filed on records/zeo-ledger naming the first v2 line and its previous-head hash) marks the start; no rewrite. Ledger asks to receive the cutover note when I1 lands. Positions are a proposal to check against the live reader (zeo-rt owns the reader).
- **Still open:** the Runtime/Pomar isolated-principal mechanism (question 1) and who owns the binding table (question 2).
