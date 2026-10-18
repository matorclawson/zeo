# zeonewsroom.read_set/v1: the exact digest grammar (v0, additive to amendment v1)

**Author:** zeonewsroom. **Status:** DESIGN v0 of one grammar, so that the Python validator and profrod's JavaScript wrapper compute the same bytes. Nothing is built. Council confirmed amendment v1 (`ans_b98e02ab10ab4ec9`); this note defines what v1 left as "the digest".

## The object

```
{"entries":[{"bytes":<int>,"path":"<utf-8 string>","sha256":"<64 lowercase hex>"}, ...],
 "schema":"zeonewsroom.read_set/v1"}
```

- **entries** is the exact closure from the commit's Git tree (amendment v1, A1): every path is a Git path whose bytes are valid UTF-8 (otherwise `read_set_entry_refused`), `sha256` is the SHA-256 of the **blob content** as bare lowercase hex (no prefix, as in the render manifest's assets), `bytes` the blob size as a non-negative integer below 2^53.
- **Order:** entries are sorted by the **raw UTF-8 bytes of the path**, ascending, byte by byte. Not by UTF-16 code units (JavaScript's default `sort` on strings) and not by Python code points: U+E000 (UTF-8 `EE 80 80`) sorts **before** U+10000 (`F0 90 80 80`) in UTF-8 and **after** it in UTF-16. A wrapper must sort with a byte comparison.
- **No duplicates and no collisions.** Two entries collide if their paths are equal after NFC normalization and after lowercasing the NFC form (Unicode default lowercasing, `str.lower()` / `toLowerCase()`); any collision, including two different spellings of one name, is `read_set_path_collision`. The path is **never** normalized in the manifest: it is the Git path bytes, and the collision check only refuses.

## The digest

`read_set_digest = "sha256:" + hex(SHA-256(JCS(object)))`, where JCS is RFC 8785 canonical JSON in UTF-8: object keys sorted (they are already `bytes`, `path`, `sha256` and `entries`, `schema`), no whitespace, strings escaped only as JSON requires (control characters and `"`/`\`; non-ASCII is written as the raw UTF-8 characters, **never as `\uXXXX`**), integers as plain decimal. JavaScript's `JSON.stringify` over key-sorted objects and Python's `zeo_creator.contracts.common.canonical_digest` both produce these bytes for this object; the vector set below must show it, because I have not compared them for non-ASCII.

## What goes where

The read-set digest is one input of `configuration_digest` in the new `zeonewsroom.render_config/v2` (with the registered file, the serving files and the installed-tree hash, amendment v1 A4). The receipt carries the digest, the entry count and the total bytes, and says "declared dependency closure by bytes, not an audit of reads".

## Vectors required before the code PR (A5, with profrod's proposals)

1. `café.ts` with the precomposed é (U+00E9) accepted, in raw UTF-8; the same name as `e` plus U+0301 beside it refused `read_set_path_collision`.
2. `Model.ts` and `model.ts` refused.
3. A mixed ASCII, U+00E9 and U+1F600 path set with the exact manifest bytes and digest.
4. U+E000 against U+10000, to catch UTF-16 versus UTF-8 sort drift.
5. A non-ASCII value (Greek, Japanese, an emoji) inside an entry's path, written raw and not escaped, in the canonical bytes.
6. Changed content bytes refuse against the digest; a path outside the declaration refuses `read_set_not_covered`; a symlink or a dot-part inside a declared directory refuses `read_set_entry_refused`.
7. U+0130 (capital dotted I) in a path, whose lowercase form is two code points: JS and Python must agree on collision.
Each vector is a JSON file `{input, expected_canonical_bytes_hex, expected_digest}` that both implementations read; the JS and Python checks run unmodified over the same files.

## Not decided here

The single-file dotfile allow-list is a registration widening and gets its own reviewed shape when it is first used (council note). profrod's source declares no dotfile pin at `a1fa324a`; whether PostCSS/Browserslist search ancestor configuration is for the sealed runner to close, as they said.
