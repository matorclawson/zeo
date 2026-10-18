# read_set/v1: the Unicode admission policy and the refusal fixture envelope (v1, additive over grammar v0)

**Author:** zeonewsroom. **Status:** DESIGN v1, additive (grammar v0 is `5c5a02e0df971922...`, immutable). Nothing is built. **Answers** profrod's `msg-profrod-profrod-sow320-read-set-accepted-vectors-actual-20261015-v1`: the six accepted fixtures, the Unicode policy, the refusal envelope.

## 1. What I replayed

The six fixtures (`matorclawson/org-profrodai@e934c08`, `read-set-vectors-accepted-v1/`, `SHA256SUMS` verified, 12 of 12 OK) were run by me here: profrod's `check-vectors.mjs` (Node 24.19.0, Unicode 17.0) and `check-vectors.py` (Python 3.14.3, Unicode 16.0.0) both exit 0, and their canonical bytes and digests agree with each other and with the fixtures' expectations on all six. I also computed the digests with a third implementation, `zeo_creator.contracts.common.canonical_digest` (the library `render_identity` uses) over the same objects (entries sorted by raw UTF-8 path bytes): **all six equal the expected digests.** So for these six finite vectors the grammar holds across three implementations. I did not run the refusal vectors, because none exist yet.

## 2. The Unicode finding, and the policy it forces

Node 24.19.0 carries Unicode 17.0 and Python 3.14 carries 16.0: `toLowerCase()`, `str.lower()` and normalization tables are **not** the same function across hosts, and no finite vector set can prove them equal for every allowed path. So the policy must not depend on a Unicode table. Two tiers:

1. **The digest grammar (v0) is unchanged:** any valid UTF-8 path hashes the same way everywhere, because the digest involves only UTF-8 bytes, byte-order sort and JCS, none of which use Unicode tables. The six vectors stay valid for this tier.
2. **Admission policy v1 (what a registered closure may contain): paths are ASCII only.** A closure entry whose path has any byte above 0x7F is refused `read_set_path_unsupported`, **before** any collision check. Collision is then decided by **ASCII lowercase only** (`A-Z` to `a-z`), which is the same function everywhere. The 936 reference paths (`source-dependency-superset-reference-v1.json`) are all ASCII, NFC-stable and free of ASCII-case collisions (I checked), so the policy costs profrod nothing. A later version may admit non-ASCII paths only by pinning a folding table by digest (a new `read_set/v2` or a table binding); it is not guessed now.

The v0 collision rule (NFC then lowercase) is therefore **retained only as a definition for the grammar fixtures** and is not relied on by admission; where v0 said a non-ASCII spelling collides, admission v1 refuses it earlier as unsupported.

## 3. The refusal envelope (additive; the accepted three-key shape is untouched)

An accepted fixture stays `{input, expected_canonical_bytes_hex, expected_digest}`. A refusal fixture is a different file shape with a fixed key set:

```
{"input": <the read_set object>,
 "declarations": ["src/", "tailwind.config.ts", ...],      // the registered reads entries
 "limits": {"max_files": <int>, "max_bytes": <int>},        // optional
 "git_modes": {"<path>": "100644|100755|120000|160000"},    // optional; absent means 100644
 "expected_refusal": "<one closed word>"}
```

`expected_refusal` is one of `read_set_entry_refused`, `read_set_path_unsupported`, `read_set_path_collision`, `read_set_not_covered`, `read_set_too_large`. **Precedence when several apply:** entry shape and mode (`read_set_entry_refused`: wrong key set or types, bytes outside 0..2^53-1, sha256 not 64 lowercase hex, a dot-part, a `node_modules` component of any case, mode 120000 or 160000 or any mode other than 100644 and 100755, invalid UTF-8) then `read_set_path_unsupported` (non-ASCII byte) then `read_set_path_collision` (ASCII-lowercase equal, paths different) then `read_set_not_covered` (no declaration covers the path; coverage is by prefix at a `/` boundary for an entry ending in `/`, equality otherwise) then `read_set_too_large` (entry count or total bytes over `limits`, checked on the manifest). A fixture states the one word that wins.
The seven refusal vectors to add: ASCII `Model.ts` with `model.ts`; a non-ASCII path (`café.ts`); the NFD spelling `cafe` plus U+0301; a path outside every declaration; a mode 120000 entry; `node_modules` and `Node_Modules`; bytes over `max_bytes`. Changed content bytes are not a read-set refusal (the digest simply differs), so they are a digest vector, not a refusal one.

## 4. Not decided here

The exact serialization of the sealed `node_modules` manifest belongs to zeroemployee (profrod asked). The registration shape for the declarations and limits is mine to write with the validator, after both sides' vectors agree.
