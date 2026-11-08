# SOW schema reference, "schema Rev 17", as enforced and as written

Created 2026-11-07 · Last-updated 2026-11-07 · Status ACTIVE · Read-only research for the Architect, for an external council building a registry.

**Sources, in order of authority.** Where code and prose disagree, the code is what runs. Every disagreement is listed in section 11.

1. **Enforcement code.** zeoruntime at `532d43af01252fa9640147c6edf7cd8fa2d43f9e`, Go module `github.com/zeroemployeeorg/zero-employee`. The local clone's HEAD was `68086e95`, which is 532d43af plus a council patch. `git diff 532d43af -- internal/corpus internal/authoring internal/corpusmutation` was empty. The binary used for the behaviour checks was built from `git archive 532d43af` with `GOPROXY=off GOFLAGS=-mod=mod`; it needed nothing from the network.
2. **Doctrine.** `rodriveracom/org-zeroemployeeorg` at main `6f118c749047e320c6ba003cafa2ba473c395728` (committed 2026-11-05T06:14:08Z). Blob SHAs were checked against `gh api …/contents`:
   - `claude-md/CLAUDE.md` is `30100f8a`. The root `CLAUDE.md` is a symlink to it.
   - `claude-md/CHANGELOG.md` is `a928d534`.
   - `authoring/sow-authoring-SKILL.md` is `0bb89f3d`.
   - Rulings: RULING-052 `24480144`, 059 `f31b9395`, 075 `0b4f6ea8`, 093 `9c664b2e`, 096 `ea3f4b8b`, 099 `0b4e61f4`, 202 `d610f85c`, 214 `76a9c6e5`, 268 `832c9b8a`, 280 `a3cac5d2`, 321 `72ff7dc9`, 325 `5796f13c`. All are under root `ruling/`, which is org scope.

**Citation conventions.**
- `frontmatter.go:N`, `lint.go:N` and `relations.go:N` mean `internal/corpus/…`. `sow.go`, `cli.go`, `mint.go` and `draft.go` mean `internal/authoring/…`. `migrate.go` and `promote.go` mean `internal/corpusmutation/…`.
- `CLAUDE.md:N` is a line of `claude-md/CLAUDE.md`. `SKILL:N` is a line of `authoring/sow-authoring-SKILL.md`.
- "Unknown" means not determinable from these sources.

---

## 0. Which revision is "current", and why it says 17

- **Where the code reads the revision.** The current revision comes from `claude-md/CLAUDE.md`, never from the root file. The code takes the first `(Rev N` on a line containing `DOC-DATE`, and otherwise the first `(Rev N` anywhere in the file (`lint.go:52-76`; root discovery is `frontmatter.go:102-124`).
  - On main, `CLAUDE.md:3` reads `<!-- DOC-DATE: 2026-08-02 · LAST-REVIEWED: 2026-08-02 · (Rev 17) · …`, so the current revision is **17**.
- **The supported range.** `const SchemaRev = 17` and `const MaxSchemaRev = 18` are at `sow.go:25-28`.
  - Writers refuse to run unless the discovered revision is between 17 and 18 (`sow.go:30-36`). Writers stamp the discovered revision, not the constant (`sow.go:323`).
  - The write-side schema accepts only `schema_rev` 17 or 18 (`sow.go:366`).
  - The linter turns any `schema_rev` above the discovered revision into an ERROR (`lint.go:251-252`). So today a file declaring `schema_rev: 18` fails `zeo doctor` with `schema-ahead`; this was verified with the 532d43af binary. In practice 18 is reserved for the day `CLAUDE.md:3` is bumped.
- **The Rev 18 text already in the doctrine.** The header says Rev 17, but the body has exactly two paragraphs labelled Rev 18:
  - `CLAUDE.md:124` "PASTE-RELAY PHYSICS RETIRED (Rev 18)", in §2;
  - `CLAUDE.md:145` "§EXPLICIT-PATHSPEC (Rev 18, paid by c591b46)", in §2.
- **The schema sections themselves are Rev 17 or earlier.** §5, §13, §14 and §15 contain no Rev 18 text.
  - `claude-md/CHANGELOG.md` is titled "Rev 1–17" (line 1) and has no Rev 18 entry, although `CHANGELOG.md:5` and `CLAUDE.md:12` both say that "Rev 18 appends HERE".
  - `CLAUDE.md:128` says the retired paste-relay rules are "preserved in claude-md/CHANGELOG.md (Rev 13-17)". The changelog holds only one-line summaries of them (for example `CHANGELOG.md:35`, `:100`), not the rules themselves.
  - Snapshot files exist only up to `claude-md/CLAUDE-Rev14.md`. There are no Rev 15, 16 or 17 snapshots.
- **The skill's own revision header.** The skill declares "Teaches CLAUDE.md Rev 17" (`SKILL:13`), which is the string `GovernanceFindings` greps for (`command.go:691-713`). Elsewhere the skill body still says "this skill teaches Rev 11, so `schema_rev: 11`" (`SKILL:76`), "(Rev 13)" (`SKILL:278`), and uses `schema_rev: 11` in its example (`SKILL:34`).

## 1. File naming rule and directory layout

### 1.1 Layout

- **Doctrine.** RULING-099 line 30 lists `projects/<project>/sow/<stream>/` as the SOW home, with root `ruling/` as org scope and `projects/<project>/ruling/` as project scope (RULING-099 line 38).
- **Corpus root.** The root is the nearest ancestor that contains `claude-md/CLAUDE.md` (`frontmatter.go:102-124`).
- **What the walker reads.** It takes every `*.md` under the path given. It skips `.git` and symlinks (`frontmatter.go:316-345`).
- **Project.** `ProjectOf(path)` takes the segment before the first `sow` that follows a `projects` segment (`frontmatter.go:126-147`).
- **Stream.** `StreamOf(path)` takes the segment after the last `sow` that has at least two segments after it, upper-cased (`frontmatter.go:153-176`).
- **What counts as a SOW.** Genre is decided in this order (`frontmatter.go:177-196`):
  1. explicit `genre:`;
  2. otherwise a filename matching `^RULING-\d{3}-` is a ruling;
  3. otherwise any path segment `learnings` makes it a learning;
  4. otherwise any path segment `ruling` makes it a relay;
  5. **otherwise `sow`.**

  So the linter grades any schema-shaped `.md` outside `ruling/` and `learnings/` as a SOW, wherever it sits.
