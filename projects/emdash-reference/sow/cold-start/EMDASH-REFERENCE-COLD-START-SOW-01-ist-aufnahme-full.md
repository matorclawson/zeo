---
sow: emdash-reference-cold-start
n: 1
schema_rev: 17
project: emdash-reference
status: FINDING
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: unknown:principal-zeo-app-emdash-recon-20260907
work_repo: rodriveracom/emdash
requested_by: 'ruling: 278'
cold_start_survey_version: full-10-v1
---

# EMDASH-REFERENCE-COLD-START-SOW-1 — Ist-Aufnahme (full: 10 of 10 checklist items)

## 0 — what this is

A bounded, mechanical, value-free survey of this repo, per RULING-278 s1-s3. This is the IST half only — no judgement, no recommendation, no Soll-Vorschlag. Every evidence row labels whether a command executed, was only discovered, or whether discovery used an inert mechanism with no command. Literal executed output is retained unless an explicit OUTPUT POLICY labels a safety-preserving redaction or parsed projection.

## 1 — coverage: all 10 fixed checklist items evaluated

**COMPLETED:** items 1, 2, 8, 9, 10.

**DEFERRED:** none.
**CANNOT-COMPLETE:** items 3, 4, 5, 6, 7.
Every configured command that could not safely run is named in its own row, never omitted or reported as completed.

## 2 — all 10 evaluated items, each a checklist row with cited evidence

### Item 1 — Identity

