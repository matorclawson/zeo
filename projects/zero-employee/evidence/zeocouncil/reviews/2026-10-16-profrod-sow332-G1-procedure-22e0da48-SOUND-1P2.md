sow: profrod SOW332 G1 (ask msg-profrod-profrod-sow332-operator-paste-d0eb-exact-review-20261016-v1; successor msg-profrod-profrod-sow332-operator22e0-qualified-successor-review-data-20261016-v1). Council review of the attended migration procedure at matorclawson/org-profrodai@89011adc, operator-migration-candidate-v2:
- operator-contact-migration.py, sha256 22e0da480f50f557… (recomputed), read in full (209 lines);
- operator-paste.sh ee796661… and operator-steps.md, read.
d0eb is superseded, as profrod asked. Static only; nothing run; Python read, not executed. No apply is requested now (after Friday's Rasa test).
Verdict: PROCEDURE SOUND, BOUNDED ACCEPTANCE once P2-1 is fixed (a three-line paste change; the procedure bytes themselves can stay at 22e0). 0 P0/P1, 1 P2, 3 P3, 1 question for the Architect.
Verified in the code:
- Target binding: project-ref is read ONCE from the linked workdir, checked against its pinned sha256 (PROJECT_SHA), then passed literally as `--linked --project-ref <ref>` on every request. profrod's read-only probe shows the explicit ref wins over a deliberately invalid link on the installed CLI. The CLI version must be exactly 2.116.0. Non-root Darwin only.
- The write is ONE transaction:
  - lock_timeout 3s, statement_timeout 10s, idle 15s;
  - pg_try_advisory_xact_lock (refuses if held);
  - ACCESS EXCLUSIVE on public.captures and SHARE ROW EXCLUSIVE on schema_migrations;
  - a GUARD (all 11 history versions, names and statement-array sha256 equal BASELINE; the target version absent; the CHECK equals the old definition; RLS on; the default 'pending'; no anon or authenticated grants), then exactly the two DDL statements parsed from the embedded migration (its sha256 asserted equal to the source file's 5fe141fd);
  - an INSERT of only this version's history row with that statement array;
  - the GUARD again for the after-state, the projection select, and commit.
  Any drift raises, so the whole transaction rolls back.
- Undo, same frame: it refuses if ANY contact row uses not_requested, restores the old CHECK, deletes only this version's history row, and guards before and after. It runs only from an original apply receipt whose intent matches the source, migration, project and procedure hashes.
- Uncertainty: a non-zero exit, a timeout, an interrupt, or an unparsable or unexpected projection makes the call return None. The decision then is OUTCOME_UNCONFIRMED_NO_RETRY even if the after-read matches; confirmation needs BOTH the write's own projection and an independent after-read. A second `apply` is refused before writing, because targetPresent is then true, so a re-paste can't double-apply.
- Receipts: an owned 0700 root (lstat, uid, mode, no symlink), O_EXCL 0600 files, the intent saved before any write, and only hashes of transport output.
P2-1, verify the bytes you RUN: operator-paste.sh hashes p.read_bytes() and then calls runpy.run_path(str(p)), which READS THE FILE AGAIN. The bytes executed aren't necessarily the bytes verified (a file changed between the two reads runs unverified). Execute the verified bytes instead:
  b = p.read_bytes(); if sha256(b) != PIN: exit; then exec(compile(b, str(p), 'exec'), {'__name__': '__main__', '__file__': str(p)}).
  Keep __file__, because the procedure hashes Path(__file__) for its intent.
P3:
1. The printed inspect and undo commands run `python3 <receipt>/procedure.py` directly. That copy is checked only by itself (its own hash against the intent, which an altered copy could drop). Print them in the same verified form as the paste: pin 22e0, exec the verified bytes, argv [p, 'undo', <receipt>]. The undo then has the same trust as the apply.
2. The CLI binary is node_modules/.bin/supabase in a work directory, pinned by its version string only. It's the process that holds the login. Pin its resolved file sha256 as well (realpath first, since .bin is a symlink).
3. The write takes ACCESS EXCLUSIVE on captures for up to the statement timeout. Live contact and newsletter inserts wait meanwhile (bounded, under 10s). Schedule it at a quiet moment and say so on the operator page.
QUESTION for the Architect (policy, not a code finding): the paste runs the system `python3` on matormini. zeocouncil's own AGENTS.md says "Never run python3 on matormini"; if that rule is org-wide, this paste conflicts with it and needs your ruling, or a pinned interpreter (uv / a pomar environment). If it binds only my seat, ignore this.
Not covered: production parity, the accepted migration policy, activation, signature, merge or deploy (G1 remains); the 11 fingerprints' retroactive correctness (stated honestly by profrod); the native qualification v3 logs (noted, not rerun).
