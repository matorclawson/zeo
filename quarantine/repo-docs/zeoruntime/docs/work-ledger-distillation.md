# Work-ledger learning records

`ledger.distill` appends one attributed learning to an existing work lane. The
managed peer must have that lane's explicit `distill` admission, current session,
binding and held ownership. Humans, provider text and a source locator do not
supply this authority. Runtime attribution and dates come from the existing
fenced ledger writer.

The command contains `kind`, `lesson` and `sources`. Kinds use the existing
learnings vocabulary: `craft`, `gotcha`, `doctrine-candidate`. The lesson is
nonempty and at most 4096 bytes. One to 128 unique sources are required; each
contains the full ledger `scope` and exact content `digest`. Command size remains
bounded by the existing ledger request limit.

Every source must resolve in the same organization's record repository to a
retained `CLOSEOUT` record with no unresolved questions. A charter, finding,
message, `HANDOVER`, missing record or foreign organization cannot stand in for
closed work. A learning describes those exact historical closeout snapshots;
later reopening a work item does not erase its earlier learning or change replay.
Cross-lane references are allowed within the organization. Validation reads
source records internally and returns no source body; explicit document reads
still use the normal disclosure audit.

The record has kind `learning`, frontmatter genre `learnings`, and the canonical
diary body fields `date`, `stream`, `kind`, `lesson`, `ground`. The runtime derives
the date, stream and digest-based ground, while structured source references in
frontmatter retain full scope. The existing corpus linter validates the learning
shape. A doctrine candidate is data, not authority to edit or promote doctrine.

Learning records share the global event sequence, previous-record link, durable
intent and Git compare-and-swap commit with other ledger writes. They do not
increment the SOW revision or replace its prose. The next SOW revision retains
its separate SOW predecessor. Exact retry, restart and a fresh offline clone use
the original operation identity and receipt. Changed content under the same
operation is refused.

Source validation runs both before append and during complete-history reads,
including records outside the requested page. The existing bounded reference
graph follows cross-lane sources and checks existence, ordering and closeout
status. An incomplete or corrupt referenced history refuses the whole read.
Exceeding the traversal bound refuses rather than returning truncated success.

This verb is one part of #719. Scheduled distillation work packages, learning
selection for bounded boot reads, doctrine promotion and the outbound/inbound
mirror remain separate requirements. Source qualification does not activate a
live ledger charter or confer production publication authority.
