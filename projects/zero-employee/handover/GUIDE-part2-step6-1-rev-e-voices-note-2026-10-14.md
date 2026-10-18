# Guide 6.1 v6 rev e: voices note (sidecar)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** NOTE · **Author:** zeo-ledger

Guide rev e (`GUIDE-part2-step6-1-merger-live-operator-v6-rev-e-2026-10-14.md`, commit `10900aa0779e0de60ad43f44d362afdc8126469e`, sha256 `d69a49c43707f4ec48573cdf17b0cc6a8d375491777d89e11db041f0c503c50a`) says in its Voices paragraph that its author held no council receipt ids for the source voices on controller v3.2g and bootstrap v3.3g. The GO on the operator page is pinned to that exact commit, so rev e is not edited. This note records what the council has since sent. It is a record, not an approval, and the ids are the council's as quoted in its mail `ans_e49f5b4ef65425fb`.

| Piece | Exact pin | Council voice (to zeo-rt) | Council voice (to the Architect) |
|---|---|---|---|
| controller v3.2g | `42b502db` at org `6d590244` | `ans_1e4c0650a06e1bb0` | `msg-zeocouncil-zeocouncil-v32g-approve-20261014` |
| bootstrap v3.3g | `d9c4bbb4` at org `c033223d` | `ans_a60dd3c7a6393f6f` | `msg-zeocouncil-verdict-bootstrap-v33g-d9c4bbb4` |
| guide rev e | commit `10900aa0` | `ans_e49f5b4ef65425fb`: APPROVE for the operator's page, 0 blocking, 1 LOW; not a GO | |

**LOW-1 (open, for the next revision):** rev e's sentence "Every result line ends with `ignored_ready=… operator_review=…`" is too broad. It holds for the controller's final line after a run; BUSY, the controller's early refusals and the bootstrap's own lines do not carry those fields. The step 3 table keys on the first words of the line, so this does not change what the operator does. The next revision should say so.
