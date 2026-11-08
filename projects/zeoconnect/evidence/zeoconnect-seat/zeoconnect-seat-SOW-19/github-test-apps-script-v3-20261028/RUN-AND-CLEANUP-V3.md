# Run lines and cleanup list v3 (v2 plus the Architect's route: each run line fetches the script by scp from the Mac mini, then checks its hash)

sow: zeoconnect-seat-SOW-19. Script: gh_testapps.py (stdlib and /usr/bin/openssl), staged at zeo-sitting/ on the Mac mini, sha256 8e4d70fa58b979ef5573075d0d8a8fcc299cfe609e49583a94368d1de1415029. Runs ONLY on the operator's own machine; keys, run and transcript stay there. Draft for council read; nothing goes on the operator's page before the council has read the script and these lines.

## Before any run (web UI, operator)
1. Two throwaway GitHub accounts (or one account and one org), A and B, both his.
2. In A: a PRIVATE repo parent with a main branch. In B: a private fork of it named fork (record what GitHub allowed).
3. In A's parent, on a new branch exp-parent, edit one file and commit so it differs from main. A second private repo in A (any name) for step 6b.
4. Register two Apps by ordinary registration (no manifest). P: Contents read-and-write, Metadata read, nothing else; install on B, selected repository fork only. Q: Pull requests read-and-write, Metadata read, Contents none; install on A, selected repository parent only. Download one private key per App; chmod 600 each.

## Set the arguments once (zsh or bash; replace the capital words, keep the rest)
COMMON=(--p-app-id PAPPID --p-key PKEYPATH --q-app-id QAPPID --q-key QKEYPATH --parent AOWNER/PARENT --fork BOWNER/FORK --out TRANSCRIPTFILE)

## Runs (one at a time, in order; read each output before the next; each line checks the script hash first)
if scp -q rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/gh_testapps.py gh_testapps.py; then if [ "$(shasum -a 256 gh_testapps.py | cut -d" " -f1)" = "8e4d70fa58b979ef5573075d0d8a8fcc299cfe609e49583a94368d1de1415029" ]; then python3 gh_testapps.py check "${COMMON[@]}"; else echo "RESULT HASH-MISMATCH, do not run"; fi; else echo "RESULT SCP-FAILED, do not run"; fi
if scp -q rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/gh_testapps.py gh_testapps.py; then if [ "$(shasum -a 256 gh_testapps.py | cut -d" " -f1)" = "8e4d70fa58b979ef5573075d0d8a8fcc299cfe609e49583a94368d1de1415029" ]; then python3 gh_testapps.py publish "${COMMON[@]}"; else echo "RESULT HASH-MISMATCH, do not run"; fi; else echo "RESULT SCP-FAILED, do not run"; fi
if scp -q rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/gh_testapps.py gh_testapps.py; then if [ "$(shasum -a 256 gh_testapps.py | cut -d" " -f1)" = "8e4d70fa58b979ef5573075d0d8a8fcc299cfe609e49583a94368d1de1415029" ]; then python3 gh_testapps.py pr "${COMMON[@]}"; else echo "RESULT HASH-MISMATCH, do not run"; fi; else echo "RESULT SCP-FAILED, do not run"; fi
If 5a answered 201 note the PR number from the log and skip second. If 5a failed install App Q ALSO on B's fork repository (web UI), then:
if scp -q rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/gh_testapps.py gh_testapps.py; then if [ "$(shasum -a 256 gh_testapps.py | cut -d" " -f1)" = "8e4d70fa58b979ef5573075d0d8a8fcc299cfe609e49583a94368d1de1415029" ]; then python3 gh_testapps.py second "${COMMON[@]}"; else echo "RESULT HASH-MISMATCH, do not run"; fi; else echo "RESULT SCP-FAILED, do not run"; fi
If 5a and 5c both failed: STOP. The public-fork control (public parent and public fork, equivalent installs, same request shape, same stages) is mandatory before any finding (C4).
With an open PR in the parent (from 5a or 5c, or reopen the closed 5b PR in the web UI); the script stops if its state is not open:
if scp -q rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/gh_testapps.py gh_testapps.py; then if [ "$(shasum -a 256 gh_testapps.py | cut -d" " -f1)" = "8e4d70fa58b979ef5573075d0d8a8fcc299cfe609e49583a94368d1de1415029" ]; then python3 gh_testapps.py boundaries "${COMMON[@]}" --pr-number N --other-private OTHERNAME; else echo "RESULT HASH-MISMATCH, do not run"; fi; else echo "RESULT SCP-FAILED, do not run"; fi

Each run appends JSON lines to the transcript. The script stops on a control that does not answer as expected; read the line, do not retry. Negative tests are findings, not errors.

## Returned to me
The transcript, after he checks it holds no key, JWT or token (the script never writes them; the token field is dropped before logging).

## Cleanup (operator, in this order)
1. Close any open PR and delete branches exp-1 and exp-parent (web UI).
2. Delete App P and App Q (Settings, Developer settings, GitHub Apps, delete). This revokes every key and installation token.
3. Run the proof while the key files still exist (it signs a JWT with them and both must now answer 401 or 404):
if scp -q rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/gh_testapps.py gh_testapps.py; then if [ "$(shasum -a 256 gh_testapps.py | cut -d" " -f1)" = "8e4d70fa58b979ef5573075d0d8a8fcc299cfe609e49583a94368d1de1415029" ]; then python3 gh_testapps.py after "${COMMON[@]}"; else echo "RESULT HASH-MISMATCH, do not run"; fi; else echo "RESULT SCP-FAILED, do not run"; fi
4. Delete the downloaded .pem files.
5. Delete the parent, the fork and the second private repo; delete the throwaway accounts or the org if he wishes.
