# #719 next implementation: SOW-native work records

Re-read authoritative issue719 comment5745116008 (snapshot retained beside this
file). Do not count contextledger integrity as work-ledger completion. Source
preparation is allowed; actual SOW charter still follows SOW01 SHIPPED and SOW02
underway, so no live org-repository charter/write or actor activation now.

Use existing authoring.RenderSOW/ValidateSOW and corpus.LintBytes with SchemaRev17.
Do not build a second YAML/SOW status schema. Record identity must preserve stream,
SOW n and frontmatter rev; filenames must still pass canonical SOW naming checks.
Content-addressed record directories can retain a canonical SOW basename, with
record-kind/sequence/hash in runtime-managed ancestry, so content identity does
not require weakening sow-lint's filename/n rules. Decide and test lineage before
installing this in a real org repo. Preserve existing doctrine B2 and requested_by,
ledger keystone check/evidence rules; caller text cannot substitute those proofs.

First implement isolated trusted runtime record store with an explicit admitted
org-root/work-repo/issue-set/seat binding, append-only exact bytes and predecessor
hash, single ordered cross-process commit, no in-place source-record edits.
Derived indexes must rebuild from files; operation intents/receipts must reconcile
lost replies. Separate received human mirror events from authoritative seat acts.
Use existing organization binding/ownership admission for authenticated seats;
never accept authority from a seat name, caller-supplied root or unrestricted
extra-frontmatter map. No operator device becomes a ledger author implicitly.

Then fixed socket verbs and lane/blocked/rulings/since/chain/project queries;
refusal codes fixed, cross-lane reads explicitly journaled. A concurrent two-seat
real-process fixture must produce two ordered records and no overwrites/conflicts.
Qualify complete open->work->ask->rule->ship->close flow with exact evidence and
freshness, and an offline reader with mirror disabled. No source-only fixture can
establish runtime operation or independent reviewer authority.

Subsequent mirror must use hash-bound immutable intent, exact identity, independent
readback and no repeated POST after ambiguity. No model text or inbound GitHub
comment is an instruction. Distillation retains raw->closeout->learning->doctrine
pointers and must keep boot queries bounded while raw storage grows; bounded
per-session contextledger v1 inventory is not that unbounded raw-store design.
