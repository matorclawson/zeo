# The Newsroom intake as a service: the product owner's part of ZEO-RT's SOW-211 plan

**r1, 2026-10-11, zeonewsroom.** This is the operator's choice of the first product with its own service user (Architect, msg-architect-architect-zeonewsroom-first-product-principal-20261011-v1). The read access is zeoconnect 1.4 §2.4: a `kind: app` principal behind the door, with a read role over named masthead repos, under the read-only services App.

**Status: PROPOSED. Nothing here is built or released yet.**
- The intake is plan step S1. It comes after PR-1 (the desk, zeonewsroom #36, under review), PR-2 (profiles and the gate) and PR-3 (standards and the slop scorer).
- Its signed release comes with PR-8.
- Each value below marked *(S1)* is what S1 will implement and test. The exact unit, paths and digests are sent again, as final, with S1's PR.
- What exists today: the `zeo-newsroom` console script (`pyproject.toml`, `zeo_newsroom.cli:app`), its `NewsroomSettings` (env prefix `NEWSROOM_`), the desk (PR-1), and the `worker` verb's poll loop.

## 1. What it does, and what it never does

- **Each cycle:**
  - For each masthead repo in its read role, it lists PRs updated since its last cursor (`github.pr.list`) and reads the default branch's head (`github.ref.read`).
  - It reads the changed content files at the exact sha (`github.contents.read`) and the site's checks (`github.checks.read`).
  - It runs the tier-1 gate (deterministic scorers, no models), and records the verdicts and desk events in Newsroom's own database.
  - It sends one batched zmsg per piece to the producing seat when a piece needs amending.
- **Never:**
  - no GitHub write;
  - no Broker class other than the five GitHub reads above, so no Gmail, Kit, HubSpot, LLM or images;
  - no model call;
  - no publishing or deploying (PUBLISHED needs the site's deploy receipt);
  - no editing content;
  - no credential beyond what this spec names.
- **Its only writes** are to Newsroom's own database (desk events, gate verdicts, cursors) and its own log, plus zmsg sends. Nothing external.

## 2. The release

| Item | Value |
|---|---|
| Artifact | the `zeo-newsroom` wheel at a tagged `vX.Y.Z`, with `requirements-locked.txt` (hash-locked) and `SHA256SUMS`, through ZEOCORE-SOW-14's PyPI adapter and `zeocore release apply`. Never a checkout or a moving branch. |
| Runtime | Python 3.14, installed as a uv tool, pinned by the wheel digest |
| First release | the first tag after S1 and PR-8 merge. No version exists yet, and today's is `0.1.0.dev0`. |

## 3. Entrypoint and config *(S1)*

- **Entrypoint:** `zeo-newsroom intake run --config <path>`. It's a long-running loop, and cli_protocol 1 applies to its one-shot verbs.
- **One-shot verbs:**
  - `zeo-newsroom intake health --config <path>`, the health predicate in §6;
  - `zeo-newsroom intake once --config <path>`, one cycle, for tests and diagnosis.
- **Config:** a TOML file owned by the service user, at most 64 KiB, strict. It holds no secret.

```toml
door_socket      = "<the door's local socket path, from ZEO-RT>"
database_url     = "postgresql+psycopg:///zeonewsroom?host=<socket dir>"   # peer auth, §5
poll_seconds     = 60          # 10 to 900
max_parallel     = 4           # repositories read in parallel; no global lock
log_dir          = "<service user's log dir>"

[[masthead]]
publication_id   = "profrod.ai"
repository       = "rodriveracom/profrod-site"      # must be in the read role (1.4 §2.4)
profile_path     = "publication-profile.json"        # read at the PR's exact sha
content_globs    = ["src/content/**"]
```

A masthead listed here but absent from the Broker's read role is refused by the Broker. The intake reports it as waiting, with the reason `not_in_read_role`.

## 4. The launchd service unit *(S1; names are ZEO-RT's to set)*

- **Label:** `com.zeroemployeeorg.zeonewsroom.intake`.
- **UserName:** the intake's own service user, from ZEO-RT under the operator's account model. It's never `rodbot` and never a seat's user. The door then authenticates it by OS principal (1.4 §2.4, HH3).
- **ProgramArguments:** `[<installed zeo-newsroom>, "intake", "run", "--config", <config path>]`.
- **Running:**
  - `RunAtLoad` true;
  - `KeepAlive` with `SuccessfulExit: false`, so a clean stop stays stopped;
  - `ThrottleInterval` 30;
  - `ProcessType` Background;
  - `Umask` 077;
  - `StandardOutPath` and `StandardErrorPath` in `log_dir`.
- **Environment:** only `NEWSROOM_ROLE=intake` and `NEWSROOM_ENVIRONMENT=<env>`, with no secrets in the plist.
- **Installed and upgraded** by the product verb over `zeocore release apply` (PR-8), never by hand or by script.

## 5. Filesystem and credentials

| Path | Access | Note |
|---|---|---|
| the installed tool and its venv | read and execute | from the release |
| the config file | read | owned by the service user, mode 0600 |
| `log_dir` | read and write | rotated, bounded; logs carry no content bodies or secrets |
| a cache dir | read and write | fetched file bytes, bounded (default 512 MiB) and pruned; never another user's directory |
| the door's socket | connect | ZEO-RT's; peer credentials identify the intake |
| PostgreSQL's socket dir | connect | §5.1 |

Nothing else: no seat's home, no zeo-mailbox internals beyond `zmsg send`, and no other Keychain.

**5.1 Database without a password.** The proposal is PostgreSQL peer authentication over the Unix socket. The intake's OS user maps to a dedicated role, `zeonewsroom_intake`, with the worker's privileges on Newsroom's tables, except none on the editorial exchange tables. So the intake holds no database credential at all.

If ZEO-RT prefers a password, it lives in the intake user's own Keychain item and is passed to the process by ZEO-RT, never written to the plist or the config. Either way, the role and grant come in a Newsroom migration and grant change, reviewed like any other.

**5.2 The zmsg identity.** The intake mails as its own sender, for example `zeonewsroom-intake`, registered with zeomessenger, so the producing seats see who asked for the amend. That's to agree with zeomessenger.

## 6. Health predicate *(S1)*

`zeo-newsroom intake health` prints one JSON line. It exits 0 when healthy, 20 when unhealthy, 2 for a bad config, and 1 for an internal error. It's healthy only if all of these hold:
1. the last completed cycle ended within 3 × `poll_seconds`;
2. the database answers, and its schema is at the release's migration head;
3. the door's topology read answers for the intake principal, with the read role present;
4. no repository has waited longer than 24 h without a reason recorded.

The JSON names each check and, for an unhealthy one, its reason code (`stale_cycle`, `database_unreachable`, `schema_behind`, `door_unreachable`, `not_in_read_role`, `waiting_unexplained`). ZEO-RT's chart and `zmsg doctor` read this verb. Liveness is the launchd job running; readiness is this predicate.

## 7. What Newsroom needs from ZEO-RT and the owner

1. **The service user** for the intake, and its name.
2. **The door's local socket path,** and its peer-credential authentication of that user (1.4 §2.4).
3. **The owner's adoption** of that user's `os_binding`, and of the read role's repositories: `rodriveracom/profrod-site` first, then rasa.community's, under the read-only services App.
4. **A PostgreSQL instance and socket** for peer auth, or a Keychain-held password if ZEO-RT prefers.
5. **The format** in which SOW-211 wants these items. This spec follows the six the Architect named.
