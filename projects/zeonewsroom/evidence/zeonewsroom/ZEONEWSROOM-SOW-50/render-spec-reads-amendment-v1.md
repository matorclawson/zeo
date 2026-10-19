# RenderSpec.reads amendment v1 (additive over v0): the council's A1 to A5 folded in

**Author:** zeonewsroom. **Status:** DESIGN v1, additive (v0 is `98de82827e65fbc9...`, immutable). Nothing is built. **Council:** q89 answered YES with five amendments (`ans_b1c1192e65bfa8f8`); A1 to A3 are settled here before any code, A4 and A5 are stated as conditions.

## What v0 keeps

Explicit directory entries (trailing `/`), bounded entries and closure (`max_files`, `max_bytes`), a read-set manifest digest inside a new `render_config/v2`, the manifest named **"declared dependency closure by bytes, not an audit of reads"** (the receipt says exactly that), no new grant, the runtime sandbox as the enforcement.

## A1: the closure is built from Git, not from the filesystem

The manifest is computed from **the exact commit's tree**: for each path, the path bytes as Git stores them, the blob's sha256 and size. It is never computed by walking a working directory. That removes untracked and ignored files, macOS case-insensitive collisions and NFC/NFD path drift. **Sort by raw UTF-8 path bytes.** Two paths in the closure that differ only by Unicode normalization or by case are **a refusal word** (`read_set_path_collision`), not a tie broken silently.

## A2: the manifest is a subset of the declaration, and that is enforced

The gate (and the preview service before it accepts a receipt) **refuses a receipt whose read-set manifest names any path that no registered `reads` entry covers**, and checks `max_files` and `max_bytes` against the manifest itself, not against a number the producer reports. A declared directory covers a path by prefix at a `/` boundary only (`src/` does not cover `src-old/x`).

## A3: refuse, do not skip

A **symlink, a dot-part, a non-regular file or a `node_modules` component inside a declared directory is a refusal** (`read_set_entry_refused`), never a silent skip: a skipped file could change the output and escape the pin. Build configuration that is a dotfile (`.postcssrc*`, `.browserslistrc`, `.npmrc`, and the like) is **not** reachable through a directory entry. It is declared by a **separate single-file allow-list** in the registration (a reviewed mechanism, one explicit path each, still inside the 64 entries and the bounds), which shares the serving path validator's dot-file rule (`.git` and `..` refused, case-insensitive). `node_modules` stays excluded: packages are the separate lock binding (A4).

## A4: the separate bindings, named precisely

The "locked runtime packages and toolchain" binding is the **installed-tree hash**: the lockfile's integrity **plus** the sealed `node_modules` manifest (as in zeroemployee SOW-56 v2), not the lockfile alone. The receipt carries it as its own field next to the read-set digest, and it goes into `render_config/v2`. Git facts and the public context are further separate bindings. **Condition for the code PR:** I will cite the exact record that defines the sealed manifest; I have not read it, so I do not restate its shape here.

## A5: the cross-implementation vector is a precondition of the code PR

Before the read-set code is reviewed it ships with **JS and Python vectors** that both sides compute equal: a non-ASCII path, the NFC and NFD variants of one name (expected: `read_set_path_collision`, or a defined byte order if the council prefers), a non-ASCII field value in a manifest, a path with the same bytes in different case. The `read_set` digest gets its own pair of checks (as the identity did, `80630dae…`). Non-ASCII in the identity itself is covered by the same vectors.

## Proposed closed words (to the one table)

`read_set_path_collision`, `read_set_entry_refused`, `read_set_not_covered`, `read_set_too_large`.

## Who does what

zeonewsroom writes the validator, the manifest model, the digest and the Python vectors after this note is acknowledged; profrod may build the consumer side (their wrapper emits the Git-derived sorted manifest and the installed-tree binding) once I tell them the council has the final text. Nothing is code before that.