**ITEM:** remote='github.com/rodriveracom/emdash'; default_branch=main; default_branch_source=refs/remotes/origin/HEAD; current_branch=main; commit_count=9982; first_commit=2026-09-06T19:59:42+02:00; last_commit=2026-09-06T19:59:42+02:00; contributor_count=137

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ git remote get-url origin`  (exit 0)
    = OUTPUT POLICY: strict allowlist result only; rejected configured input is never retained
    | github.com/rodriveracom/emdash
  - EXECUTED: `$ git symbolic-ref --quiet --short refs/remotes/origin/HEAD`  (exit 0)
    | origin/main
  - EXECUTED: `$ git symbolic-ref --short HEAD`  (exit 0)
    | main
  - EXECUTED: `$ git rev-parse --verify HEAD`  (exit 0)
    | a5a8379518017f5ddf5a79a7c74ca6b4f1203baa
  - EXECUTED: `$ git rev-list --count HEAD`  (exit 0)
    | 9982
  - EXECUTED: `$ git log --reverse --format=%aI -1`  (exit 0)
    | 2026-09-06T19:59:42+02:00
  - EXECUTED: `$ git log -1 --format=%aI`  (exit 0)
    | 2026-09-06T19:59:42+02:00
  - EXECUTED: `$ git shortlog -sn HEAD`  (exit 0)
    | 2156	Jona Schwarz
    |   1939	David Konopka
    |   1455	arnestrickmann
    |   1303	Arne Strickmann
    |   1109	Jan Burzinski
    |    655	Raban von Spiegel
    |    270	David
    |    183	rabanspiegel
    |    176	jschwxrz
    |     70	Mats Julius Funke
    |     55	moritzWa
    |     47	Prath
    |     38	Musti7even
    |     36	Kevin Chung
    |     29	Kainoa
    |     23	thisisharsh7
    |     22	Dominik K.
    |     22	naaa760
    |     19	ubuntudroid
    |     14	Beksultan
    |     13	Insidious Fiddler
    |     13	Tomas Cupr
    |     12	Chris Hoffman
    |     12	leondriese
    |     11	Drakaniia
    |     11	Lorenzo Fiore
    |     11	Matteo von Haxthausen
    |      9	Igor Costa
    |      9	Shreyas Papinwar
    |      8	Shoto
    |      8	Tomas Kohout
    |      8	anglox
    |      7	Christophe Kafrouni
    |      7	Donghun Ha
    |      7	Nicolas Legros
    |      6	copilot-swe-agent[bot]
    |      6	jasperan
    |      6	liamhess
    |      6	tobi110289
    |      5	Christopher Müller
    |      5	Marko Ranđelović
    |      5	Raşit Akyol
    |      5	Saad
    |      5	Sam Millar
    |      5	Sergey Medgaus
    |      5	Tim Hajek
    |      4	Anton Savoskin
    |      4	Aryanpatel2001
    |      4	Daniel Bowne
    |      4	lukecp
    |      4	singhvibhanshu
    |      3	Abdullah Alaqeel
    |      3	Adnaan Ali
    |      3	David Ratier
    |      3	DevDesai-444
    |      3	Emdash Dev
    |      3	Filip Tsolov
    |      3	Luis Kisters
    |      3	Radoslav Raykov
    |      3	Saurav Sharma
    |      3	Snir Yehuda
    |      3	Yash Dewasthale
    |      3	felix
    |      3	janburzinski
    |      2	Akim Akimov
    |      2	Alex Prudhomme
    |      2	Amit Shah
    |      2	Artur Teodorowicz
    |      2	Athan Zhang
    |      2	Codex
    |      2	Daniel Mckibbin
    |      2	Devin Matte
    |      2	Elliot Jordan
    |      2	Emmanuel A. Olowe
    |      2	Julius Lipp
    |      2	Jérémy Halin
    |      2	Lachlan Donald
    |      2	Laurin-Notemann
    |      2	McSon2
    |      2	Samuel
    |      2	Sebastian V.
    |      2	anuragts
    |      2	codinglover0111
    |      2	generous chef
    |      2	kenan
    |      2	kenan.xin
    |      2	memwey
    |      2	raul
    |      1	Adam
    |      1	Adarsh Manickam
    |      1	Alex Ward
    |      1	AlexBierhaus
    |      1	Andrew Staub
    |      1	Areo-Joe
    |      1	Ben Shoemaker
    |      1	Clay Schubiner
    |      1	Cursor Agent
    |      1	Daniel Thuerck
    |      1	David Marby
    |      1	Doan Bac Tam
    |      1	Harsh Kumar
    |      1	Joel Rutter
    |      1	Jonas Kamsker
    |      1	Josh Vincent
    |      1	Kainoa Newton
    |      1	Legrand Thomas
    |      1	Luke Parr
    |      1	Mackenzie Zastrow
    |      1	Mark Hesketh
    |      1	Maximilian Arnold
    |      1	Mini
    |      1	Mohammad Adnaan
    |      1	Mohammed Owais
    |      1	Mustafa Yenler
    |      1	Mykola
    |      1	Nils Reichardt
    |      1	Nouman Malik
    |      1	Piotr Paszko
    |      1	Samuel Stroschein
    |      1	Simon Gneuß
    |      1	Sourya Kakarla
    |      1	Thibaut Gery
    |      1	Tomas Klohna
    |      1	Tomáš Kohout
    |      1	Utsav Mishra
    |      1	digplan
    |      1	dusan-nikcevic
    |      1	eeshsaxena
    |      1	fALECX
    |      1	jackberger03
    |      1	julius
    |      1	krzysztofcybulski
    |      1	mattotodd
    |      1	mem.wey
    |      1	octo-patch
    |      1	radhika-kapoor
    |      1	saschabuehrle

### Item 2 — Stack detection

**ITEM:** {'stacks': ['Node'], 'manifests': ['package.json']}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e pyproject.toml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e requirements.txt`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e setup.py`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e setup.cfg`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e package.json`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ test -e go.mod`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e Cargo.toml`  (exit 1)
    | (no stdout)

### Item 3 — Existing gate presence

**CANNOT-COMPLETE:** no configured verify command discovered

**ITEM:** ci_config_found=True; paths=['.github/workflows']; github_workflow_files=['code-consistency-check.yml', 'release-canary.yml', 'release-linux.yml', 'release-prod.yml', 'release-workspace-server.yml', 'workspace-server-package-check.yml']; verify_command=None; verify_exit_code=None

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e .github/workflows`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ test -e .gitlab-ci.yml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e .circleci/config.yml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e .travis.yml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e azure-pipelines.yml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e .buildkite/pipeline.yml`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e Jenkinsfile`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ ls -1 /Users/rodbot/code/rodriveracom/emdash/.github/workflows`  (exit 0)
    | code-consistency-check.yml
    | release-canary.yml
    | release-linux.yml
    | release-prod.yml
    | release-workspace-server.yml
    | workspace-server-package-check.yml
  - DISCOVERY MECHANISM: inspect supported manifests and configured verify targets/scripts  (no command executed)
    | (no stdout)
    ! not configured

### Item 4 — Test suite, run not read

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

**ITEM:** {'configured': True, 'command': 'npm run test', 'exit_code': None}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - DISCOVERED, NOT EXECUTED: `npm run test`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 5 — Lint / format, run not read

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary; no configured format-check command discovered

**ITEM:** {'configured': True, 'commands': ['npm run lint'], 'exit_codes': [None]}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - DISCOVERED, NOT EXECUTED: `npm run lint`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 6 — Typecheck, if configured

**CANNOT-COMPLETE:** no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

**ITEM:** {'configured': True, 'command': 'npm run typecheck', 'exit_code': None}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - DISCOVERED, NOT EXECUTED: `npm run typecheck`  (CANNOT-COMPLETE)
    | (no stdout)
    ! no approved containment provider; target-controlled commands are not executed because a temporary copy is not a host credential, keychain, network, or filesystem boundary

### Item 7 — Dependency health

**CANNOT-COMPLETE:** no dependency-manager audit/check command discovered

**ITEM:** {'lockfiles': ['pnpm-lock.yaml'], 'audit_command': None, 'audit_exit_code': None}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e uv.lock`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e poetry.lock`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e Pipfile.lock`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e package-lock.json`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e pnpm-lock.yaml`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ test -e yarn.lock`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e go.sum`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e Cargo.lock`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ git log -1 --format=%aI -- pnpm-lock.yaml`  (exit 0)
    | 2026-09-02T15:20:57+02:00