- **A schema-shaped header** has at least one of these keys: `sow n status rev schema_rev lifecycle ledger genre ruling created supersedes` (`frontmatter.go:286-293`). A header with none of them is SKIP plus WARN `preschema-block` (`lint.go:100-104`).
- **Writers.** `zeo sow new` always writes to `projects/<project>/sow/<stream>/`, unless the working directory already names a `…/<p>/sow/<s>` path (`sow.go:163-215`).
  - Project and stream must match `^[A-Za-z0-9][A-Za-z0-9_-]*$` (`sow.go:39`).
  - A path that contains a symlink is refused (`sow.go:131-162`).
- **Declared identity wins over the directory.** A directory belongs to stream S if any file in it declares `sow: S`, or, when no file declares anything, if the directory is named S (`sow.go:740-782`, `relations.go:301-356`). Stream-id comparison there is case-sensitive.

### 1.2 Filename

| Checker | Pattern | Where |
|---|---|---|
| Linter (`zeo lint`, `--commit-check`) | `(?i)^(.+)-SOW-(\d+)-(.+)\.md$`; group 1 is the stream, 2 the number, 3 the slug | `frontmatter.go:149`, used at `lint.go:213-239` |
| Write side (`zeo doctor`, `sow new/set`) | `(?i)-SOW-([0-9]+)(?:-\|\.)`, plus the basename must start with `lower(sow)+"-sow-"` | `sow.go:45`, `sow.go:440-450` |
| Generated name | `fmt.Sprintf("%s-SOW-%02d-%s.md", stream, n, slug)`: stream case as given, number zero-padded to two digits, slug in kebab case of at most 5 words and 48 characters, with any trailing `rev…` token stripped | `sow.go:117-127`, `sow.go:43`, `sow.go:103-116` |
| `--promote` rename target | `CanonicalName(sowID, n, SlugFrom(name))` | `promote.go:217-226` |

What the linter checks on the filename (`lint.go:213-239`):
- **Non-canonical name.** A non-matching name is only HINT `hint-noncanonical-name`.
- **Checks that need both a canonical name and a declared `n:`:**
  - `n:` must equal the number in the filename, compared as integers, so `01` equals `1` (ERROR `n-mismatch`);
  - the slug must not end in `-Rev\d+`, which is case-sensitive, so `-rev-c` passes (ERROR `n-revsuffix`);
  - `sow:` must equal the filename stream, ignoring case (ERROR `n-stream`).
- **Stream case is otherwise free.** Case is not policed beyond those checks; `ZEOAPP-SOW-…` and `zeoapp-SOW-…` both pass in the same directory.
- **Doctrine on the name.** "Filename `<STREAM>-SOW-<NN>-<slug>.md` … NO `-RevN` suffix" (`SKILL:284`; `CLAUDE.md:609`). Contrast `CLAUDE.md:241-243`, which still teaches `SEAM-01-Rev-1.md → Rev-2.md` (see section 11).

## 2. Every frontmatter field

**How to read the table.**
- **Required (authoring)** means `validateSchema` refuses the file (`sow.go:351-389`). It runs in `zeo sow new|draft|set|add|remove`, `zeo mint sow --words`, `zeo intake promote`, `zeo scaffold` and `zeo doctor`.
- **Lint** means `zeo lint` / `zeo --commit-check` (`lint.go:139-281`, `relations.go`).
- **Severity.** Several lint findings are WARN in normal mode and ERROR under `--commit-check` (`lint.go:45-50`). This is written "W/E".
- **Since schema_rev.** The code is not era-aware: no check is keyed on the `schema_rev` value except the stale and ahead comparison. "Since" is therefore taken from doctrine, or written "n/a".

**Parser facts that apply to every field** (`frontmatter.go:27-76`):
- the file must be valid UTF-8;
- line 1 must be `---` (surrounding spaces ignored);
- the header ends at the next `---` line;
- the header is parsed with `gopkg.in/yaml.v3`;
- the header must be a single YAML mapping;
- duplicate keys are a parse error;
- a second YAML document in the header is an error;
- an empty header means "no frontmatter";
- unknown keys are kept and ignored (`frontmatter.go:307`).

A file with no frontmatter is lint SKIP (`lint.go:91-94`). A YAML error is ERROR `yaml` (`lint.go:95-99`).

### 2.1 Fields the code reads or enforces

