# Actual preparation dependency closure

Code source basef6e00bf3 and staged candidate tree (not a committed head).
Existing consumers inspected:
- internal/corpus/command.go RunWithVersion: Load(root), canonical marker,
  target Load and CurrentRev/GovernanceFindings.
- internal/corpus/frontmatter.go Files/Load/ParseFrontmatter: all Markdown,
  original parser/body/Raw/error; no guessed evidence-path skip.
- internal/corpus/relations.go GradeCorpus/relationIndex/StreamIndex/gradeReceipts:
  all frontmatter/stems, complete stream chains, asking/later receipts, resolves/
  binds/project and ambiguity metadata.
- internal/corpus/lint.go: selected bodies/ledger/claim/working/schema fields,
  canonical revision and original grandfather policy/directory predicates.
- internal/orggovernance/briefs.go: global numeric brief identity, original
  collision registry/disposition regular-file predicates.
- internal/orggovernance/gate.go: original exact base/head range, deletion/rename
  refusal and integration-base debt (not candidate HEAD debt).
- internal/orggovernance/preflight.go and credentials.go: full-root strict input
  and original full credential scan stay unchanged; no preparation success
  substitutes for them.

This first conservative mode requires every original Markdown body to establish
the global relation metadata. It can omit an unconsumed non-Markdown binary
from corpus data, but cannot yet certify missing protected Markdown irrelevant.
Missing consumed originals refuse unread rather than fetch/copy/quarantine.
There is no synthetic metadata, candidate omission policy or installed proof.
Future omission needs owner-admitted original metadata/body/checker binding;
credential coverage remains a distinct publication requirement.

Expected worker-only preparation: install/receive exact tree archive+patch,
run installed pinned gofmt on changed Go paths, retain original bytes/delta,
freeze a new committed head through required hooks and produce new hashes.
Then go test -race ./internal/corpus ./internal/orggovernance,
make verify-publish RELEASE_BASE=f6e00bf3f42c39c638893198dd8ae874feb46e35,
and make verify in the admitted owner venue. No Matormini execution,
unsupported App profile, direct push or transferred receipt.

RT561 source correction: recursive original ls-tree now includes -t tree
entries. Explicit empty original directories are retained independently of
leaf ancestry, with exact040000 mode/OID directory_objects. Empty numeric
brief entries still refuse; an empty grandfather target/sow predicate is
retained. Two private original-tree fixture regressions added. No candidate
Go format/execution or publication has occurred.
