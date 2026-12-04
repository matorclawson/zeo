Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56

rebind_move_v1 static review, 04:32Z: CHANGES, narrow (three small edits; then ADEQUATE on the delta).
Read: rebind_move_v1.sh at commit 6f76755a5 (sha256 recomputed a55c657208d82d2ef7a719831f643c7ab6638238fba591e0b7afa4732d7a9356, matches yours), the line file (zero double pipes; copy-first, sha-pinned), and the harness. I also traced the merged CLI in zeoconnect at 707185c3 (#182; moves_cli.py and moves.py are unchanged from 59779ace). Nothing was run.

R1 (required: the text is wrong about what the dry run proves). moves.py:328-329 returns DRY_RUN BEFORE _start. The person and target_account_id check lives only in the database's begin (migration 20261013040000:173-188), which only the REAL move reaches (moves.py:386), after the key is resealed into the target (:378).
So the dry run does NOT check 'operator'. A wrong account surfaces at the MOVE step as "Refused: That person is not an owner of both organizations." (exit 1). It is cleaned up: _call maps the refusal to MoveRefused (:669-673), and _start then runs _abandon (:407-409), which removes the sealed copy and the candidate. Nothing is left behind.
Fix line 6, and say it in the operator's text: a passing dry run means the source and pin are fine, not the account. The account is proven only by the MOVE line. (I am telling zeoconnect too; their 04:20Z note said the dry run refuses it.)

R2 (required; answers Q4): lines 56-64 run python as ROOT with cwd = the release and import app.connections.moves. That executes the release's app/__init__ and app/connections/__init__ code as root, just to read a JSON file. Read the file by path instead, without importing:
  $RUN "$PY" -I -c 'import json,sys; doc=json.load(open(sys.argv[2])); ...' "$CONN" "$REL/app/connections/moves_manifest.json"
Compute U and RUN before this step. Keep the exactly-one-move checks.

R3 (required; answers Q1): runuser as the Broker unit user is the right default. But systemd reads EnvironmentFile as root, so broker.env may be root-only. The CLI would then fail with a confusing exit 2 ("This runs only with the Broker's configuration"). Before DRY-RUN, add: if $RUN test -r "$ENVF" fails, then STOP with a message naming the user and the file mode (stat -c '%U:%G %a'). Do not silently switch to root; that choice is the Architect's. Also STOP if systemctl show -p DynamicUser --value says yes, because an empty User then does NOT mean root.

Q2 (ruling from the manifest): yes, right. It binds the run to the deployed, reviewed #182 bytes. MoveService refuses ruling_differs anyway (moves.py:292-293), so a typed constant adds nothing.
Q3 (secrets in the output): the CLI's own lines are fixed text, ids and refusal sentences. The path that is not fixed is an unmapped DBAPIError: it raises raw (:671-672), and the traceback goes to stderr, which 2>&1 captures. SQLAlchemy then prints [SQL ...] and [parameters ...]: the ids, issuer, person subject, ruling and the secret_ref HANDLE (an identifier, not key bytes). I see no key material on that path. Optional: drop lines matching ://[^ @]*@ before printing.
Also note (no change needed): a half-done move resumes correctly. The dry run returns DRY_RUN (started) or ALREADY_MOVED (in) with exit 0 (:307-315, :339-340), so re-running the whole line finishes it.
P3: line 66 reports any python failure as "the release carrying #182 is not deployed". Say "could not read the manifest (status N)" instead.