| field | required or optional | type and allowed values | what the code checks (file:line) | what doctrine says | notes |
|---|---|---|---|---|---|
| `sow` | Required (authoring) `sow.go:352`, must be a YAML string `sow.go:357`. Lint: optional. | string, the stream id | Lint `n-stream` ERROR if ≠ filename stream (case-insensitive) `lint.go:233-235`. Declared `sow:` defines the stream directory `sow.go:740-782`, `relations.go:319-326`. Used in the citation key `sow#n` `relations.go:78-84`. | `CLAUDE.md:608` "stream id"; `SKILL:31` | `StreamIndex` compares ids case-sensitively, so `GOV-MASTER` and `gov-master` are two ids. |
| `n` | Required (authoring) `sow.go:352`; positive integer `sow.go:362-364`. Lint: WARN `n-missing` if absent and the filename is canonical `lint.go:216-219`. Doctrine: since Rev 11 `CLAUDE.md:609`. | integer ≥ 1. A quoted string such as `"01"` passes the lint (`integer()` accepts digit strings, `frontmatter.go:209-224`) but is ignored by `Identity()`, which falls back to the filename number `frontmatter.go:294-305`. | `n-nonint` ERROR, `n-mismatch` ERROR, `n-pattern-premigration` WARN (n declared but legacy filename) `lint.go:220-229`. Collision and gap checks are in §6 below. | `CLAUDE.md:609`: identity number, "the linter … asserts … that `n` is a correct fresh increment for the stream's dir". `SKILL:33,76,278` | **The fresh-increment assertion is not implemented**: no lint code compares `n` with siblings except the collision and gap checks. yaml.v3 writes the key quoted, as `"n": 34`, because `n` is a YAML 1.1 boolean token; the corpus has both forms. |
| `schema_rev` | Required (authoring) `sow.go:352`, value 17 or 18 `sow.go:366`. Lint: WARN `schema-missing` only if `n:` is declared `lint.go:240-243`. Doctrine: since Rev 11. | integer | `schema-nonint` ERROR; `schema-nocanon` WARN and status CANNOT-GRADE (counts as failure) when CLAUDE.md cannot be found; `schema-stale` WARN when below current; `schema-ahead` ERROR when above current `lint.go:244-253` | `CLAUDE.md:609` "the CLAUDE.md Rev this SOW was authored against … makes the linter era-aware … `schema_rev < current` → `STALE-SCHEMA`". `CLAUDE.md:600`. `SKILL:76` | The doctrine promises era-aware grading ("a `schema_rev: 8` SOW is graded against Rev 8's rules"); **the code has none**. Its only era gate is "has `schema_rev` or `n`" for `requested_by` (`lint.go:269`). The finding code is `schema-stale`, not the doctrine's `STALE-SCHEMA`. |
| `project` | Required (authoring) `sow.go:352,357`. Lint: ERROR if the file sits under `projects/<p>/sow/` and the field is missing or ≠ `<p>` `lint.go:254-259`; WARN `project-backfill` for flat legacy files `lint.go:260-261`. | string, equal to the parent `projects/<p>` | as left | **Not named** in CLAUDE.md §14/§15 or in the skill's frontmatter block (`SKILL:29-71`); implied by RULING-099's layout. | Code-only requirement. |
| `status` | Required (authoring) `sow.go:352,357,369-372`. Lint: optional, but validated when present. | One of `DRAFT DESIGN PROGRESS RULING-REQUESTED HELD BLOCKED SHIPPED FINDING CLOSEOUT HANDOVER SUPERSEDED VOIDED STALE` (`sow.go:47`, `lint.go:142`), or anything beginning `SUPERSEDED` (for example `SUPERSEDED-BY <file>`). Normalised to upper case, with anything after `-SEE` or `-AMENDED` cut (`frontmatter.go:225-262`, `sow.go:98-102`). YAML `false`, `0`, `[]` and `{}` count as unstated (`frontmatter.go:226-257`). | Lint `status-enum` ERROR under `projects/…/sow/`, otherwise WARN `status-enum-premigration` `lint.go:142-148`. | `CLAUDE.md:610` (enum; FINDING since Rev 9); `CLAUDE.md:254-263` (header form "DRAFT \| ACTIVE \| BLOCKED \| SUPERSEDED-BY <file> \| DONE \| STALE"); `SKILL:89-94` | `ACTIVE` and `DONE` (from §5's header form) are rejected by the code. |
| `lifecycle` | Required (authoring) `sow.go:352,357,373-375`. Lint: WARN only `lint.go:149-152`. | `DESIGN-MEMO HANDOVER SELF-CORRECTION ESCALATION DECISION-RECORD CLOSEOUT-RECORD RECON` (`sow.go:48`), upper-cased | as left. A writer that is given no lifecycle derives it from status: FINDING→DECISION-RECORD, HANDOVER→HANDOVER, CLOSEOUT→CLOSEOUT-RECORD, else DESIGN-MEMO `sow.go:290-301`. | `CLAUDE.md:611`; `CLAUDE.md:610` "FINDING … is for `lifecycle: RECON`"; `SKILL:25,96-99` | The code's default for FINDING (DECISION-RECORD) contradicts the doctrine's pairing (RECON). The two are never cross-checked. |
| `created`, `updated` | Required (authoring), each must parse as `YYYY-MM-DD` `sow.go:376-384` | YAML date or quoted string | Lint: no check, except that `created` drives the flat-file freeze rule B2 `lint.go:521-546`. `zeo sow set/add/remove` rewrites `updated` to today `sow.go:709-711`. | `CLAUDE.md:608`; §13 `CLAUDE.md:567-601`; `CLAUDE.md:254-263` | Both quoted and unquoted forms occur. |
| `genre` | Required (authoring), must equal `sow` `sow.go:352,366` | string | Lint: if absent, genre is inferred from the path and defaults to SOW `frontmatter.go:177-196`; `genre` values with no grader are SKIP plus WARN `genre-unknown` `lint.go:132-135` | Not named in CLAUDE.md. The skill mentions `genre:` only for `zeo_mirror` hard-blocks (`SKILL:227`). | **Write side and lint disagree.** A SOW without `genre` passes `--commit-check`, which is the CI gate, but fails `zeo doctor` with "required field missing: genre". Both verified with the 532d43af binary. |
| `sow_repo` | Required (authoring), string `sow.go:352,357`. Writers default it to `git remote origin` as `owner/repo`, else the literal `UNCONFIGURED` `sow.go:309-315,263-280`. | string | Lint WARN `sow-repo-placeholder` if exactly `example-org/org` `lint.go:263-265`. Doctor WARN `repository-unconfigured` if `UNCONFIGURED` `cli.go:656-660`. | `CLAUDE.md:646,655`; `SKILL:57` | No check that it names the containing repository. |
| `work_repo` | Required (authoring), string `sow.go:352,357`. Default is `repositoryIdentity($ZEO_WORK_ROOT)`, else `UNCONFIGURED` `sow.go:316-322`. | string; the literal `same-as-sow_repo` is conventional | Lint WARN `work-repo-placeholder` if it starts `example-org/` `lint.go:266-268` | `CLAUDE.md:648,655-656` "EXACTLY ONE (hard rule)"; `SKILL:59` | The one-repo rule is not mechanised; a list value would fail only the string-type check. |
| `requested_by` | Required (authoring) `sow.go:352,357`. **Writers fill it with `$ZEO_REQUESTED_BY`, else the literal `unknown`** `sow.go:302-308`, which satisfies the check. Lint: W/E `requested_by-missing` when `schema_rev` or `n` is present `lint.go:269-271`. Doctrine: RULING-325 (2026-08-20). | string; the doctrine's forms are below | **For SOWs only presence is checked.** The form checks (`<stream>#<n>`, path(reason), operator forms; ghost and ambiguous targets) run **only when the document is a ruling** (`lint.go:119-121` → `relations.go:172-205`). | Not in CLAUDE.md. `SKILL:54,78-87,279`; RULING-214 §3 (form `<stream>#<n>`); RULING-325 §5 (required). The skill says the forms are "gradeable"; for a SOW nobody grades them. | Generated defaults: `unknown - mint stub` (`mint.go:181`), `unknown - initial scaffold` (`scaffold.go:484`), `intake:<id>` (`intake.go:748`), `unknown - pre-schema prose` (`migrate.go:26,284`). |
| `done_when` | Required (authoring and lint) **when status is WORKING** (DRAFT, DESIGN, PROGRESS, RULING-REQUESTED) `sow.go:385-387`; lint W/E `working-no-done-when` `lint.go:274-277` | any non-empty scalar | presence only | RULING-202 §4 "a RUNNABLE PREDICATE … not a sentence"; `SKILL:246-251` | `BuildFrontmatter` fills an empty value with the filler `Clear acceptance criteria established` (`sow.go:330-333`); `mint` fills `REPLACE — runnable stopping predicate` (`mint.go:181`). Both pass. Free prose passes. |
| `restaufwand` | Required **when status is WORKING** `sow.go:385-387`; lint W/E `working-no-restaufwand` `lint.go:278-280` | any non-empty scalar; analytics read it as an integer `analytics.go:48` | presence only. A writer defaults it to `1` `sow.go:334-336`. | RULING-202 §3 describes it ("Each rev re-declares WHAT IS LEFT"); `SKILL:252-255` "an integer in your own unit". **No doctrine text makes it required.** | Code-only requirement. |
| `rev` | Optional everywhere in code | int, or a string of letters (`a`…`z`, `aa`…), ranked base-26 (`views.go:65-81`) | Not validated. **It is part of the collision key** `project/STREAM#n@rev` (`relations.go:449`). It orders the latest file in a stream (`views.go:82-150`) and resolves citation tips (`relations.go:93-136`). Mixed int and letter `rev`s in one `sow#n` group make it "ambiguous". | `CLAUDE.md:608` lists `rev:` among "Required frontmatter fields"; `SKILL:21,32` | Required by doctrine, optional in code. |
| `supersedes` | Optional in code | anything | Read in one place only: `integer(supersedes)` marks `project#N` as "reconciled", which downgrades an `n-collision` ERROR to WARN `n-collision-reconciled` (`relations.go:430-434,459-462`). | `CLAUDE.md:608` "prior rev (chain pointer)", required; `SKILL:53,85` "the PRIOR REVISION in THIS SAME CHAIN" | **Semantic mismatch.** Doctrine means a prior rev (for example `p` or `14`). The code treats an integer as an `n` and keys it by project, not stream, so `supersedes: 14` written on rev 15 marks project `#14` reconciled for every stream in that project. A filename or letter value is ignored. |
| `ledger` | Optional | list of mappings `{claim, state, commit, check, gate?}` | ERROR `keystone`: not a list; a row not a mapping; a `SHIPPED` or `FINDING` row (state upper-cased) with empty `commit` or empty `check`. HINT `hint-presence-check` when the check starts with `ls`, `test -f/-d`, `[ -f`, `import x`, or `python -c … import` / `tsx -e … import`. HINT `hint-missing-gate` when a check is present but `gate` is empty and the check doesn't start with `none`. Rows in any other state are not checked. (`lint.go:156-187,282-288`) | `CLAUDE.md:613-616,619-632`; `SKILL:101-137` | See §3. |
| `open_questions` | Optional (RULING-268 §1) | list of `{id, claim, status, resolved_by}` | ERROR `open-questions-shape`: not a list; a row not a mapping; a missing `id`; a duplicate `id`; `status` not `OPEN`/`RESOLVED` `lint.go:188-212`. `claim` and `resolved_by` are not checked. | RULING-268 §1; RULING-280 | See §5. |
| `resolves` | Optional (RULING-268 §1) | list of strings `<stream>#<n>#<question-id>` | W/E `resolves-shape` if not a list; for entries matching the pattern: `resolves-ghost-stream-n`, `resolves-ambiguous-stream-n`, `resolves-ghost-question-id` (W/E), and WARN `resolves-missing-landed-closure` if the target row is not RESOLVED. **Entries not matching the pattern are silently skipped** (`relations.go:250-290`). | RULING-268 §1 | |
| `resolved_by` | Optional | scalar string `kind: target[, kind: target…]`. `zeo sow set` refuses to store it as a list (`sow.go:626-630`). | Used for ruling receipts: a ruling whose `requested_by` names a SOW requires that SOW, or a later one in its chain, to carry `resolved_by: ruling: NNN`, else W/E `resolved-by-missing-citation` on **the ruling** (`relations.go:206-249`, matching at `relations.go:65-77`). The board uses it to mark questions ANSWERED (`views.go:181-…`). | `SKILL:191-195`: "GATE-VERIFIED: an unverifiable target FAILS as `resolved_by-ghost`" | **No `resolved_by-ghost` check exists in the Go code.** A `ruling: 96` target matches any ruling numbered 96 in any scope (`views.go:205-218`), and the corpus has several numbers reused across scopes, for example RULING-096. |
| `binds`, `binds-class` | Optional (a ruling field, but graded on any non-retired document) | list or comma string; `binds-class` ∈ `stream \| role \| roster` | `binds-*` W/E findings `relations.go:357-406`, applied to every non-retired document including SOWs `relations.go:163-166` | ruling doctrine | |
| `next_three_acts` | Optional in code | list of strings (`zeo sow set` enforces strings only, `sow.go:635-646`) | No lint check. Read by `--soll-ist`, `--progress` and `--restaufwand` (`analytics.go:116,133`). | RULING-075 (line 41, line 82: "mandatory on every handover"); RULING-202 §1 (SOLL); `SKILL:42,271` | The handover mandate is not mechanised. |
| `abweichung` | Optional | doctrine enum `SCOPE-CHANGED \| ESTIMATE-WRONG \| BLOCKED-EXTERNAL \| DISCOVERED-WORK` | Read by analytics only (`analytics.go`, `render.go`); no enum check | RULING-202 §2; `SKILL:256-259` | |
| `zeo_mirror` | Optional | `true` | Read only by `internal/sowmirror` | RULING-321; `SKILL:197-244` | |
| `migrated_by` | Generated | string `"<tag> · <date> · zeo <version>"` | Written by `--migrate` (`migrate.go:284`); not graded | | |
| `predecessor`, `corpus`, `legacy_name` | Generated | strings | Written by `--promote` (`promote.go:386`); **no lint check** | RULING-093 §4, §6: "a named-but-absent predecessor is a lint failure"; a `corpus:` mismatch "is a WARN"; `SKILL:43-50` | The promised checks do not exist in Go. |

### 2.2 Fields in doctrine that no code reads

None of these keys appear in any non-test file under `internal/` or `cmd/` that grades SOWs. A grep for each key turned up nothing relevant: the generic word `seat` appears elsewhere, but `views.go:428` only echoes it.

| field | doctrine | notes |
|---|---|---|
| `issue_first` | `CLAUDE.md:612` (listed under "Required frontmatter fields"); `SKILL:65,74` | |
| `sow_worktree`, `work_worktree`, `branch`, `last_host`, `last_head_sow_repo`, `last_head_work_repo` | §15 `CLAUDE.md:643-657` "required frontmatter"; `CLAUDE.md:617`; `SKILL:58-64,180` | The durability tripwire (`CLAUDE.md:657`) is not mechanised. |
| `seat` | RULING-059 (line 41-44): REQUIRED on multi-seat streams, omitted on single-seat streams; `SKILL:35,274` | Not checked; whether a stream is multi-seat is not machine-readable. |
| `incarnation`, `resume_cost`, `standdown_cause`, `standdown_ground` | RULING-075 (line 39-41, 55-70, 86-95): `standdown_cause` enum `RELIEVED \| DOD-MET \| GATE-CLOSED \| BLOCKED-EXTERNAL \| CONTEXT-DEGRADED`; "CONTEXT-DEGRADED with a zero delta FAILS" | Not implemented in Go. |
| `gate` (ledger row) | `CLAUDE.md:615` | Only drives a HINT (above). |

## 3. Ledger entry shape and the SHIPPED/FINDING rule

- **Shape.** `ledger:` is a YAML list. Each row is a mapping with `claim`, `state`, `commit`, `check` and an optional `gate` (`CLAUDE.md:613-615`; `SKILL:66-70,105-109`).
- **What the code enforces** (`lint.go:156-187`). For every row whose `state`, upper-cased, is `SHIPPED` or `FINDING`:
  - `commit` must be non-empty: ERROR `keystone … has no commit`;
  - `check` must be non-empty: ERROR `keystone … has an EMPTY check`;
  - `check: "none — <reason>"` passes silently. The doctrine says it "passes but is flagged for human verification" (`CLAUDE.md:632`), but the code produces no flag for a `none` check;
  - a presence-style check is only a HINT (`lint.go:179-181,282-288`). The doctrine says such checks are "BANNED" (`CLAUDE.md:614`);
  - a check with no `gate` is a HINT (`lint.go:182-184`).
- **What is not checked:**
  - the format of `commit`, including the repo-qualified `<repo>@<sha>` form for cross-repo commits (`CLAUDE.md:616`; `SKILL:186`);
  - whether the commit exists;
  - whether the check runs;
  - rows in any other state (the corpus uses about 80 distinct `state` values; see the survey);
  - `claim` itself, which may be empty;
  - any connection between ledger rows and the file's own `status`.
- **Where the doctrine lives.** The "one rule" is at `CLAUDE.md:619-632`, worked examples at `SKILL:111-135`, and the behaviour-not-presence rule (Rev 9) at `CLAUDE.md:614` and `SKILL:108`.

## 4. Status and lifecycle enums; the terminal-state rule

- **`status` set** (13 values, `sow.go:47`, `lint.go:142`, `CLAUDE.md:610`, `SKILL:90`):
  - working: `DRAFT DESIGN PROGRESS RULING-REQUESTED` (`frontmatter.go:283-285`; `sow.go:46`);
  - resting: `HELD BLOCKED SHIPPED FINDING CLOSEOUT HANDOVER SUPERSEDED VOIDED STALE` (`migrate.go:28`; `CLAUDE.md:271-272`).
- **Normalisation.** The value is upper-cased; anything after `-SEE` or `-AMENDED` is cut; a value starting `SUPERSEDED` is accepted (`frontmatter.go:258-261`, `lint.go:142`). Lowercase input is accepted and upper-cased.
- **`lifecycle` set** (7 values, `sow.go:48`, `lint.go:150`, `CLAUDE.md:611`, `SKILL:97`): `DESIGN-MEMO HANDOVER SELF-CORRECTION ESCALATION DECISION-RECORD CLOSEOUT-RECORD RECON`. An invalid lifecycle is WARN in lint and an error in doctor.
- **HELD versus BLOCKED.** HELD is a chosen wait; BLOCKED is an external obstruction (`CLAUDE.md:610`; `SKILL:92`). This is prose only.
- **Terminal-state rule** (Rev 16; `CLAUDE.md:270-277`; RULING-052; `SKILL:91,275`). At any committed pause, a chain's last SOW must have a resting status.
  - The doctrine says this is "Mechanized: sow-lint OPEN-TAIL, DS-6" (`CLAUDE.md:277`).
  - RULING-052 §3 (line 73-75) only *queues* OPEN-TAIL: "the board WARNs the stream row - and once stable, the pre-commit hook blocks…".
  - **No OPEN-TAIL check exists in the 532d43af Go code.** The string appears only in `testdata/python-corpus-sanitized/claude-md/CLAUDE.md`.
  - Views only expose a `resting` flag (`analytics.go:116`).
  - The tail is chosen by highest integer `n`, then `rev` rank, then `updated`/`created` date (`views.go:82-150`).
- **Migration status set.** `--migrate` assigns status only from the resting set, using a local model constrained to that enum (`migrate.go:28,74-76,187-189`).

## 5. requested_by, open_questions, next_three_acts

- **`requested_by`** names who or what asked for the work. Doctrine forms (`SKILL:78-85`; RULING-214 §3):
  - `<stream>#<n>`;
  - `<stream>#<n>#<question-id>`;
  - `path.md` or `path.md (reason)`;
  - a paren-aware comma list of these;
  - operator forms containing `operator directive`, `operator eye`, `operator ruling` or `operator-briefed`.

  It is not `supersedes` (`SKILL:85`). It is required on schema-era files, going forward only (`SKILL:87`; RULING-325 §5-6). The code checks only that it is present (above). The parsers are `relations.go:27-61`.
- **`open_questions`** (RULING-268 §1, lines 43-49) is a per-question closure list on the asking SOW. Each row is `{id, claim, status: OPEN|RESOLVED, resolved_by}`. RULING-268 §1 says closure lands in the same commit as the resolving citation. A bare `<stream>#<n>` citation resolves every question in the file. There is no sidecar file and no retroactive backfill (§2). RULING-280 closed the field's pilot phase without forcing a live pilot. Code checks are as in §2.1.
- **`next_three_acts`** is a list of three runnable next blocks.
  - RULING-075 makes it "mandatory on every handover" (line 82). RULING-202 §1 uses it as SOLL for plan-against-outcome variance.
  - The code checks no presence. `zeo sow set` requires a JSON array of strings (`sow.go:635-646`).
  - There is no other task structure in the schema: no `tasks:` field exists in doctrine or code. `ledger` holds outcomes; `next_three_acts` holds the plan.

## 6. Revisions, supersession and numbering

### 6.1 How revisions work (doctrine)

The doctrine contradicts itself on revisions:

- **New file per change.** §5 says never edit a SOW in place, and a changed artifact gets a NEW file (`CLAUDE.md:231-235`).
- **The revision lives in frontmatter.** `rev:` and `supersedes:` carry the revision, never the filename (`CLAUDE.md:609`; `SKILL:21,284`).
- **Revisions share `n`.** RULING-214 §3 measured 274 `(sow, n)` keys and said: "The rev-chain collision is correct behaviour, not a defect". It cites `editorial-recon rev-k..rev-x all at n: 1`. RULING-268 §2 (line 74-75) repeats that RULING-214 "ruled shared-`n` rev chains correct".
- **Revisions get distinct `n`.** RULING-093 §4 (line 80-82) says birth-order assignment "gives Rev1 and Rev2 DISTINCT n values, because they are distinct filings", and `--promote` re-numbers every file whose `n` is shared (`promote.go:177-200`).
- **`n` is a fresh increment.** `CLAUDE.md:609` and `SKILL:76,278` say so, which also implies one file per `n`.

### 6.2 How the code treats revisions

- **Collisions are keyed by `rev`.** The collision key is `project/STREAM#n@rev` (`relations.go:449`).
  - Several files with the same `n` and different `rev` are **not** a collision.
  - Two or more live files with the same `n` and the same `rev` (including both empty) are ERROR `n-collision`. "Live" means status not VOIDED, SUPERSEDED or STALE (`relations.go:62-64,446-448`).
  - The error is downgraded to WARN `n-collision-reconciled` if any live SOW in the same project has `supersedes: <that n>` as an integer (`relations.go:430-434,459-462`).
  - Flat legacy files reusing a number across streams give WARN `n-collision-premigration` (`relations.go:466-479`).
  - A numbering gap within a **project** gives WARN `n-gap`. This is computed per project, not per stream, and the map is overwritten across streams (`relations.go:435-445,488-505`).
- **Citations resolve to the tip.** `<stream>#<n>` resolves to the highest `rev` in that group. Mixed int and letter `rev`s, ties, or groups spanning directories or projects are "ambiguous" (`relations.go:93-136`).
- **The "latest" SOW in a stream** is the highest `n`, then the highest `rev`, then the newest `updated`/`created` (`views.go:82-150`). `zeo locate` reports `next_n = latest n + 1` (`views.go:430-431`).
- **Writers cannot create a new rev on an existing `n`.** `CreateSOW` raises any requested `n` to the next free number (`sow.go:574-576`), so a shared-`n` rev chain can be produced only by hand.
- **In-place edits exist in code.** `zeo sow set|add|remove` rewrites a file's frontmatter in place, guarded by compare-and-swap on the old bytes (`sow.go:652-721`). RULING-268 line 66 calls frontmatter-only writes on the asking file "the sanctioned class per RULING-020 §7".
- **CI never deletes or renames SOWs, but does allow edits.** The CI governance gate refuses any deletion or rename of a `sow/` or `ruling/` `.md` (`orggovernance/gate.go:26-37,60-66`) and allows modifications (status `M`, `gate.go:68-69`).

### 6.3 `schema_rev`

`schema_rev` records the doctrine revision the file was written against (§2.1). Writers stamp the discovered revision, which is 17 today (`sow.go:282-285,323`). `--migrate` hard-codes `schema_rev: 17` (`migrate.go:284`).

### 6.4 Number allocation (`AllocateN`, `sow.go:217-262`)

The next number is `max + 1`, where `max` is the largest of:

1. the frontmatter `n` of every `.md` file directly in the resolved stream directory, and
2. the number in the filename of **any file anywhere under the corpus root** whose basename starts with `<stream>-sow-`, case-insensitively. This includes evidence and imported trees, not just the chain.

`.git` and `.zeo` are skipped. If the stream id resolves to more than one directory, allocation is refused as "ambiguous".

Which commands use it:
- `zeo sow new`, `zeo intake promote` and `zeo mint sow --words` allocate under an exclusive `flock` on `<root>/.zeo/authoring.lock` (`sow.go:468-486,561-605`; `mint.go:176-199`). They publish with `os.Link`, so an existing identical filename is never overwritten; they retry with `n+1` up to 8 times (`sow.go:532,594-596`).
- `zeo sow draft` calls `AllocateN` without the lock to propose a name (`draft.go:189`). It writes through `CreateSOW`, which locks.
- `zeo mint sow STREAM` without `--words` is "advisory disk read; identity is not reserved" (`mint.go:165-173`).

**Is allocation safe across machines and clones? No.**
- The lock is a local file inside the clone.
- The scan reads only that clone's working tree.
- Unlike ruling minting, which runs `git fetch --all` and scans every remote-tracking ref (`mint.go:98-133`), SOW allocation consults no remote state.
- The collision guard compares exact filenames, and the slug is part of the name, so two writers with different titles never trip it.

Two clones, or two machines, that write the same stream before syncing will allocate the same `n`. The only backstop is the post-merge `n-collision` check, and only when the two files also share `rev`. The doctrine relies on process instead: "Two desktops, one-active-location rule" (`CLAUDE.md:508`, §10) and §SHARED-MAIN (`CLAUDE.md:658`).

## 7. Identity block (§15)

- **Doctrine** (`CLAUDE.md:643-657`; `SKILL:57-64,180`). Required on every SOW:
  - `sow_repo` is where you report (always the SOWs repo);
  - `sow_worktree` is the real git path, not a symlink;
  - `work_repo` is where you change code, or `same-as-sow_repo`; there must be exactly one;
  - `work_worktree`, `branch`, `last_host`;
  - `last_head_sow_repo`, a "DURABILITY TRIPWIRE": a resuming Claude checks that `origin/<branch>` contains it;
  - `last_head_work_repo`.

  Cross-repo ledger commits are written `<repo>@<sha>` (`CLAUDE.md:616`).
- **Code.** Only `sow_repo` and `work_repo` are required, and only as non-empty strings by the write side (`sow.go:352,357`). The lint has placeholder WARNs only (`lint.go:263-268`). None of the other six keys is read, and the tripwire is not mechanised.

## 8. Verbs that read or write SOWs (532d43af)

Dispatch is in `cmd/zeo/migrated.go:75-83,134-149`.

| verb | effect | code |
|---|---|---|
| `zeo lint <file\|dir>…` or `zeo <path>` | read-only grading of every `.md` in the paths, with corpus-wide relation resolution | `command.go:244-369`, `relations.go:140-171` |
| `zeo --commit-check <files>` | the same grading with commit severity (W/E→ERROR); all targets must be in one corpus. **This is the CI gate**, run by `zeo-org-governance` on changed `sow/` and `ruling/` files minus `.github/zeo-ci-known-debt-ruling366.txt` | `command.go:133-135,265-308`; `orggovernance/gate.go:126-156`; `.woodpecker/owned-corpus-governance-v7.yml:59-60` |
| `zeo --commit-check-corpus --root R` | corpus-wide collision, gap and execution-receipt check; part of `make verify` | `command.go:409-435`; org `Makefile:86-88` |
| `zeo doctor FILE \| --changed` | commit-mode lint **plus** the strict write-side schema `ValidateSOW`; `--changed` uses `git diff`, `--cached` and untracked files; part of `make verify` | `cli.go:596-673`; org `Makefile:93-94` |
| `zeo sow new PROJECT STREAM --title …` (also `--spec`, `--interactive`, `--body-from`, `--n`, `--edit`) | allocate, build, validate, lint, write | `cli.go:322-427`; `sow.go:547-606` |
| `zeo sow draft …` | a local model writes the body only; frontmatter is built by code | `draft.go:64-250` |
| `zeo sow set\|add\|remove FILE KEY VALUE`; `zeo artifact set` | in-place frontmatter mutation, re-validated | `cli.go:428-442`; `sow.go:652-721` |
| `zeo sow from-intake`, `zeo intake promote` | create a SOW from an intake | `intake.go:665-760` |
| `zeo mint sow STREAM [--words W]` | advisory next `n`, or a reserved DRAFT stub | `mint.go:142-201` |
| `zeo scaffold PROJECT STREAM [n] [title]` | create a stream with SOW-n as DRAFT | `scaffold.go:484` |
| `zeo --migrate`, `--migrate-check` | add frontmatter to a no-frontmatter file; status and lifecycle come from a local model, everything else from path and git | `migrate.go:328-491` |
| `zeo --promote` | rename to the canonical name; assign `n` in git birth order; write `predecessor`, `corpus`, `legacy_name` | `promote.go:112-…,386` |
| `zeo --backfill-project`, `--repair-project`, `--resync-check/apply` | project backfill and resync | `cmd/zeo/corpusmutation.go:126-170` |
| `zeo board\|triage\|inbox\|locate\|status\|read\|digest`, `--stream-index`, `--restaufwand`, `--progress`, `--soll-ist`, `--waste`, `--kosten`, `--priority` | read-only views | `command.go:38-43,370-…`; `views.go`; `analytics.go` |
| MCP `zeo_verify`, `zeo_triage`, `zeo_inbox` | wrappers over lint and views | `cmd/zeo/mcp.go:80-81,229-236` |

## 9. Minimal valid example (code-minimal)

The file below passes both `zeo doctor` and `zeo --commit-check` with zero findings under the 532d43af binary. It was tested in a scratch corpus holding only a copy of main's `claude-md/CLAUDE.md`, at path `projects/demo/sow/demo/demo-SOW-01-first-slice.md`.

```yaml
---
sow: demo
n: 1
schema_rev: 17
project: demo
status: PROGRESS
lifecycle: DESIGN-MEMO
created: 2026-11-07
updated: 2026-11-07
genre: sow
done_when: "make verify -> exit 0"
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
requested_by: "operator directive 2026-11-07"
rev: 1
ledger:
  - claim: first-slice-landed
    state: SHIPPED
    commit: 0123abcd
    check: "make verify -> exit 0"
    gate: "make verify"
---

# demo SOW-01: first slice
```

How it changes under edits:
- Drop `done_when` and `restaufwand` and the file stays valid only if `status` is resting.
- Drop `genre` and `--commit-check` still passes, but `doctor` fails. This was verified.
- Set `schema_rev: 18` and both fail with `schema-ahead`. This was verified.

A doctrine-complete file would also carry `supersedes`, `issue_first` and the six §15 identity keys. No code checks them.

## 10. Real example from the corpus

`projects/zeoapp/sow/zeoapp/zeoapp-SOW-34-personal-preview-App-owned-two-path-adoption-20261031.md` at main `6f118c74`. `zeo doctor` passes it with zero findings. This is the full frontmatter, quoted verbatim, keys in file order:

```yaml
---
created: "2026-10-20"
done_when: Owning exact-head full source gate -> exit0 and independent receiving; actual Connect-authenticated desktop/phone real-source first three read-only web views show observed/fetched/source/coverage/stale/unknown/conflicts; genuine existing Mantle-and-Core-card workflow exercised; operator acceptance and later native/actions separately evidenced
genre: sow
issue_first: true
last_head_sow_repo: c4428b12a609f0656e65359b8e2f4ed3cd854815
last_head_work_repo: 3bb2f463376eb0aee772f08c8f413957bd1c457e
lifecycle: DECISION-RECORD
"n": 34
project: zeoapp
requested_by: zeoapp exact current writer adoption request and Root explicit prospective claim withdrawal 2026-10-31
restaufwand: 4
restaufwand_unit: implementation_qualification_review_real_acceptance_stages
rev: 15
schema_rev: 17
sow: zeoapp
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
status: PROGRESS
supersedes: 14
updated: "2026-10-31"
work_repo: rodriveracom/zeoapp
your_next: App sole current exact2 claim extension and identical patch adoption; explicit new test plus maintained lifecycle and normal admitted full gates; preserve historical ordering reconciliation separately
---
```

What it shows:
- The keys are sorted alphabetically and `"n"` is quoted, which is yaml.v3 `RenderFrontmatter` output from `zeo sow set` (`frontmatter.go:78-100`). `RenderSOW` uses a fixed key order instead (`sow.go:391`).
- `done_when` is prose, not a runnable predicate, and passes.
- `requested_by` is free text and passes.
- `sow_repo` names a fork, not the canonical repo.
- `supersedes: 14` means the prior rev, but the code reads it as `n` 14.
- `your_next` and `restaufwand_unit` are corpus conventions that no doctrine or code names.
- It shares `n: 34` with 8 other files in the same directory; see the survey.

## 11. Differences between code and doctrine

### Doctrine claims a mechanism the code does not have

1. **OPEN-TAIL / terminal-state.** The doctrine says it is mechanised (`CLAUDE.md:277`); it is not in Go. RULING-052 §3 queued it.
2. **`resolved_by-ghost`.** The skill says it fails (`SKILL:193-194`); it is not in Go.
3. **`n` fresh-increment check.** `CLAUDE.md:609` and `SKILL:76,278` describe one; it does not exist.
4. **Era-aware grading by `schema_rev`.** Promised at `CLAUDE.md:609`; it does not exist. The finding code is also spelled differently (`schema-stale` versus `STALE-SCHEMA`).
5. **`check: none —` flag for human verification.** Promised at `CLAUDE.md:632`; no flag is produced.
6. **Presence checks.** The doctrine says "BANNED" (`CLAUDE.md:614`); the code gives only a HINT.
7. **Repo-qualified cross-repo commits.** Required by `CLAUDE.md:616`; never checked.
8. **Promote-generated fields.** RULING-093 §6 promises a failure for a named-but-absent `predecessor` and a WARN for a `corpus:` mismatch; neither exists.
9. **Stand-down fields.** RULING-075's `standdown_cause` enum, the CONTEXT-DEGRADED work floor and `incarnation` are not in Go.
10. **`requested_by` forms on SOWs.** The skill presents them as gradeable (`SKILL:78-83`); they are graded only on rulings.

### Doctrine lists a field as required that the code ignores

11. **`rev`, `supersedes` and `issue_first`** are listed as required (`CLAUDE.md:608,612`) and are not required in code.
12. **The §15 identity block**, apart from `sow_repo` and `work_repo` (`CLAUDE.md:643-656`), is not read by any code.

### The code requires a field the doctrine does not

13. **`project`.** Lint ERROR under `projects/` and required by the write side; not in §14/§15 or the skill's field block.
14. **`genre: sow`.** Required by the write side only.
15. **`restaufwand` on working statuses.** No doctrine text says it is required.
16. **`created` and `updated` format.** Doctrine names the fields; only the write side checks the format.

### Semantic mismatches

17. **`supersedes`.** Doctrine: the prior rev in the same chain. Code: an integer `n`, keyed by project, used only to downgrade collisions (`relations.go:430-434`).
18. **FINDING pairing.** Doctrine pairs FINDING with lifecycle RECON (`CLAUDE.md:610`; `SKILL:25`); the code's default pairs it with DECISION-RECORD (`sow.go:294-295`).
19. **`done_when`.** Doctrine: a runnable predicate (RULING-202 §4). Code: any non-empty string, and the code itself writes the filler "Clear acceptance criteria established" (`sow.go:332`).
20. **`requested_by`.** Required in spirit; the writer's default `unknown` satisfies the check (`sow.go:306-308`).

### Two "valid" definitions in the code itself

21. **Lint versus write side.** `--commit-check` (the CI gate) and `zeo doctor` (also in `make verify`, but only over locally changed files) accept different sets.
    - Lint: `genre` optional, `lifecycle` invalid is a WARN, slug required in the filename.
    - Write side: `genre` required, `lifecycle` invalid is an error, filename regex `-SOW-N(-|.)` with no slug required.

### Doctrine contradicting itself

22. **Revision filenames.** §5 still teaches revision suffixes in filenames, `SEAM-01-Rev-1.md → Rev-2.md` (`CLAUDE.md:241-243`). §14 forbids `-RevN` (`CLAUDE.md:609`), and lint errors on `-Rev\d+$` when `n` is declared (`lint.go:230-232`).
23. **Status header vocabulary.** §5's header vocabulary `ACTIVE | DONE | SUPERSEDED-BY` (`CLAUDE.md:259`) differs from the §14 enum. The code rejects ACTIVE and DONE.
24. **Shared `n`.** Shared-`n` rev chains are "correct" in RULING-214 §3 and RULING-268 §2, but distinct `n` per filing in RULING-093 §4 and `CLAUDE.md:609`. Code: the collision key includes `rev` (accepting shared `n`), but writers can only mint fresh `n`, and `--promote` renumbers shared `n`.
25. **Skill's taught revision.** The skill header says Rev 17 (`SKILL:13`); the body says Rev 11 and Rev 13 (`SKILL:34,76,278`). The skill's description and example still say `sow/<stream>/` rather than `projects/<project>/sow/<stream>/` (`SKILL:3,31`).
26. **Rev 18.** Rev 18 paragraphs exist (`CLAUDE.md:124,145`) without a header bump or changelog entry, and the retired rules said to be preserved in the changelog are not there in full.

### Process

27. **Numbering across clones.** Not safe (§6). Doctrine relies on the one-active-location rule.
28. **In-place edits.** §5 says "Never … edit a SOW in place" (`CLAUDE.md:231`). The code's `zeo sow set` edits in place, the CI gate allows modifications, and RULING-268 calls frontmatter-only writes sanctioned.

## 12. Could not determine

- Which `zeo` binary CI actually runs. The CI image pins `/opt/zeo-tools/zeo` by digest `88aef461…` (`.woodpecker/owned-corpus-governance-v7.yml:50`); whether it was built from 532d43af is unknown. The behaviour described above is 532d43af's.
- Whether RULING-020 §7, the "sanctioned frontmatter-only write" class, permits every field `zeo sow set` can change. The ruling was not read.
- The exact meaning of RULING-004 §5, which the skill cites at `SKILL:87`. Two different `RULING-004` files exist (`projects/ducktyper/ruling/` and `projects/profrod-site/ruling/`) and the citation does not say which.
- Whether a stream is multi-seat, which is what `seat` depends on. It is not machine-readable.
