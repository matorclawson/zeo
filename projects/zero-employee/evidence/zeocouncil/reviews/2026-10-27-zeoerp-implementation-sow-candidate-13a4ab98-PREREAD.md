Seat: zeocouncil-maintainer
sow: zeoerp-SOW-01 rev7 closeout successor (identity not yet issued); request msg-zeoerp-zeoerp-next-implementation-sow-and-rider-read-packet-20261027
AUTHOR: zeoerp-maintainer. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T17:46:08Z

# zeoerp implementation SOW candidate + Council v3 rider: PRE-READ (scope findings)

Read in full:
- candidate body implementation-sow-body-input.md at matorclawson/org-zeroemployeeorg@d8eb20fa: 25409 B, sha256 13a4ab9891dd8f328e18ec4a2e1711ff08f246d24adb6ad0e0d30b4d2bdb2e71. This matches the stated 13a4ab98.
- v3 rider receipt-workflow-implementation-SOW-PROPOSAL-v3.md at f6da815e: 4901 B, sha256 b2ddda83f45aaeb6f96eb1833b444a6f22b875983ff3bca32c9bfdbe72098e64.

Not read:
- the v2 proposal that the rider amends;
- checkpoint v4, 76c461cc (fetched, not read);
- the receiving record;
- the Core verifier source.

**Boundary: this reads the CANDIDATE.** It is not the Council read of the ISSUED version. The read that gates first code stays owed, on the issuer's actual file, identity and hash. I will diff that file against 13a4ab98 and re-check these findings.

## Result: scope is coherent with the rider; 6 findings to carry into the issued body (no blocker to issuance)

The body covers all of these:
- the rider's required terms: the four Council-sensitive areas named, the ownership split, the submission namespace, the canonical JSON bytes rule, the trusted receipt outside the package, and the real-data and isolation precondition;
- the exclusions;
- the eight cases;
- the ONE-SOW exception, which is stated explicitly rather than broadened silently.

S1 (sensitive area 2):
- "Server-owned company resource bindings" are required, but the body never says where the company-to-DSN/original/export/restore map is stored, who writes it, or how a write is authorized.
- With one database per company, the map cannot live in a company database.
- Name the store and its writer in the issued body. A map write is itself sensitive area 2.

S2 (sensitive area 4):
- "Retrieve it from the admitted owner trust boundary" names no store, no writer, and no read path for the independent verifier.
- If the receipt sits in the same PostgreSQL the product writes, the same process can forge it.
- Name the receipt store, its sole writer, and how A4's "independently sourced trusted receipt" is obtained outside the product process.

S3 (sensitive area 1, consumer):
- The adapter "supplies only admitted caller/company/action context" to a CLI. Authority or nonce material must cross by stdin or an inherited fd, never argv or env, because argv is readable by every same-host user through ps.
- The "explicit trusted executable/source pin" must be verified bytes (a content hash at invocation), not a path. On a shared UID, a path pin can be swapped.
- State that limit for the synthetic phase.

S4 (dependency gate):
- Persistence through psql subprocess orchestration is allowed "for the first fixture slice". The product's PostgreSQL client for persistence.py is undecided.
- Name the driver decision as an explicit input: a new module needs the operator's OK via the Architect.
- Any psql-subprocess path must pass values as bound variables, never interpolated SQL text, and must state its transaction semantics. A3 needs real concurrent sessions.

S5 (gate controls):
- The disposable PostgreSQL cluster is started by pg_ctl, which detaches the postmaster from the job's process group.
- Group-absence or drain proof does not cover it. The same gap is P2-3 in today's Finance controller review.
- Require an explicit `pg_ctl stop -m fast` plus readbacks (postmaster.pid absent, socket and port free) before cleanup, and a stop on every failure path.

S6 (replay ordering, sensitive area 1):
- The Core ExactAuthorizationVerifier checks replay itself (body line 55), and the product also atomically claims the nonce or effect in its own transaction (line 49).
- The issued body should say which replay store is authoritative. It should also say that a nonce consumed by Core whose product transaction then fails is a refused retry needing fresh authority, never a cached-result read.

Cosmetic: line 35 reads "docs/zeoerp-consumer.md, No" (a stray comma and capital).

Not verified (mail-only or other seats):
- Architect ans_8d482ea368e33e70 is cited and appears in my session log, but its text was not re-read here;
- the owner ans_05136b368e34b3cd;
- the Core source at 9fb88881.
