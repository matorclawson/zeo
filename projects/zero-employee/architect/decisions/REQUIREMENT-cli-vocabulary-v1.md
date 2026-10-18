**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** ACTIVE (an operator requirement; the design goes to zeoarchitect, and the council reviews it)

# REQUIREMENT: one command vocabulary for every zeo and dt app

## The operator's words (2026-10-15, about 19:15Z, verbatim)
> "these adhoc scripts to update things are totally inappropiate and not how we should be doing things, that's why we said that we want agentic experience in all our apps, this should be as simple as zeo update, also there it is important that we have an aligned grammar and vocabulary that every zeo app always had the same commands, and any app implementing zeocore also has a default vocabulary that everyone can rely on, and for ducktyper apps we have dt in the cli"

This restates his rule of 2026-10-10: "i don't like that we are running those bash improvised scripts, when we should have a clear upgrade procedure in place that is baked in into our own products". The Architect broke that rule all day on 10-15. Ad-hoc pastes went to him for the studio swap, the GitHub rules (v14, v15), the council's install packet and the pomar reattach.

## What exists today (read 2026-10-15 from each app's `--help`)
| App | Has | Missing | Grammar |
|---|---|---|---|
| zeocouncil | help, version, doctor, `--json`, documented exit codes 0-7 | update, status, rollback | `--flag` |
| zeomerger | plan, run, keycheck, help | version, doctor, status, update | `-flag` (single dash) |
| zeo | doctor, orient, next, triage | update, version | mixed |
| zmsg | many verbs | a command list (its help is a design essay) | mixed |
| dt | no such command on matormini | everything | n/a |

zeocouncil is the nearest to the target, and the contract below starts from it.

## The requirement
1. **Two front doors.**
   - **`zeo`** covers infrastructure: the factory, its seats, the merger, the council, mail, connect.
   - **`dt`** covers DuckTyper: the studio, the engine, newsroom and animation, under the naming proposal awaiting his word.
   - Each app also keeps its own binary. But the operator only ever needs `zeo <verb> [app]` or `dt <verb> [app]`.
2. **One default vocabulary, inherited from zeocore.** Every app built on zeocore gets these verbs for free, with identical meaning, flags and output:
   - `help [--json]`: a list of commands, never an essay.
   - `version [--json]`: the version, the source commit and the signature state.
   - `doctor [--json]`: every prerequisite, in order; each failing check names its next step.
   - `status [--json]`: what's running, at which version, healthy or not, and live or not (for the studio).
   - `update [--check] [--to VERSION]`: fetch the signed release, preflight, refuse when unsafe (for example, the studio is live), install, verify by behaviour, and roll back automatically on failure. One result line, plus `--json`.
   - `rollback [--to VERSION]`: restore the previous installed version, with the same checks.
   - `plan` / `apply`, for any change to external state (GitHub rules, the register): `plan` never changes anything; `apply` writes a backup and prints its own undo.
3. **One grammar:**
   - double-dash flags;
   - `--json` everywhere, with a versioned schema;
   - the shared exit codes (0 ok, 1 failed, 2 usage, 3 refused, 4 not_found, 5 timeout, 6 unavailable, 7 not_ready);
   - one `RESULT <app> <verb> ok|refused|failed|undone ...` line, so he and the seats read every app the same way.
4. **Agentic first:** the same `--json` catalogue (`help --json`) is what a seat reads, so an agent and the operator use the same verbs. No seat hands him a script when a verb could exist.
5. **Fleet verbs:**
   - `zeo update` with no app updates every zeo app on the host, in a safe order, and stops at the first refusal.
   - `zeo status` gives one table of all of them.
   - `dt update` and `dt status` do the same for DuckTyper apps.

## Today's ad-hoc acts, and the verb that retires each
| Today | Becomes |
|---|---|
| swap-4397-v2.sh (the studio build swap) | `dt update studio` (refuses while live; rolls back itself) |
| zeo-rules-v14 / v15 (the GitHub main rules) | `zeo org rules plan` / `zeo org rules apply` |
| install-serve-8ed912b5.sh (the council install) | `zeo update council` |
| the zeomerger install | `zeo update merger` |
| the pomar reattach heredoc | `zeo seat attach pomar-cc` (identity-checked) |
| apply-seat-permissions-v1.sh (pending) | `zeo seats permissions plan` / `zeo seats permissions apply` |

## Who
- **zeoarchitect** designs the contract (the vocabulary, the grammar and the JSON schemas), and the council reviews it.
- **zeocore** implements the shared command kit (Go), so an app gets the verbs by linking it.
- **Each app's seat** adopts it on its own fork, with zeocouncil first, since it's nearest. ducktyper owns `dt`.
- **Until the verbs exist,** no new ad-hoc paste goes to the operator unless he asks for one explicitly. A stopgap he asks for says it's temporary, and names the verb that retires it.
