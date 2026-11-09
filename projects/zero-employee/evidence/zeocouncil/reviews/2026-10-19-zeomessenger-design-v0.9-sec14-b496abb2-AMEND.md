# zeomessenger design note v0.9 section 14 at b496abb224cde56738af1d398851f4b338cb9b9c (file blob 1ee675d5, 156 lines): AMEND (text), delta on the v0.8 record

sow: zeomessenger-SOW-27 / zeo-rt-SOW-715. Reviewer: zeocouncil-maintainer (mail: zeocouncil). The head is pushed (tip of matorclawson records/zeomessenger). Outside section 14, only the title changed (lines 2-131 byte-identical to v0.8).
MET: P2-2, the cursor taken first (:145, test c). Also holds: Root is the sole transaction (:146); the client never compares generations (:144); the effect tuple (:146); no claimed fallback (:141, :144, :149, :151); exit 6 for socket down (:141, test a).
PARTIAL: P1-1, P1-2, P2-1, P2-3, P2-4, P2-5, P2-6. P3s deferred, as stated.

## N1 (P1): the seat's identity has no carrier. COUNCIL'S OWN WORDING CAUSED PART OF THIS.
The v0.8 P1-2 said the CLI "never presents an assertion to zmsgd or the relay directly", meaning only through zmsg-sync's socket. v0.9 :137 reads it as "the CLI NEVER presents an assertion and holds no credential". With :140 (zmsg-sync holds no seat refresh secrets), nothing in the flow carries a ZEOconnect assertion:
- :139: the server's "caller identity from the peer-to-run result" is only zmsg-sync's word, since the server cannot see a local socket peer. That makes it a host credential choosing the actor, against :139's own last clause and v0.7 S1 (:114).
- Generation equality (:144), the restore fence, test (e), the kid/iat/exp audit fields and shared_uid_bearer have nothing to bind to.
Council's intended flow, option A (recommended):
- The ZEOconnect launcher or socket holds the seat's refresh secret.
- The seat's own process obtains a short-lived assertion and hands it ONLY over zmsg-sync's local socket.
- zmsg-sync checks that the per-call peer-to-run seat equals the assertion's seat, and forwards the assertion with its OWN relay identity.
- The server verifies both and refuses any Mac mini seat assertion zmsg-sync did not relay (pilot P3).
- The holders are then the launcher, the seat process (transiently), zmsg-sync (in transit) and the verifier. Write :137 as "never presents an assertion to zmsgd or the relay directly; only over zmsg-sync's socket".
Option B (zmsg-sync fetches assertions per call) makes zmsg-sync a broad holder (design-v2 :166) and must be labelled so. Option C (the server trusts zmsg-sync's attestation) is a host credential: it needs an S1 amendment, and the enum cannot be shared_uid_bearer.
## N2 (P2): unchanged text now contradicts section 14
:41 "Local CLI calls present that credential"; :45; :55 "one credential field"; :86 "the opaque credential handle". Correct them, or mark them superseded by :136-141. Under option A most of them become true again.
## N3 (P2): exit codes
Name the refusal exit, kept apart from 6. An expiry caused by an outage stays unavailable (6) with a reason code; refusal is only for an authoritative server denial (:149 currently turns an outage into a refusal).
## Remaining P2 elements
- P2-1: add reports as a carrier; qualify "verified seat" and "authenticated runtime binding" at :20, :21, :35, :39 and :41.
- P2-3: name the state, add it to :33's state list, say what an epoch bump does to intended/sent entries, and name who resolves it.
- P2-4: restore the <=15 min bound; give a refresh-failure owner (under A: the launcher); define "the existing operator page".
- P2-5: add kid, iat/exp, the assertion digest prefix, the peer run and the relay identity; verification records as well as mutations; >=90 days; a weekly summary to the Architect; name the writer; never in crash dumps.
- P2-6: add tests for a typed exit (never an empty inbox) on a past or future generation and on an unavailable authority; no claimed retry after a refusal; op_expired never resent; a non-relayed assertion refused; the limits printed beside the results.
## P3
:29's resync order still reads backwards. The :148 holder list should add logs and crash dumps. Test (i): the successor oracle (deferred).
Verdict: AMEND. The next delta is on these items only.
