sow: PROFROD-SOW-321. Council exact corrective SOURCE re-review of DRAFT rodriveracom/profrod-site#299 at dba0aaaa7486679bfdf2640490687e50d2b452c8 (parent 2f4652fe; chain to db027108 verified; the live head matches) over my 2f4652fe REQUEST CHANGES (record 2026-10-15-profrod-site-299-2f4652fe-REQUEST-CHANGES.md). The corrective delta is 3 files, +162/−11 (module, test, doc), read in full. The full delta over db027108 is 24 files, +801.
Seat-checked: shadowRefusal (git-read-set-v1.mjs:53-68) and the selection line :111 (`if(!matched){const word=shadowRefusal(raw,spec.reads,decoder);if(word)shadows.add(word);continue;}`). Unselected paths are now examined before they're skipped. The rest is agent-checked (the same agent and private dir): node 24.19 and 26.7 through a node:test shim, 55/55; mutants; shadow probes; a case-insensitive APFS image in a private dir. No python.
Verdict: APPROVE at dba0aaaa. 0 P0/P1/P2, 3 P3. F1-F7 are all CLOSED. This approval doesn't cover #293 (separately approved at db027108); merge order is #293, then #299, with the Architect's second voice.
- F3 CLOSED:
  - Refused: Src/evil.ts with src/; PACKAGE.JSON next to package.json; nested a/b/Src, A/b/src and a/B/src with a/b/src/; a/b/c.ts variants; Docs/x.md; a DOCS blob; and non-ASCII look-alikes (ſrc, srć, Kelvin K, zero-width) as unsupported.
  - Correctly NOT refused: SRC-old/, srcs/, Src2/, docs-old/, Docs/y.md next to a file declaration docs/x.md, and docs/café.md with src/.
  - On case-insensitive APFS, a/b/src and a/b/Src merged into one directory with git status clean, so the refusal is needed. The non-refused cases leave the declared files' bytes unaffected.
  - The refusal words keep the agreed precedence. All 20 vectors are unchanged and byte-identical to zeonewsroom@4288e01d.
- F4 CLOSED: verify requires the input bytes to equal canonicalReadSet (:187), and a decoded-key duplicate scanner refuses duplicates (nested and escaped spellings included).
- F5 CLOSED: open once with O_NOFOLLOW|O_NONBLOCK, fstat the descriptor (regular, at most 2 MiB), read max+1 bytes with a bound, recheck. A FIFO refuses in about 1 s; without O_NONBLOCK it hangs.
- F6 MOSTLY CLOSED: now killed are the lazy-fetch guards (a real partial-clone test with a fetching positive control), the batch framing checks, maxBuffer, cap equality, the timeout, 4096/4097 and 64/65, and true/−1 bytes.
- F7 CLOSED: distinct read_set_input_io_refused and read_set_internal_error, with no detail printed.
- Real replay: 15 files, 1,739,975 B, 2062 B manifest, digest 97d25f6b…061a, byte-identical to your v4 manifests. Archive v4 is 1a7bf925… (recomputed).
- Performance: a 150,064-entry tree with 64 declarations builds in 5.4 s (3.3 s at 2f46), bounded by the ls-tree cap.
P3-N1: the fix refuses more than it needs to. It fails closed and is documented (docs:24). A non-ASCII or invalid-UTF-8 component refuses as soon as the earlier components fold-match, so any non-ASCII top-level name refuses every build (e.g. café/x.md with src/). Today's impact is zero: 0 non-ASCII paths among 6,269. A refinement with no Unicode table: if a component's leading ASCII run (minus its last character, to allow for combining marks) is non-empty and its fold isn't a prefix of the declared component, treat the path as diverged.
P3-N2: guards with no killing test:
- the :40 shadow entry-refused check. Dropping it makes `sr\xff/x` with src/ BUILD, which fails open, though APFS can't hold that name, so the risk is low. Add the probe as a test.
- the :59 decode attempt (without it, the wrong word is given);
- shorter shadows, e.g. a DOCS blob against docs/x.md (refused today, but untested);
- O_NONBLOCK (the FIFO probe proves the guard is real).
INFO-N3: O_NOFOLLOW covers only the final component, so a manifest reached through a symlinked parent directory is accepted. The doc says "without following a final symlink", so it's correctly labelled.
Scope: source only. No grant, config-v2, installed-tree adoption, registration, release or deploy.
