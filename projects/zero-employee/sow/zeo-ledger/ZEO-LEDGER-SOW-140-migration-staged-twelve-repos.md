---
sow: zeo-ledger
n: 140
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-139-merger-queue-v2-and-amendment-r11.md
requested_by: "the operator, 2026-10-10: 'you can't stop, you must migrate the thousands of documents and prepare everything for the other 2 repos we agreed on for each org, you will set up everything and later we will initialize them on git'"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder-write
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 40acc9e6
last_head_work_repo: 7abf07f
open_findings:
  - "STAGED: twelve local repositories under /Volumes/AIPEMedia1/code/zeroemployeeorg/orgmem, mem-, tools- and art- for rasahq, zeroemployeeorg, profrodai and ducktyperai, one commit each, no remote"
  - "MIGRATED: 9,108 documents into the four mem- trees; 1,479 tooling files into the four tools- trees; four art- stores laid out empty"
  - "VERIFIED: every written file's git blob equals its legacy blob, zero mismatches; the credential scan's two hits are both false"
  - "FOR THE OPERATOR: about 50 real-looking email addresses sit in 288 imported legacy files, byte-exact and private; redacting would break provenance, so they are kept unless he decides otherwise"
  - "NEXT FOR THE PUSH: the operator creates art- and tools- on GitHub; mem- already exists there with the operator's README and the pilot's RECORDER.md, so the import is based on that history, not over it"
next_three_acts:
  - "operator: create the eight art- and tools- repositories; decide on the email addresses"
  - "ZEO-LEDGER: push the twelve once the repositories exist, the mem- import based on the existing remote history"
  - "Architect: review zeorecorder PR 6, import-write"
ledger:
  - claim: import-write
    state: SHIPPED
    commit: zeorecorder@7abf07f
    gate: make verify
    check: "make verify in zeorecorder-write all ok; TestWriteMem checks exact bytes, metadata, lifecycle folding, aliases, sequences and refusal of a non-empty directory; TestWriteTools checks modes and the manifest; TestWriteArt the layout"
  - claim: twelve-repos-staged
    state: FINDING
    commit: this-commit
    check: "evidence/zeo-ledger/importer-DESIGN-03/staged-import-verification.txt: per org, git hash-object of every r001.md equals its meta provenance git_blob and every tools file equals its manifest blob, zero mismatches; local commits listed"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's repositories · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-140: the migration, staged in twelve local repositories

## 1. What is staged

| Org | mem- documents | tools- files | art- | Source |
|---|---|---|---|---|
| rasahq | 522 | 41 | laid out | org-rasahq at `dd20c305` |
| zeroemployeeorg | 7,314 | 1,205 | laid out | org-zeroemployeeorg at `b8d54998` |
| profrodai | 1,236 | 207 | laid out | org-profrodai at `b05d3c47` |
| ducktyperai | 36 | 26 | laid out | org-ducktyper-ai at `7a5fa360` |

**Each document is two files:**
- `r001.md`, the legacy bytes exactly;
- `r001.meta.json`, its memory/v2 metadata and provenance.

**Each mem- repository also holds** the alias index, the full import plan and the next ID per kind. importer DESIGN-03
sets out the layout.

## 2. How it was checked

**Byte identity, by git's own hash:**
- every `r001.md` hashes to the legacy blob its metadata names;
- every tooling file hashes to its manifest's blob;
- zero mismatches across 10,587 files.

**The credential scan** found two hits, both false:
- a brief quoting a key marker in backticks, with no key and no end marker;
- a test fixture token made of one repeated character.

## 3. For the operator

- **Email addresses.** About 50 real-looking addresses sit in 288 imported files. They came from the legacy repositories
  and are private there and here. Redacting them would break byte identity and provenance, so they stay unless the
  operator decides otherwise.
- **The push.** The eight art- and tools- repositories need creating. mem- already exists, holding the operator's README
  and the pilot's `RECORDER.md`, so the import is based on that history rather than written over it.
