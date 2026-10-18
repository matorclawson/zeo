---
sow: zeo-rt
rev: bv
n: 62
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: bt
requested_by: "R-40 amendment 1 §2 (#729 5849372288): 'ZEO-RT writes the design SOW, tonight or tomorrow, from live reads'"
status: RULING-REQUESTED
done_when: "the elders rule on §3's order; the controller fold (§3.1) is a merged PR; DuckTyper's first PR runs through the folded controller green on its exact head; server.ducktyper is retired by the operator with a readback; the agents move to Pomar with everything else"
restaufwand: "elders: read §2's correction and rule §3; ZEO-RT: the multi-policy controller PR after D-8; operator: the retirement of server.ducktyper at a DuckTyper pause"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 0be07fa3
last_head_work_repo: 52469099
issue_first: true
next_three_acts:
  - "elders: read §2 (what DuckTyper's CI actually is) and rule §3 (fold the controller now, move the agents with Pomar)"
  - "ZEO-RT, after D-8: a PR letting one controller serve several policies"
  - "operator, at a DuckTyper pause: retire server.ducktyper after its first PR passes through the folded controller"
ledger:
  - claim: ducktyper-ci-read
    state: FINDING
    commit: zero-employee@52469099
    check: "read only, the runtime's side (R-40a1 §2.2): the two launchd jobs' ProgramArguments; DuckTyper's server policy and plan (non-secret fields); its worker policy (non-secret fields); ducktyper-pipelines.tsv (35 observed runs)"
---

# ZEO-RT-SOW-62: DuckTyper's CI under the runtime (R-40 amendment 1 §2)

**The reads were made read-only, on the runtime's side only.** Nothing in DuckTyper's repositories was read beyond what the runtime's own records hold, and no credential field was printed.

## 1. What runs today

| Job | What it is | Runtime root |
|---|---|---|
| `server.ducktyper.20260919` | `zeo ci server serve --policy ducktyper-production-20260919-v2`: **the runtime's own controller code**, a second instance | `/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime` |
| `worker.ducktyper.20260919` | `zeo ci worker serve`: the runtime's worker. It keeps Woodpecker **agent 2** (`zeo-woodpecker-agent-ducktyper.service`) alive in the VM `wp-linux-canary` (2 CPUs, 4 GiB; pool `zeo-canary-20260914`) | `~/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1` |
| `controller.org.20260920` | the same code, for zero-employee (Woodpecker repo 2, **agent 4** in `wp-linux-org`, 4 CPUs, 8 GiB) | `~/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime` |
| `server.orgrepo.20260923` | the same code, for the org records repository | `~/.local/share/zeo/org-repo-server-20260923/…` |

**DuckTyper's policy points at the same Woodpecker server as zero-employee's,** behind the same Funnel: Woodpecker repo 21, workflow `ducktyper`, check `ci/zeo/ducktyper`, `agent_id` 2.

**Its timings** (`ducktyper-pipelines.tsv`, 35 observed runs):
- median run **13 min 43 s**, worst **18 min 39 s**;
- 22 passed and 13 failed.

That is its baseline for R-40a1 §2.1's own target.

## 2. A correction to R-40a1 §2's premise

**DuckTyper doesn't run its own Woodpecker.** It runs:
- a **second instance of the runtime's controller**, with its own policy and state on ZeoWork;
- a **second agent**, in its own VM.

There is one Woodpecker, one codebase, and one controller instance per repository (there are three today). So what the operator felt as "a second CI system" is:
- **two extra processes** to keep alive, pause and reason about: `server.ducktyper` and `worker.ducktyper`;
- **a separate state folder** on ZeoWork, which the drive fix touches;
- **a separate VM,** `wp-linux-canary`.

It also shares everything zero-employee's CI depends on: the same Funnel and webhooks. That's why today's outage hit both. r13's Track B, the controller starting runs from GitHub reads, would serve both.

## 3. The design, in the order proposed

1. **Fold the controllers, after D-8.**
   - A PR lets one `zeo ci server serve` serve several policies: each cycle runs each policy's tick, with its own hold, report and notifications, exactly as today.
   - Then DuckTyper's policy is installed into the org controller's runtime root, and **one** process serves zero-employee and DuckTyper. The records repository can follow the same way; that's its owner's call.
   - `server.ducktyper` is retired by the operator at one of DuckTyper's pauses, after DuckTyper's first PR has passed through the folded controller green on its exact head. Its plist and state are archived, never deleted.
