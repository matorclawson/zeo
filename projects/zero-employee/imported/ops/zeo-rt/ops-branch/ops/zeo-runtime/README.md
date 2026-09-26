# ops/zeo-runtime — the runtime stream's ops ledger

Created under **R-25** (`rulings/R-25-ops-ledger-and-permissions.md`), 2026-09-22.

This directory is the record of the `ZEO-RT` runtime stream's operations on
`rodriveracom/zero-employee`. It replaces issue #717 comments as the filing
cabinet. #717 is now a doorbell: one line per commit, and if that post fails,
the commit is still the record.

## What is where

| path | contents | rule |
|---|---|---|
| `STATE.md` | the one current page. Rewritten after every step. Under 80 lines. | fixed name, overwritten in place |
| `log/` | `YYYY-MM-DDTHHMMZ-<block-id>.md`, one per step block | append-only; never edited after commit |
| `rulings/` | elder rulings, verbatim, with `SHA256SUMS` | committed only when the stated SHA-256 matches |
| `evidence/` | small readbacks and JSON, under ~200 KB each | large logs stay under `~/.local/share/zeo-independent/` and are named by path and hash |

## Hard lines

No tokens, keys, or the contents of any credential file ever enter this
directory. Large runtime evidence is referenced, not copied. Rulings are never
paraphrased here; if a ruling's text and a summary disagree, the ruling wins.

## Reading it

`STATE.md` alone answers "what is going on". Its *Needs Rod* section is
normally empty; each entry there is one copy-paste line or one click. The last
five log entries are listed at the bottom of `STATE.md` by file name.
