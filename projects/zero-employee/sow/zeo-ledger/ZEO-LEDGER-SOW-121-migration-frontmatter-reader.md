---
sow: zeo-ledger
n: 121
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-120-architect-holds-matorclawson-amendment-r5.md
requested_by: "the operator, 2026-10-10: 'don't forget that you handle all the mem- repos and we need to migrate everything to them and have a new architecture there'; and his answer the same day: write our own frontmatter reader rather than add gopkg.in/yaml.v3"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder-frontmatter
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 7174fdba
last_head_work_repo: 19d1241d
open_findings:
  - "DECIDED, the operator's: no YAML dependency; the Recorder and the importer use zeorecorder's own strict frontmatter reader"
  - "SHIPPED for review: zeorecorder PR 3, the reader, stacked on PR 2"
  - "DECIDED: recorder-intake DESIGN-16, the frontmatter subset and refusals, and the Recorder never answers 3xx; DESIGN-15 marked SUPERSEDED"
  - "FINDING: 11 legacy headers repeat a key, 6 in org-zeroemployeeorg and 5 in org-profrod; the importer lists them, never picks a value"
  - "FINDING: some legacy headers carry commit prefixes as plain values such as 853600e0, which YAML reads as floats; the importer keeps the stored bytes, and memory/v2 writers quote"
next_three_acts:
  - "operator: merge zeorecorder PR 2, then PR 3"
  - "ZEO-LEDGER: the importer's dry run on org-rasahq, with its per-org report"
  - "ZEO-LEDGER: the Recorder's submit path, using the reader, then the live rasahq pilot"
ledger:
  - claim: frontmatter-reader
    state: SHIPPED
    commit: zeorecorder@19d1241d
    gate: make verify
    check: "make verify in zeorecorder-frontmatter: gofmt, go vet, go test -race over the module, all ok; internal/frontmatter tests cover every accepted form, every refusal with its line, the 64 KiB boundary and JSON encodability"
  - claim: legacy-corpus-differential
    state: FINDING
    commit: this-commit
    check: "evidence/zeo-ledger/recorder-intake-DESIGN-16/fm-corpus-v1.out: every .md on origin/main of org-rasahq d641daf1, org-zeroemployeeorg b8d54998 and org-profrod b05d3c47; 7,111 headers; 7,100 give the same values as yq v4.53.3 after numeric normalisation; 11 refused, all duplicate keys; yq refuses none of ours that we accept"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's merges of zeorecorder PR 2 and PR 3 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-121: back on the migration, and the frontmatter reader

## 1. Where the migration stands

**The plan is unchanged:** org-memory DESIGN-01, adopted in SOW-101.

**Done:**
- the four private repositories exist: `mem-zeroemployeeorg`, `mem-rasahq`, `mem-profrodai` and `mem-ducktyperai`;
- the Recorder App is installed on exactly those four;
- the pilot write is proven: `RECORDER.md` in `mem-rasahq`, commit `73449fc2`, read back by its blob sha;
- server part 1, with identity, grants and blobs, is zeorecorder PR 2.

**Not done, in order:**
1. **The submit path:** frontmatter, checks, IDs and the commit into the mem- repository.
2. **The importer's dry run** on org-rasahq, then the live pilot.
3. **Dry runs** for org-zeroemployeeorg, org-profrod and ducktyper-ai.
4. **The catalog, then the switch.**

**The submit path and the importer both read frontmatter.** That was the gate on step 1 and step 2.

## 2. The operator's choice: no YAML dependency

**Asked on 2026-10-10,** with `gopkg.in/yaml.v3` as the alternative, the operator chose a reader of our own.

**First, the legacy corpus was measured** (`fm-features-v1.pl`). A one-line-only subset would have refused:
- about 300 headers with block scalars;
- about 1,500 with values over several lines;
- 187 JSON-shaped headers in org-profrod.

**So the reader covers those forms,** and refuses anchors, aliases, tags, complex keys, duplicate keys and tab
indentation. DESIGN-16 states the subset as contract.

## 3. Verification

**Behaviour:** `make verify` is green.

**Ground:** every markdown header on the three legacy repositories' `main` was compared, value for value, with `yq`.
`yq` is a host tool used as a comparison, never a dependency.

| Repo | Headers | Same values | Refused |
|---|---|---|---|
| org-rasahq | 842 | 842 | 0 |
| org-zeroemployeeorg | 5,288 | 5,282 | 6 |
| org-profrod | 981 | 976 | 5 |

**All 11 refusals are real duplicate keys,** which `yq` silently resolves to the last value. **60 headers differed
only in number spelling,** such as `18` against `18.0`.

**The scanner** (`devscan-main.go.txt`) is a development tool, kept as evidence and not committed to zeorecorder.

## 4. For the importer

- **A refused legacy header is not a refused document.** The bytes import as they are, with the header listed for a
  human, never picked.
- **A plain commit prefix may read as a number,** for example `853600e0`. The stored bytes stay authoritative.