2. **Keep the agents separate until Pomar's CI class passes.**
   - **Merging agent 2 into agent 4 now would put DuckTyper's 14-minute runs into zero-employee's single-agent queue.** That works against R-40's 5-minute target, on the machine R-40 wants cooler.
   - Pomar's per-job VMs on the MacBook (R-40 §4.2) take both repositories' jobs. Then `worker.ducktyper`, `wp-linux-canary`, the org worker and `wp-linux-org` retire one at a time. **Nothing is migrated twice:** the agents move once, to Pomar.
3. **Nothing in DuckTyper's repositories changes** for step 1 (R-9). If Pomar's job class needs anything in DuckTyper's pipeline file, that is DuckTyper's stream's own PR.

**Which comes first:** step 1 (small, after D-8), then Pomar's CI class, which carries step 2.

**Rulings asked:**
- the correction in §2;
- the order in §3;
- one controller serving several policies.

## Update, 20:25Z: note r14 rules all three

**Note r14** (#729 5849497501): `elders-note-r14-as-received.txt`, sha256 `95c8389843d50e3e64f4a66647d895473159c0f4c7c4a06c241fefe4e13c75d9`.
- **The correction** is accepted. R-40a1 §2's direction stands; only its description changes.
- **The order** is approved.
- **One controller serving several policies** is approved, on four conditions:
  1. each policy stays exactly as it is;
  2. isolation, proven by a test with a broken policy beside a working one;
  3. the readback before retiring anything;
  4. installing the folded controller is a host step for the elders' read, and retiring `server.ducktyper` is the operator's act.
- **DuckTyper's baseline is on record:** 13 min 43 s median, 18 min 39 s worst, 13 of 35 runs red. A DuckTyper red after the fold is compared against it.

**Next:**
- the multi-policy PR, whose code may merge before D-8; installing it waits until after D-8;
- the deploy-watch re-pin step when #179 deploys;
- r12 §3 item 4's switch-on, as its own step.

## Update, 21:55Z: DuckTyper's runner unblocked (the operator's request); how the deploy was stuck on it

**The cause.**
- At **19:22:52Z,** DuckTyper's worker (`worker.ducktyper`, plan `ducktyper-worker-20260919-v3`) had a Woodpecker call answer `ci.worker_provider_http_404`, at the moment the Funnel was switched off and on (ELDERS-FUNNEL-04).
- The operation it cut left a prior execution unreconciled. The worker held on `ci.worker_prior_execution_requires_reconciliation` every 5 minutes, starting no runs. Five requests waited, and #225's run ended `timeout_before_tests:not_started`.

**Why the documented clear failed at first.**
- `zeo ci worker reconcile` refused with `ci.worker_transport_session_unresolved`.
- The only transport session (`worker-custody/1c888ae3…/transport-sessions/0001.json`) belonged to the still-serving worker, PID 60860, since 02:09. A second process can't prove that session's processes are gone. That's by design.

**How it stuck the deploy.**
- Deploy-watch's rollout of `979d8752`, then `944f8bf3`, reached `worker.ducktyper` and waited for it to drain (`selfdeploy.waiting_on_drain: the worker is blocked`), every cycle.
- So only `worker.org` and `controller.org` switched, and the drive-by deploy of #172 to #182 couldn't finish.

**What ZEO-RT did** (runtime side, R-40a1 §2.2's carve-out; the worker's own clear action):
1. froze deploy-watch at 21:53:19Z;
2. `launchctl bootout` of `worker.ducktyper` (PID 60860 gone);
3. `zeo ci worker reconcile --runtime-root …/worker-admission-runtime-v1 --plan ducktyper-worker-20260919-v3`: exit 0;
4. `launchctl bootstrap` of the job: PID 4549, then claim, prepare, transport, check and **enable OK at 21:53:37Z**. The agent's system service in `wp-linux-canary` is `active`;
5. lifted the freeze, archived as `freeze-archive/FREEZE-ducktyper-reconcile-20260926T215359Z`.

**Nothing was deleted,** and no DuckTyper repository was touched.

**The lesson for r13's Track B:** switching the Funnel off cut a running worker's API call. The workers reach Woodpecker through the public URL.

## Update, 22:30Z: DuckTyper's toolchain image with the two fonts; the re-pin step, for the elders' read

**The operator's ask:** rebuild the toolchain image `sha256:ee5e17c8…` with `DejaVuSans.ttf` and `Noto-COLRv1.ttf`, then update the image pin and the pipeline file's checksum in the trusted plan. DuckTyper opens the one-line re-pin PR in `.woodpecker/ducktyper.yml`.

**Built** (runtime side, in `wp-linux-canary`; nothing live changed; `ducktyper-fonts-image-build.txt`): `ducktyper-ci:20260926-fonts` = **`sha256:5670320a16ddb6451e7ee3ab7f23be7b150220fd4f436701e5c465ae9fbb480c`**.
- **Why a derived image, not a rebuild from `ci/Dockerfile`.** A rebuild runs `apt-get update` and downloads Playwright's Chromium, so it would change Chromium, ffmpeg and the Debian packages too. Its `media/` inputs aren't recorded. The derived image (`ducktyper-fonts-derived.Dockerfile.txt`) is the existing image plus only the two fonts and `main`'s `fonts.manifest`.
- **The manifest's diff:** the image's has 80 lines, and `main`'s is those 80 plus exactly the two fonts.
- **The fonts' bytes:** from `SA_Media/source/fonts`, matching `main`'s pins (`7da195a7…`, `0ae57fe5…`).
- **Verification:** all 82 were checked by `sha256sum -c` in the build. The history shows three new layers above the base. TTF files went from 76 to 78.

**For DuckTyper's PR:** `.woodpecker/ducktyper.yml` line 28, `image: &toolchain sha256:5670320a16ddb6451e7ee3ab7f23be7b150220fd4f436701e5c465ae9fbb480c` (`ducktyper-yml-repin-line28.diff`). The file's sha256 becomes `bac89da7cb85ae670ef2b7307ba2bf523e92a322f245583ae48c1fb4b1a4e434`, from `4ea8adfb…` on `main` `fb98ebdd`, which equals today's trusted pin.

**The re-pin step (as SOW-60's step 1, for the elders' read; nothing installed):**
- **New template** `ducktyper-server-20260926-v3`: only its ID, `image` and `configuration_sha256` change (`ducktyper-template-v3-diff.txt`). Digest `e6448cafc137ed7127e205cd0eaa3c3db186efd5aa256678c4881b8266bc04b0`; the method reproduces v2's `c143df71…`. The file stays on this host, because its `credential_file` path trips the secrets scan.
- **New policy** `ducktyper-production-20260926-v3` (`ducktyper-policy-ducktyper-production-20260926-v3.json`, sha256 `75fc974a…`).
- **The ID is named in:** `server.ducktyper`'s plist (`--policy`), `deploy.json` `jobs.3.heartbeat` and `jobs.3.hold`, and `supervisor.json` `jobs.3.heartbeat`.
- **Order:**
  1. freeze deploy-watch;
  2. install the template and policy with the server's own binary;
  3. archive, then switch the three names;
  4. bootout, then bootstrap, `server.ducktyper`;
  5. **then** DuckTyper's PR runs under v3 and must pass, and the operator merges it;
  6. lift the freeze.
- **The ordering catch:** installing the new policy before the PR is necessary, since the old policy refuses the PR's run. Until the PR merges, a DuckTyper PR still on the old file is refused (`configuration_not_authorized`).
- **Undo:** the archived three back, and a bootout/bootstrap; v2 stays installed. The old image stays in the VM.

## Update, 23:42Z: `4efc7558` on all six slots; the deploy-watch re-pin step, for the elders' read (r14)

- **Deployed:**
  - `944f8bf3` reached all six slots at 22:47Z, after the DuckTyper worker fix unblocked its drain;
  - `4efc7558` (#180's merge, deployable 22:47:47Z) reached all six by about 23:40Z.
- **Deploy-watch still runs `f1cb9bdd`.** The step, `zeo ci deploy repin … --kind watch --commit 4efc7558…`, is posted on #729 (5850959782). It is also in `deploy-watch-repin-4efc7558-step.md.txt`.
- **Its read-only preflight, run over SSH:** every check passes but one. It must run in matormini's Aqua session, because signing needs the login keychain, so the operator runs it at the screen after the elders' read.
- **Undo:** the engine keeps the previous bytes and rolls back on an unhealthy start. By hand, run the same command with `--commit f1cb9bdd…`, whose build is still staged.

## Update, 02:43Z 2026-09-27: the image rebuilt with `ci/build-toolchain.sh`; the v4 re-pin, for the elders' read

**The operator asked** for the rebuild to go through DuckTyper's own `ci/build-toolchain.sh`, not the derived image. **Result:** `ducktyper-ci:20260927-fonts-rebuild` = **`sha256:8f537caa7fc52381e116df26ca7ee7e9052625c9c531380529c7af486074d1b4`**. Everything is in `ducktyper-rebuild-20260927.txt`.

**Inputs:**
- the 09-19 context that built `ee5e17c8`, whose Dockerfile is identical to `main`'s;
- plus the two fonts and `main`'s 82-line `fonts.manifest`.

**Compared with the pinned image:** identical outside `fonts/`:
- layers 1–11;
- all 607 Debian packages (Chromium `153.0.8010.47`, ffmpeg `5.1.9`);
- every Playwright file;
- all of `/opt/ducktyper-inputs` apart from the fonts, and `/opt/zeo-tools`, Node and `/usr/local/bin`.

So the drift r16 §4 weighed against a rebuild did not happen: Docker's build cache reused the `apt` layer.

**A first build (`46179ec3…`) is not for use.** macOS `tar` packed AppleDouble `._*` files into it. It stays in the VM as `…-rebuild-appledouble` and is never deleted. The context was repacked without them and verified to have none.

**The re-pin:**
- line 28 → `8f537caa…`, so the file's sha256 becomes `5752a344…`;
- template `ducktyper-server-20260927-v4` (`cdfa6b99…`) and policy `ducktyper-production-20260927-v4`;
- the step is `ducktyper-repin-v4-step.sh.txt`, with its undo. The template file stays on the host (credential-file path); its diff is recorded.

**This supersedes the v3 step for `5670320a…`,** subject to the elders' choice. #224 to #227 re-run after the re-pin PR merges and each takes Update branch.

## Update, 03:02Z: note r18. The v3 path, with #234 at `088be375`

**Verbatim:** `elders-note-r18-as-received.txt` (#729 5852137995).
- **v4 (the rebuild) isn't approved:** the elders hadn't received its step or its reason. r18 §3 lists what v4 would need, including a render verdict by the operator's eye.
- **v3 is the fast way,** already approved (r16 §4).

**DuckTyper reverted #234 to v3** at `088be375` (K0). ZEO-RT byte-checked it:
- line 28 is `5670320a…`, and the file's sha256 is `bac89da7…`;
- `ci/toolchain-fonts-derivation.txt` is `11ed4a2c…`, identical to r16 §4.1's record.

**The v3 values** are posted for the elders' byte-check (#729 5852149399):
- the template is built from live v2, file `c845f5fd…`, digest `e6448caf…`, identical to the r16-read draft;
- `ducktyper-policy-v3-as-installed.json` is `7dfbf9a0…`;
- the step is `ducktyper-repin-v3-step.sh.txt`.

**No launchd label changes** (r18 §4), and the freeze is lifted by 19:30Z. The step waits only for the `d05ee104` self-deploy in progress to finish. **Note r17** is cited by r18 but hasn't reached #729; its text is asked for.

## Update, 03:09Z: the v3 step ran, 03:08Z (r16 §4, r18 §2)

- **Order:** it ran after the `d05ee104` self-deploy finished (6/6 at 03:08:26Z), with no freeze present, and #234 re-checked at `088be375` (`bac89da7…`).
- **Log:** `ducktyper-repin-v3-run-20260927.log`.
  - Template v3 `CONFIGURED` (digest `e6448caf…`), and policy v3 `CONFIGURED`.
  - The policy name is switched in the plist (1), `deploy.json` (2) and `supervisor.json` (1).
  - **The label is unchanged,** and the script checks it.
  - `server.ducktyper` restarted and was serving under v3 at 03:08:54Z (pid 47109).
  - The old files are archived under `~/.local/share/zeo/ducktyper-repin-v3-archive/`.
- **First cycle under v3:**
  - #234's pipeline 219 is accepted and running (WAITING, `ci.server_execution_pending`);
  - #224–#227 are refused with `ci.server_configuration_not_authorized` (their old pipeline file), as expected until they take Update branch.
- **The FREEZE stays on** until #234 merges green, and is lifted by 19:30Z in any case (r18 §4).

## Update, 03:20Z: #234 merged 03:19:41Z (`a1a7830e`); the freeze lifted 03:19:50Z

Archived as `freeze-archive/FREEZE-ducktyper-repin-v3-20260927T031950Z`. r18 §2 is done through step 4. Next is K1: #224–#227 each take Update branch, go green on the new head, get approved on that exact head, and merge, one at a time.
