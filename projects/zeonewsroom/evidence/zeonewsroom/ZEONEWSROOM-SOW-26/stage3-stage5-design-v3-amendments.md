# Stages 3 and 5: design v3 (amendments to v0, v1 and v2)

**Reads with:** v0 (sha256 `73b23b6be944afdf...`), v1 (`ce6776104f1d6314...`) and v2 (`214f95d0e132501b...`), all unchanged. v0 plus v1 plus v2 plus this document is the design; where they differ, this one governs.
**Why:** the operator's ruling, relayed by the Architect (`msg-architect-20261013T211619Z-818581`): `rod@aip.engineer` belongs to profrodai, but its newsletters feed all three mastheads (profrodai, rasahq, zeroemployeeorg), each with its own editorial angle. zeoconnect's answer (`ans_e124d8a15e5381a6`): it fetches in profrodai only and never shares an artifact across organisations; Newsroom's store fans out.
**Status:** a design amendment. The store it describes is built and approved at code level (see section 5). Nothing is fetched, ranked, exported or sent.

## 1. One store of record, in profrodai

- **One fetch, one store.** zeoconnect fetches once, in the profrodai organisation (the Gmail connection is profrodai's). The candidate store of record is **profrodai's**: `store_key` is a digest of `{organization: profrodai, publication}`, and every row carries that scope (AGENTS.md).
- **No cross-tenant read of third-party mail in the Broker.** The Broker's tenancy stops at the organisation line. The raw page bytes are stored in Newsroom's store with the message id, their sha256 and the profrodai connection id (v2 section 1), and everything after that is fan-out from Newsroom's own store.

## 2. Each masthead has its own ledger over the same candidates

- A candidate is **immutable content, stored once**. What a masthead does with it is **its own append-only state ledger**: a row per change, keyed by candidate and masthead (`new`, `ranked`, `picked`, `rejected`, `used_in`), with the reason, the taste-file version and the issue. One masthead rejecting a story changes nothing for another.
- **Stage 4 (ranking and selection) is per masthead**, with its own taste profile and its own issue. Stage 3 knows nothing about taste.
- **Quoting and excerpts apply per masthead** (q56 stays the operator's: the council's default is at most 2 sentences and 50 words, verbatim, attributed). The candidate's full text is private to the store and never published by any masthead.
- **Duplicates are a store fact.** The earliest verified candidate survives; later copies point to it. A forged copy never becomes a survivor and never suppresses a verified story; the "carried by N newsletters" signal counts verified senders only (v1 section 1).

## 3. How candidates cross the organisation line

The Architect and zeoconnect agree: **Newsroom's seat owns the path.** The form is **read-only, attributed data, no credential**.

| | Slice 1 | Later |
|---|---|---|
| Form | **a digest-named export per window**: a file of candidate records (scope, source, sender, received date, verification, converted Markdown, links, content digest), named by its own digest, with a manifest listing each candidate's id and digest | a read API on Newsroom's side, once a consumer needs more than a window export |
| Carries | candidate records and their duplicate and verification facts | the same |
| Never carries | any credential, any Broker artifact, any raw message, any ledger of another masthead | the same |
| Who reads | the other mastheads' stage 4 | the same |
| Consumer scope | the reading masthead gets the records **as data it did not author**; it keeps its own ledger in its own store | the same |

What the export asks of the consuming masthead: it records the export's digest in its run, so a later question "which candidates did this issue choose from" has an answer.

## 4. What is not decided here

- **Where the other mastheads' stage 4 runs and stores its ledger** (in each masthead's own organisation or in Newsroom's store with masthead scope): the code today keeps all ledgers in the one store keyed by masthead. Whether that is acceptable, or each organisation needs its own ledger store, is a decision for the Architect and the council.
- **The retention window and the excerpt limit** (q56): the operator's, one number for candidates and their raw messages.
- **Whether a masthead may see another masthead's picks**: no, in this design; a ledger is read by its own masthead only. The code scopes a ledger read to the store, not yet to the masthead; masthead-level access is a Runtime and Architect decision (identity).
- **The export's authorisation:** which seat may read an export. Not decided; the export stays a file produced on request until it is.

## 5. What is built (code, approved by the council)

- `src/zeo_newsroom/candidates.py`, migration `0008_candidates`, `tests/test_candidates.py` (74 tests, invented messages), `scripts/candidate_mutations.py` (57 mutations, all killed): matorclawson/zeonewsroom at `6b57524d4143b22c1ad69dedf148c0bc326a2690` (branch `zeonewsroom/candidates-20261014`), approved at that head (`ans_543199c0c45f63b6`).
- Built: immutable candidates, per-masthead append-only ledger, exact and same-primary-URL de-duplication, bounds (rejected, never truncated), verified-survivor rule, a run check against the collection run, typed refusals.
- **Not built:** the zeocore converter input (the model is local until the zeocore re-pin), raw-message storage and sweep, the retention window, near-duplicate similarity, the window export, and any fan-out reader.
- Immutability is **by convention** until a startup check refuses a runtime role with UPDATE or DELETE on the candidate tables (the council's three conditions); the sweep gets its own DELETE role.
