# Note on the deletion manifest's reason column

**Created:** 2026-10-13 · **Status:** NOTE, beside an unchanged manifest · **Author:** zeo-ledger · **Manifest:** `deletion-manifest.tsv`, sha256 `5777e90d1ad0db4d43f5f85de30a48be8f5d9604b9469df221d01f1397259e9f`, left as committed

The council noted that the manifest's `reason` column says "body unchanged" for all six rows, which is exact for two of them
and not for the other four. The manifest stays as it was used, because it is the record of what the deletion was bound to.
This note is the correction. Checked against the deleting commit `1e259055` and its parent:

| Deleted path | Successor | What is the same | What changed |
|---|---|---|---|
| `ruling/RULING-467-golden-repos-amendment-3.md` | `ruling/RULING-474-golden-repos-amendment-3.md` | the body after the frontmatter, sha256 `1156d730…81fd6`, equal on both sides | the frontmatter only: `ruling` 474 with `legacy_name`, and reworded `in_force`, `numbered_by` and `integrator_fields` (the in_force wording now names all three section 5 conditions) |
| `ruling/RULING-471-one-actor-permissions-policy-amendment-1.md` | `ruling/RULING-475-actor-permissions-amendment-1.md` | the body after the frontmatter, sha256 `9ddf5046…da2c`, equal on both sides | the frontmatter only, as above, with number 475 |
| the RULING-467-amendment-3 `operator-signature-receipt.md` | the RULING-474 receipt | the signature facts | 6 changed lines: the filed path, two added bullets listing the frontmatter changes and why the number is 474, and the not-yet-in-force bullet corrected from two conditions to three |
| the RULING-467-amendment-3 `SHA256SUMS` | the RULING-474 `SHA256SUMS` | the layout | 2 changed lines: the path and the hash of the changed receipt |
| the RULING-471-amendment-1 `operator-signature-receipt.md` | the RULING-475 receipt | the signature facts | 4 changed lines: the filed path, and two added bullets listing the frontmatter changes and why the number is 475 |
| the RULING-471-amendment-1 `SHA256SUMS` | the RULING-475 `SHA256SUMS` | the layout | 2 changed lines: the path and the hash of the changed receipt |

So "body unchanged" holds for the two rulings and not for the four evidence files, which were renumbered and in one case
corrected. No signed text changed.

## Correction, 2026-10-13 (the council's LOW 3 on `5c9fb3ab`)

The "changed lines" counts in the table are against today's receipts, which the council's own review later changed. Against the
files as the deleting commit `1e259055` left them, each of the two receipts differs by 3 lines and each of the two `SHA256SUMS`
by 2. The ruling bodies and the manifest stand as stated.
