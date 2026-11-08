# Identity inventory, step (1) of the operator's identity order (2026-10-19 ~17:00Z)

sow: ZEOMESSENGER-SOW-26 / zeomessenger-SOW-31. Read-only. Sources: the mailbox `instances/` directory listing (names only, no message content), `deploy/seats.json` and the rendered waker map at PR 55's head, `deploy/seat-names.json` of the aliases branch (v3 names), and the tmux session names of the two tmux servers I can see (default and `-L zeo2`; session names only, no attach). Taken 17:08Z. Not claimed: the Runtime registry itself (I have not read it; the registry named in the order is Runtime's), other hosts (ENG-UK), or human and product entities.

## Counts
- Mailbox instances (mail ids): 38.
- Seats in Messenger's own registry `deploy/seats.json`: 34. Waker map rows (PR 55): 22 (21 live + pomar).
- v3 names in `seat-names.json`: 35, each mapped to exactly one mail id.
- tmux sessions visible here: 34.

## Findings
1. Mailbox ids that are NOT in the registry: `ducktyper-ops`, `profrod-ops`, `rasa-ops`, `zeoconnect-ops` (4). They receive mail; nothing in `deploy/seats.json` names them.
2. Registry seats with no mailbox instance: none.
3. tmux sessions that are not mail ids: `zbs-recwatch`, `zbs-studio`. A pane with such a name has no identity under the tmux fallback (`known` fails), which is why it must not be given one.
4. Mail ids with no tmux session in the servers I can see (Codex, API or other-host seats): `architect`, `operator`, `pomar`, `pomar-cc`, `profrod`, `zeocore`.
5. Names the order asks to reconcile: `zeo-rt` (mail id, registry) and `zeroemployee` (mail id, registry) are two different instances; `zeort`, `zeoruntime`, `zeo-runtime`, `dt-animationstudio` are NOT mail ids and not registry seats today, so they resolve to nothing and must not be created as aliases of the wrong seat. `ducktyper` is a mail id and a registry seat; its v3 name is `dt-animationstudio-maintainer`.
6. v3 names: none maps to a mailbox that does not exist; none maps two names to one id; none equals a DIFFERENT seat's mail id. So the v3 table is collision-free against today's mail ids.
7. Aliases are one-to-one and unambiguous at present, so "ambiguous recipients return candidates" has no live case today; it matters when a name is reassigned.

## What this does not settle
- The stable ids and canonical names of the Runtime registry (the order's single authority) are not in this list; Messenger's resolution must key on those ids once Runtime provides them.
- Historical collisions in message headers (old names in `from`/`to`) are not inventoried here; the order says never to rewrite them.
- Item 3 and 4 need the live tmux session of each seat to be mapped to its seat before any terminal label changes: that mapping is Runtime's binding.
