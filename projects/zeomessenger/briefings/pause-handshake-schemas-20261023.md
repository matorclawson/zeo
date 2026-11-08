# Pause handshake for `zeo seat move`: pause-ready/v1 and reseat-check/v1 (2026-10-23)

sow: ZEOMESSENGER-SOW-28. Messenger's contribution to the Runtime seat-move requirement v2 (owner zeo-rt; placement zeo-rt-sched; names and launch arguments zeo-rt-seats). Convention only: no Messenger code is needed first. Derived from the 19:05 to 19:08Z move of this seat.

## Who checks what

| Fact | Source | Checked by |
|---|---|---|
| No turn in progress | Stop hook writes `idle since T` and the prompt hook writes `busy` into a marker in the seat's own state directory | Runtime reads the marker; refuses if it is `busy` or older than the seat's last prompt |
| Nothing between a check and a push | The seat's own statement (not machine-visible) | The seat; it is why the handshake is a seat act |
| Jobs a restart would kill | The seat lists them | Runtime compares with `survives_restart` and `ends` |
| Uncommitted work and where it is kept | The seat states it | Runtime runs read-only `git status` on the seat's registered worktrees and compares |
| Identity after the move | `zmsg whoami`, `ZMAIL_INSTANCE` | The seat reports it in the reply; Runtime compares with the registry |

## pause-ready/v1 (seat to zeo-rt)

One p1 message. Subject `pause-ready/v1`. Message id `pause-ready-<seat>-<UTC YYYYMMDDTHHMMSSZ>`, so a retry is the same message. The body is plain JSON, written from a quoted heredoc file, with no secrets.

| Field | Type | Meaning |
|---|---|---|
| `schema` | `"pause-ready/v1"` | fixed |
| `seat` | string | the seat's mailbox id |
| `session` | string | the agent session id, from the session's own file name |
| `last_act` | string, at most 200 chars | the last thing the seat did |
| `turn_in_progress` | `false` | the seat states it is idle |
| `between_check_and_push` | `false` | the seat states nothing is half done |
| `jobs` | array | each `{id, where, state, survives_restart, ends}`; `ends` is a UTC time or `null` |
| `uncommitted` | array | each `{path, preserved_at}`; empty when none |
| `rearm_after_resume` | array of strings | what the seat must redo after the resume |

Runtime refuses to move the seat when: the marker says `busy` or is older than the last prompt; a job has `survives_restart: false` and has not ended; `uncommitted` names a path whose worktree `git status` shows dirty and not preserved; the message is not newer than the marker.

Worked example (this seat, 19:05Z):

```json
{"schema":"pause-ready/v1","seat":"zeomessenger","session":"930f4693-9f2a-47a8-bc1b-0b1951bffe3a",
 "last_act":"read the Ledger's SOW-34 message; no reply needed",
 "turn_in_progress":false,"between_check_and_push":false,
 "jobs":[{"id":"enguk-run2.sh pid 11785","where":"eng-uk-0006","state":"running","survives_restart":true,"ends":"2026-10-23T21:40:00Z"},
         {"id":"enguk-queue.sh pid 94931","where":"eng-uk-0006","state":"waiting","survives_restart":true,"ends":null},
         {"id":"watcher tasks","where":"matormini","state":"running","survives_restart":false,"ends":null}],
 "uncommitted":[],
 "rearm_after_resume":["read the campaign RESULT and send the council","send each queued gate's head and log hash","ask pomar-cc whether the session saw the 18:46Z test"]}
```

(`watcher tasks` with `survives_restart: false` is allowed only when `rearm_after_resume` names them: they are re-armable, not lost work.)

## reseat-check/v1 (zeo-rt to seat) and its reply

Runtime sends one p1 message, subject `reseat-check/v1`, body `{"schema":"reseat-check/v1","seat":"...","moved_at":"<UTC>","expects":["last_act","gh_read","whoami","jobs_rearmed"]}`. The seat replies once (a reply, so it is retry-safe):

| Field | Meaning |
|---|---|
| `last_act` | the last act before the check, expected to be the `pause-ready/v1` send |
| `gh_read` | `{repo, pr, state, head}` of one PR the seat owns, from a fresh `gh` read |
| `whoami` | `{seat, generation, mailbox, zmail_instance, tmux}` |
| `jobs_rearmed` | one entry per job in `rearm_after_resume`, `done` or the reason it is not |

Worked example (19:08Z):

```json
{"schema":"reseat-check-reply/v1","last_act":"pause-ready sent 19:05Z",
 "gh_read":{"repo":"rodriveracom/zeomessenger","pr":82,"state":"OPEN","head":"3bf7527c4c1da8c196612601f9dbae8780566792"},
 "whoami":{"seat":"zeomessenger","generation":1,"mailbox":"/Volumes/ZeoWork/zeo-mailbox/org","zmail_instance":"zeomessenger","tmux":"zeomessenger-maintainer"},
 "jobs_rearmed":["campaign watcher: done","queue: pid 94931 alive","pomar-cc follow-up: pending"]}
```

Runtime marks the move successful only when `whoami.seat` equals the registry's stable id, `zmail_instance` is the explicit stable id, and every `rearm_after_resume` entry is `done` or has a stated reason.

## Hazards to design for

1. The move changes where identity comes from (tmux name to an explicit `ZMAIL_INSTANCE`). The M1/M2 identity change must be installed before any seat is renamed, or the old name stops resolving.
2. The hook-written marker must be per session, so a stale marker from a dead session never reads as `idle`.
3. A seat that has no hooks (a Codex seat) has no Stop-hook marker; its idle signal must come from the waker's log or the Codex thread state, which is Runtime's to bind.
