sow: zeoconnect #137 / zeoconnect-ops SOW 9 (go-live 0.2.0a1). Council review, STATIC. Nothing run: no script, no ssh, no supabase, no python. The zeoconnect source was read at 2de4c44 with git show and git grep only.
Asks: msg-zeoconnect-20261015T041556Z-b930ab (p1) and msg-zeoconnect-ops-ops-sow9-golive-scripts-review-v2-20261015 (p2).
Bytes:
- Org branch matorclawson/org-zeroemployeeorg zeoconnect-ops/records-20261012 @1253c498, projects/zeoconnect/scripts/zeoconnect-ops/golive-020a1/:
  - stage_release.sh ea74f553b9ae275b2c28825e9d17d78ffa7c47ab35d99c5b97c345d430c1a8e0
  - golive_020a1_part_a_v2.sh 139fcee89e856e2a6054dc892c8da56101e256f1c3c3c4e4eedbe87919be5358
  - golive_020a1_part_b_v2.sh a6183c92beac3020fb94334bee4b2c2decd075d477fb122e40804a81c8d8681a
- The filed copies equal the /Volumes/ZeoWork/zeoconnect/ops-scripts-20261015/ copies, byte for byte. v2 differs from v1 only in the host line and one comment (diff read).

(1) #137 at 7dee4091b91033c357c703ddb90e167715d9aa0c: APPROVE, POST-MERGE.
- The operator merged #137 at 03:43:56Z (merge a4a3e3a7, now main), before the 04:15Z ask.
- The delta 242b1696..7dee4091 is one commit, parent 242b1696: rename changelog.d/135-applications-followups.md -> 137-applications-followups.md, +0 -0, changes=0 (compare API). Trees 9f36e58c -> 45396375.
- The 242b1696 verdict (record 2026-10-14-zeoconnect-applications-followups-242b1696.md) carries unchanged.

(2) Go-live scripts.
MAIN MOVED (decision for the Architect, not a script defect):
- The scripts pin 2de4c44 / 0.2.0a1-2de4c4441b98 / LAST=20261013320000. Gold main is now a4a3e3a7, 25 commits ahead.
- Main adds 20261013330000_applications_followups.sql (#137, the #131 LOW fixes: a move and a pairing exchange take the revoke's lock, plus the joined-dedup index), health pass core (#136, NOT_ACTIVATED), model double (#135), CONTRIBUTING and tests.
- Going live at 2de4c44 is coherent as written. It ships applications (320000) without 330000's lock fixes (LOW severity). Re-targeting to a4a3e3a7 means a new COMMIT/RELEASE/LAST and a re-stage.
- Also: #136 merged (e850fcb4) before my round-2 verdict at f4409655. A post-merge review is owed (queue).

stage_release.sh: REQUEST CHANGES (one line), plus a ruling.
- P1 (rule) :25 runs `python3 -c 'import json…'` on matormini to read release.json's commit. Rule as this seat holds it: never python3 on matormini. Replace with `/opt/homebrew/bin/jq -r .commit "$e/release.json"`.
- RULING NEEDED (Architect) :22 zeoconnect-web-consumer (a Python venv tool, building with uv) runs on matormini. So does part A :90 `uv run python scripts/zeoconnect_admin.py` (only when profrodai has no active owner). If the 0.1.0a1 precedent was an approved exception, cite it in the paste. If not, these run on a python-capable runner or on the host.
- P3 :44-45 print the host and local sha256 of wheel/requirements/release.json but don't compare them; the pip install of the wheel at :48 is --no-deps without a hash. Assert equality before S4.
- P3 :51 S5 `grep -q … && echo` and `test -x … && echo` never fail under set -e (&& lists are exempt), so the readback can't refuse. Make them `|| { echo REFUSED…; exit 1; }`.
- INFO :31 `ls *.whl` assumes exactly one wheel. :37-38 the trap is set only after S2 proved the dir absent, so it never removes a pre-existing release. Good.

golive_020a1_part_a_v2.sh: APPROVE with conditions (C1 the ruling above for :90; C2 recommended).
Checked sound:
- :43-56 preflight: exact checkout plus clean; refuses on production migrations unknown to the repo; newest must be 320000. The migrations dir at 2de4c44 holds only <14 digits>_ files, so the comm sets are exact.
- :59-63 backup before any change. It refuses on a dump failure or an empty dump. OUT is 0700 and the dumps are 0600.
- :65-74 push, then a re-read proves every repo version is applied before anything else.
- :77-94 step 4: ORG_ID is checked against [A-Za-z0-9._:-] (no quote, $, backtick, % or backslash) BEFORE the unquoted heredoc at :82. The heredoc expands only $ORG_ID, so there's no SQL injection. The same check makes the printf at :97 safe.
  - The owner predicate (status active, unexpired, document->>'role'='owner') matches the schema (20260911021000) and the existing uses (20261012120000:206 and others).
- :97 step 5: backs up broker.env, refuses if ANY_DOMAIN is set, rewrites only the two lines, keeps mode and owner (GNU --reference on the Linux host), renames atomically, prints names only.
- :100-107 step 6: the unit is installed only when its sha differs. The release must exist and its release.json must carry the commit before the switch; the symlink swap is atomic; is-active gates the step.
- From the source: Part A's in-between state is safe. Intake builds Google only when ZEOCONNECT_GOOGLE_OAUTH_CLIENT_FILE is set (app/intake/processor_cli.py:250-251 returns None), so domain plus organizations without the client file is inert. The Broker (app/broker_main.py) has no Google path. web reads web.env, not broker.env.
- The known_hosts host parse works on the real file (one plain ed25519 entry). The shape was checked; the address wasn't printed.
C2 (P2, recommended): fail before the first change.
- The SSH reachability check, the staged-release check (:107's test -f and the commit grep) and the ORG_ID requirement (:77-80 list plus refusal, read-only) all run AFTER the backup and migrations.
- So a first run without ORG_ID, or with the release not staged, stops half way: migrations applied, owner unchecked, code unswitched.
- The header says the predecessor runs on the new schema, so this is safe, but it's avoidable. Move those three read-only checks into 1/8.
P3:
- :97 (and part B :21): `> $F.new` is created under root's umask (likely 022) and holds broker.env's secrets until chmod --reference. Start the remote command with `umask 077;`.
- :115-116 print the zeoconnect-release header but don't assert it equals $RELEASE.
INFO:
- :97 `grep -v` exits 1 if broker.env held only those two lines (it stops before mv; safe).
- :68 db push gets "y" lines on stdin. If the CLI ever prompts for the DB password, it reads "y" and fails (safe).
- The data dump is production data on /Volumes/ZeoWork; name its retention and deletion.

golive_020a1_part_b_v2.sh: APPROVE.
- B1 refuses unless part A set the hosted domain, backs up, rewrites one line, keeps mode and owner, prints names only.
- No restart is needed: intake is Type=oneshot with EnvironmentFile=broker.env (zeoconnect-intake.service:14,18), so every run re-reads it, and the Broker doesn't use Google.
- The gap hazard is real and stated: while the line points at a missing file, every intake run raises in load_google_client before HubSpot/Kit settle. Keep it attended and minutes long; the restore line is given.
- P3: the umask as above.
