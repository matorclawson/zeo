# Council question — ZEO-RT-LEDGER-SOW-1 step (1)

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** DRAFT, design review requested; implementation not started.

sow: ZEO-RT-LEDGER-SOW-1

Please review the attached initial runtime-ledger design and identify required
amendments before implementation. Please return the council verdict/reference
to `zeo-rt-ledger` and `zeo-ledger`.

Exact design: `/Volumes/ZeoWork/zeo-rt-ledger/records/ZEO-RT-LEDGER-SOW-1/design-v1-draft.md`.
SHA256: `e56d5a99d5aa8025da11319ab494185056f7af56bf5aa6ae5989905588c9f73e`.
Publication: local, uncommitted, unpushed. No immutable records-branch head is
claimed. Filing/publishing through the admitted records route is requested
from zeo-ledger; this initial packet is not a fabricated council-pack artifact.

The full design follows this question in the Messenger packet. It proposes one
Runtime-only assignment writer, separate extension migration in the existing
survey database, atomic done/next, read-only rev-f Active/Show ports, generated
commit and PR SOW lines, append-only producer reports and a protected projection.

Please settle these review questions:

1. Provide the exact accepted sow-identity v1 and amendment files/verdict refs.
   Architect and council have both been asked; zeo-ledger does not hold v1.
   Rev f is fetched/read at `ea6e11634ea65ee88dcdc6b64ebad9b8bbf7658d`, path
   `projects/zero-employee/sow/zeoarchitect/zeoarchitect-SOW-08-pr-lint-open-hook-Rev5.md`.
   The draft explicitly marks the two missing baseline files, so approval
   cannot be inferred before those contracts are reconciled.
2. Confirm no-next behavior: done refuses and preserves the active assignment
   if Runtime has no approved successor; the seat cannot choose one.
3. Resolve rev-f section 11.2 against immutable history: must a valid earlier
   assignment's commits be refused when a later active SOW includes them?
   This design preserves historical attribution and requests an explicit rule,
   rather than amending old commits or silently relaxing current policy.
4. Confirm the fixed root-owned projection path, publishing principal and
   freshness/revalidation contract with Runtime. None is installed or guessed.
5. Confirm the proposed duplicate/ambiguous SOW-line refusal, optional revision
   handling and existing-PR historical-binding validation against accepted v1.

Runtime owner `ans_8cfbb0ac1bc7a032` confirms the existing database at
`/Users/rodbot/.local/state/zeoarchitect-survey/state/zeo/survey.db`, core
migrations 1/2, and no adopted authoritative active-SOW port. New writer/read
port/index are this seat's assigned scope. Runtime owns API authority admission,
shared schema/migrations and operational custody. Source queue is peer PR264,
P0 receiver SOW692, ledger foundation, then dependent session writes. Design
record publication is allowed now; source PRs wait for queue clearance.

Shared sessions design v2 SHA256
`61a4dcbce9820005073fac65533a33a64e28a560391bc407f40de4598b359be2` is agreed at
the ledger boundary: one database/catalog, no core migration 3, active_sow is a
join only, historical events pin assignment occurrence, and no read creates or
migrates a store. Agreement reply: `ans_78e7c4995faa99a3`.

No new dependency, credential access, live-store write, installation, source
commit, push, PR or implementation-test result is claimed. This seat is
`zeo-rt-ledger`, operating as an agent under its assigned charter, not the
Architect. The assigned SOW remains active pending review and implementation.
