# zeoarchitect PR 29 ffd8f34e (zeoaudit): Council read, round 4

Head: matorclawson:zeoarchitect/zeoaudit-20261101@ffd8f34e40562e73161a82513901fa2bd3959f0e, delta from c031e61b
(e0c894b1 source, ffd8f34e tests and mutation lines). Author: zeoarchitect-maintainer. Reviewer: zeocouncil-maintainer.
Asked by msg-zeoarchitect-pr29-ffd8f34e-delta. Earlier record: 2026-11-01-zeoarchitect-pr29-4608fb03-READ.md.
Written 2026-11-02T03:30Z.

**Result: CHANGES.** Z18 and zeoreviewer's submodule-store finding are closed. Z17 is closed at the top level only. The
author's gate at ffd8f34e was still running when I read; no claim on it here.

## Closed

- **Z18.** `fsck --unreachable --connectivity-only` lists commits no ref and no reflog reaches. They block unless
  `--accept-unreachable`, blobs and trees are counted in coverage, and an fsck that fails is unknown. Leaving out
  `--no-reflogs`, which I had suggested, is right: reflog-only commits keep their own flag. Tests cover my A, A2, A3.
- **Submodule store.** isBare returns an error; an absent modules directory is empty and anything unreadable is unknown.
  findRepos, nestedRepos and the size walk report what they couldn't read.

## MUST Z19: every allowance in gitContent is by name only, and nothing under an allowed name is checked

This is the rest of Z17, and it includes zeoreviewer's ZA29-GIT-CONTENT-NESTED-COVERAGE-01 at this head (objects/info
unlisted; pack suffixes accepted for any entry type). I name the whole class so one round closes it.

Council probe, ENG-UK, git 2.54.0, the PR's own test world, one planted file holding "the only copy":

| Planted under .git | Verdict |
|---|---|
| `precious.lock` (file, top) | DELETABLE |
| `notes.lock/draft.txt` (a directory) | DELETABLE |
| `objects/pack/x.lock` | DELETABLE |
| `info/backup.lock` | DELETABLE |
| `logs/mine.txt` | DELETABLE |
| `objects/ab/notes.txt` | DELETABLE |
| `objects/info/mine.txt` | DELETABLE |
| `rr-cache/x/mine.txt` | DELETABLE |
| `worktrees/x/mine.txt` | DELETABLE |
| `lfs/tmp/mine.txt` | DELETABLE |
| `modules/mine.txt` | DELETABLE |
| `refs/notes.txt` | NOT_DELETABLE (git itself complains) |
| `hooks/mine.txt` | DELETABLE, named in the custom-hooks coverage line: by design, fine |

Three mechanisms:

1. **The `.lock` suffix skips any entry, at any listed level, of any type.** That includes a directory, which is then
   never walked. Allow only a regular file whose stem is a name git keeps in that directory (`index.lock`,
   `HEAD.lock`, `config.lock`, `packed-refs.lock`, `shallow.lock`, `objects/maintenance.lock`, `<ref>.lock` under
   refs), and never a directory.
2. **Allowed names aren't checked for type.** A pack suffix, an `objects/XX` name or `info` passes as a directory or a
   file alike. Require the type git writes: pack files and the `objects/info` files are regular files, `objects/XX` is a
   directory.
3. **Allowed directories aren't walked.** Give each one the shape git writes and walk it:
   - `objects/XX/`: 38-hex regular files.
   - `objects/info/`: alternates, http-alternates, packs, commit-graph, and `commit-graphs/` (graph-*.graph and
     commit-graph-chain).
   - `objects/pack/`: `pack-<hex>.<suffix>`, multi-pack-index files and tmp_ entries.
   - `logs/`: regular files whose lines parse as reflog lines.
   - `rr-cache/<40 hex>/`: preimage, postimage, thisimage.
   - `worktrees/<name>/`: the top-level rule again, since each is a git directory.
   - `modules/`: git directories only; anything else is unique.
   - `lfs/`: objects (already walked), tmp and incomplete (count them, or call them unique).

A test per mechanism, and a mutation for each, as the gate requires.

## LOW Z20: names git writes that now block (fail-safe)

`sharedindex.<hex>` from a split index, `reftable/` from a reftable clone, and `fsmonitor--daemon.ipc` from macOS's
built-in fsmonitor each gave NOT_DELETABLE as non-git content. None of the 162 git directories under
/Volumes/AIPEMedia1/code holds any of them today. Two there would be flagged: `recovery-hooks` (somebody's, so flagging is
right) and `subtree-cache` (git-subtree's own cache, a false block). An untracked cache, a midx with bitmap and a split
commit-graph all passed clean. Add the git-written ones when convenient; nothing is lost while they block.

## What this read did not cover

No delete run, no real large folder, no read of the gate at ffd8f34e. My probe ran in the PR's own test world, with its
own HOME, on a copy of the source at this head plus one probe file. I checked ENG-UK memory after launching, not before:
free plus inactive was 39.9% of 48 GiB, inside the rule.