### Item 8 — Existing documentation surface

**ITEM:** readme_found=True; readme_path=README.md; non_trivial=True (non_empty_lines=64, line_count=95, word_count=438); docs_dir_found=True

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -d docs`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ test -f README.md`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ test -f README.rst`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -f README.txt`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -f README`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ wc -l -w /Users/rodbot/code/rodriveracom/emdash/README.md`  (exit 0)
    | 95     438 /Users/rodbot/code/rodriveracom/emdash/README.md

### Item 9 — Existing TODO/FIXME/XXX markers and open GitHub issues

**ITEM:** marker_count=12; marker_age_buckets={'0-30d': 1, '31-180d': 11, '181-365d': 0, 'over-365d': 0, 'unknown': 0}; gh_available=True; gh_authenticated=True; gh SKIPPED (gh issue list exited 1); issue_age_buckets={'0-30d': 0, '31-180d': 0, '181-365d': 0, 'over-365d': 0, 'unknown': 0}

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ git grep -n -I -- \<\(TODO\|FIXME\|XXX\)\>`  (exit 0)
    = OUTPUT POLICY: credential-shaped values redacted from marker lines
    | apps/emdash-desktop/src/core/features/conversations/api/browser/conversation-manager.ts:10:// TODO(conversations-extraction): Inject file-link handlers instead of importing task editor plumbing.
    | apps/emdash-desktop/src/core/features/conversations/browser/acp/acp-chat-panel.tsx:39:// TODO(conversations-extraction): Pass task state into ACP chat instead of importing task stores.
    | apps/emdash-desktop/src/core/features/conversations/browser/acp/transcript-file-commands.ts:2:// TODO(conversations-extraction): Inject task editor/file-opening behavior into ACP chat.
    | apps/emdash-desktop/src/core/features/conversations/browser/conversations-panel.tsx:5:// TODO(conversations-extraction): Pass task scope into conversations instead of importing task hooks.
    | apps/emdash-desktop/src/core/features/conversations/browser/conversations-panel.tsx:7:// TODO(conversations-extraction): Pass task context actions into the panel as composition.
    | apps/emdash-desktop/src/core/features/conversations/browser/create-conversation-modal.tsx:13:// TODO(conversations-extraction): Pass task settings into the modal instead of importing task hooks.
    | apps/emdash-desktop/src/core/features/conversations/contributions/browser/sidebar-conversations-list.tsx:32:// TODO(conversations-extraction): Pass task scope into the sidebar instead of importing task hooks.
    | apps/emdash-desktop/src/core/features/conversations/contributions/browser/sidebar-conversations-list.tsx:38:// TODO(conversations-extraction): Expose tab selection through a conversation scope instead of the task tab view.
    | packages/plugins/src/issues/impl/plain/index.test.ts:49:    status: 'TODO',
    | packages/plugins/src/issues/impl/plain/index.test.ts:70:      filters: { statuses: ['TODO', 'SNOOZED', 'DONE'] },
    | packages/plugins/src/issues/impl/plain/index.test.ts:81:          status: 'TODO',
    | packages/plugins/src/issues/impl/plain/index.ts:20:const THREAD_STATUSES = ['TODO', 'SNOOZED', 'DONE'] satisfies ThreadStatus[];
  - EXECUTED: `$ git blame --line-porcelain -L 10,10 -- apps/emdash-desktop/src/core/features/conversations/api/browser/conversation-manager.ts`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1783382670; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 39,39 -- apps/emdash-desktop/src/core/features/conversations/browser/acp/acp-chat-panel.tsx`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1783382670; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 2,2 -- apps/emdash-desktop/src/core/features/conversations/browser/acp/transcript-file-commands.ts`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1786975670; age_bucket=0-30d
  - EXECUTED: `$ git blame --line-porcelain -L 5,5 -- apps/emdash-desktop/src/core/features/conversations/browser/conversations-panel.tsx`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1783382670; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 7,7 -- apps/emdash-desktop/src/core/features/conversations/browser/conversations-panel.tsx`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1786072720; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 13,13 -- apps/emdash-desktop/src/core/features/conversations/browser/create-conversation-modal.tsx`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1783382670; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 32,32 -- apps/emdash-desktop/src/core/features/conversations/contributions/browser/sidebar-conversations-list.tsx`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1783382670; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 38,38 -- apps/emdash-desktop/src/core/features/conversations/contributions/browser/sidebar-conversations-list.tsx`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1784315582; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 49,49 -- packages/plugins/src/issues/impl/plain/index.test.ts`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1783140454; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 70,70 -- packages/plugins/src/issues/impl/plain/index.test.ts`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1783140454; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 81,81 -- packages/plugins/src/issues/impl/plain/index.test.ts`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1783140454; age_bucket=31-180d
  - EXECUTED: `$ git blame --line-porcelain -L 20,20 -- packages/plugins/src/issues/impl/plain/index.ts`  (exit 0)
    = OUTPUT POLICY: parsed author-time and rough age only; author identity and source line omitted
    | author_time=1783140454; age_bucket=31-180d
  - EXECUTED: `$ gh auth status`  (exit 0)
    | (no stdout)
  - EXECUTED: `$ gh issue list --state open --limit 1000 --json number,createdAt`  (exit 1)
    = OUTPUT POLICY: CLI error text omitted because it may contain credentials or host paths
    | (no stdout)
    ! gh issue list exited 1

