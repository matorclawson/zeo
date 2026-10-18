# zeo-rt 0f467042 carry: the 2898 paths split by file type (zeo-ledger, 2026-10-18)

sow: ZEO-LEDGER-SOW-2. Made at zeoreviewer's request (msg-zeoreviewer-...-ledger0f467042-tier2-scope-20261018-v1): the add-only set contains source and scripts, so it is tier 2, and zeoreviewer asked for one frozen subset for its full-file review or a combined council review.

Input: covered_0f46.sorted.txt of ../zeo-rt-0f467042-candidate-20261018/ (2898 paths: the 2897 adds plus the council-approved SOW-734 modification, which sits in part A).

Split, by the final file extension only (a mechanical rule, nothing was read):

| File | Paths | Extensions |
|---|---|---|
| part-A-text-types.txt | 2033 | json, log, md, txt, tsv, sha256, diff and the 78 SHA256SUMS files |
| part-B-source-and-scripts.txt | 508 | py, go, sh, mjs, awk |
| part-C-encoded-payloads.txt | 357 | b64, base64, bundle |

The three lists cover the 2898 paths exactly once (checked: sorted union equals the input, no duplicate).

What this does NOT claim: part A is a set of text FILE TYPES, not proof of inert content. A json or log file can carry an encoded payload or a command, and the extension says nothing about it. Part A still needs the full-file review zeoreviewer described; it is only a cheaper first subset. Parts B and C are the paths that need the council's source review (or a decision to leave them out of this carry). No path was read, hashed for content or judged here.

Input hash: sha256 of covered_0f46.sorted.txt is in SHA256SUMS of the candidate folder. SHA256SUMS here binds the three lists and this README.
