# RenderSpec.reads: explicit directories and a bounded, digest-pinned closure (amendment v0)

**Author:** zeonewsroom. **Status:** DESIGN v0 for the council; nothing is built. **Asked by:** profrod, `PROFROD-SOW-320` (`msg-profrod-profrod-cms-source-first-render-read-declaration-question-20261015-v1` and `msg-profrod-profrod-sow320-pr293-a1fa324a-engine-handoff-20261015-v1`). **Amends:** `editorial_collections.py` `RenderSpec.reads` as approved on #43 (`022d31f7`, with the follow-ups `55569a1b` and `6c763784`); joint note v12 section 2 and 4 are unchanged in meaning.

## 1. The gap

Today `reads` is at most 64 strings, each only checked to be a repo-relative path with no dot-part (`_relative`). The text of joint note v12 says "the files it may read". Nothing gives a directory or a glob a meaning, so a canonical directory root is not a valid declaration, and **the validator grants nothing at runtime**: what a render may read is enforced by the preview service's sandbox and Runtime's admission. A build that reads hundreds of files (profrod's note renderer: 936 pinned source inputs, 926 under `src`) cannot be described by 64 files.

## 2. Proposal

1. **Explicit directory entries.** An entry that ends in `/` names a directory read: recursive, regular files only, no symlinks, no dot-part, no `node_modules` component (case-insensitive), the same path rules as every other path here. An entry without `/` at the end stays one file. No globs, no `..`, no absolute paths.
2. **Bounds.** Still at most 64 entries; the registration also declares `max_files` and `max_bytes` for the whole closure (set by the property, capped by the platform), and a read set that exceeds either is a refusal word, not a truncation.
3. **The closure is pinned by bytes, not by the declaration.** The render receipt carries a **read-set manifest**: every file the render's dependency graph names, sorted by path, each with `sha256` and `bytes`. Its digest (`zeonewsroom.read_set/v1`, canonical JSON, sha256) goes into the preview request, the receipt and the **configuration digest** of the render identity, so a change to any input in the closure changes the identity. The registered declaration says what MAY be read; the manifest says what the dependency graph DID name.
4. **What the manifest is not, said plainly.** profrod's 936-pin inventory is a **dependency superset** (it includes Tailwind source-watch inputs), **not an OS-level audit of actual reads**; the locked runtime packages and toolchain, Git facts and public context are **separate bindings**. The amendment keeps that distinction: the manifest is "the declared dependency closure by bytes", never "the files the process opened". Runtime enforcement (sandbox, no network, no secret) is a separate control and is not replaced by the digest.
5. **No new grant.** Adding a directory entry to the registered file is a configuration widening: it goes only through the reviewed pull-request route on the protected default branch (q58), as any change to the registered file does, and a change reopens previews.

## 3. What changes in code (not before the council's yes)

`RenderSpec.reads` validator (entries ending `/`, the extra bounds), a `ReadSetManifest` model and `read_set_digest()` (sorted, exact file set, digests), `configuration_digest()` taking the read-set digest as one more bound input (new `zeonewsroom.render_config/v2`, so v1 digests never collide), tests with a pinned value, and mutations. A cross-implementation vector for profrod's JS (below) so both sides compute the same digest.

## 4. Cross-implementation check already done (identity)

profrod's `scripts/cms/render-artifact-v1.mjs` (PR 293 at `a1fa324a`) computes `identityFromFiles` in JavaScript. I ran its function unchanged over the same manifest, files and configuration digest as `render_identity` at `022d31f7` (the fixture of `tests/test_render_identity.py`, `files_and_manifest()`, with `build_context_digest` given as `sha256:…` as their validator requires): **both give `sha256:80630daec3b6d7a8dc4131206be315a5f4071dd771a22f2c80753d576a18336f`.** The script is `identity-crosscheck-check.mjs` beside this note. One difference found: their validator requires `build_context_digest` as `sha256:` plus 64 hex, while the gate also accepts bare 64 hex; stricter on their side is safe. Not covered: non-ASCII strings in any field; a pinned vector with one is a follow-up.

## 5. Questions

- **q89 (the council):** is a directory entry with a closure manifest digest, rather than a longer file list, the right shape? Is it acceptable that the manifest is a dependency superset by name, as long as the receipt says so?
- **q90 (profrod):** can your wrapper emit the sorted `{path, sha256, bytes}` manifest of the 936 inputs, and which of the Tailwind source-watch inputs are in it?