### Item 10 — Secrets/safety scan

**ITEM:** env_exists=False; env_example_exists=False; env_in_gitignore=True; committed_credential_match_count=60; credential_scan_bound=known patterns; at most 20 matches per tracked file

Evidence (each row states EXECUTED, DISCOVERED NOT EXECUTED, or DISCOVERY MECHANISM):

  - EXECUTED: `$ test -e .env`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ test -e .env.example`  (exit 1)
    | (no stdout)
  - EXECUTED: `$ grep -n -x \.env\|/\.env\|\.env/\*\|\.env\* /Users/rodbot/code/rodriveracom/emdash/.gitignore`  (exit 0)
    | 53:.env
    | 81:.env
  - EXECUTED: `$ git grep -n -I -E -m 20 -- -----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----|gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16} HEAD --`  (exit 0)
    = OUTPUT POLICY: matched credential values redacted; path, line, and pattern class only
    | apps/emdash-desktop/src/core/features/conversations/contributions/browser/conversation-palette-provider.browser.test.tsx:36:api-key-shape
    | apps/emdash-desktop/src/core/features/conversations/contributions/browser/conversation-palette-provider.tsx:10:api-key-shape
    | apps/emdash-desktop/src/core/features/conversations/node/tui-conversation-provider.ts:12:api-key-shape
    | apps/emdash-desktop/src/core/features/conversations/node/wire-controller.ts:26:api-key-shape
    | apps/emdash-desktop/src/core/features/editor/api/browser/open-file-in-file-editor.test.ts:27:api-key-shape
    | apps/emdash-desktop/src/core/features/editor/api/browser/open-file-in-file-editor.ts:9:api-key-shape
    | apps/emdash-desktop/src/core/features/projects/browser/components/task-view/task-list-model.test.ts:3:api-key-shape
    | apps/emdash-desktop/src/core/features/projects/browser/components/task-view/task-list-model.test.ts:4:api-key-shape
    | apps/emdash-desktop/src/core/features/projects/browser/components/task-view/task-list-model.ts:5:api-key-shape
    | apps/emdash-desktop/src/core/features/projects/browser/components/task-view/task-row.tsx:13:api-key-shape
    | apps/emdash-desktop/src/core/features/source-control/api/browser/stores/pr-store.test.ts:9:api-key-shape
    | apps/emdash-desktop/src/core/features/source-control/api/browser/stores/pr-store.ts:15:api-key-shape
    | apps/emdash-desktop/src/core/features/source-control/api/browser/stores/ta[REDACTED api-key-shape].test.ts:4:api-key-shape
    | apps/emdash-desktop/src/core/features/source-control/api/browser/stores/ta[REDACTED api-key-shape].ts:2:api-key-shape
    | apps/emdash-desktop/src/core/features/source-control/api/browser/use-git-actions.ts:9:api-key-shape
    | apps/emdash-desktop/src/core/features/source-control/browser/diff-view/changes-panel/components/commit-card.tsx:7:api-key-shape
    | apps/emdash-desktop/src/core/features/source-control/browser/diff-view/changes-panel/git-status-section.tsx:10:api-key-shape
    | apps/emdash-desktop/src/core/features/source-control/browser/diff-view/changes-panel/pr-section.tsx:11:api-key-shape
    | apps/emdash-desktop/src/core/features/source-control/browser/stores/task-pr-sync-coordinator.test.ts:4:api-key-shape
    | apps/emdash-desktop/src/core/features/source-control/browser/stores/task-pr-sync-coordinator.ts:6:api-key-shape

## 3 — no judgement, per RULING-278 s1

Nothing above is a recommendation. This filing records only what is true, checked, and runnable against this repo at survey time (2026-09-07T19:06:00). A Soll-Vorschlag reading this filing is a separate, later act (RULING-278 s4/s5), not built here.
