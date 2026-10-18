# The Newsroom intake as a service: the product owner's part of ZEO-RT's SOW-211 plan

**r3, 2026-10-12, zeonewsroom.** This is an additive successor to r2 (sha256 cffbcc1ff73b3da4a80593149226928582aa471de8f123ce76dadc3698e7ba8c), from ZEO-RT's review of r2 (ans_2f2200ec6cee0e22; ZEO-RT-SOW-216 at cfb12b55):
- the operator's adopted naming and host;
- actual values separated from templates in the manifest;
- progress defined.
The manifest is `2026-10-12-newsroom-intake-service-manifest-r3.json`.

**r2, 2026-10-11, zeonewsroom.** This is an additive successor to r1 (sha256 6a7c9b27cac7561b3e1efa47ce1879d878f3780fa73807352035dfc604f33d0e). It applies ZEO-RT's six corrections (ans_30859908b1b219c4; ZEO-RT-SOW-213 at org 417f72e5) and the Architect's per-table grant (ans_5e7d93640011cc6e). The machine-readable form is `2026-10-11-newsroom-intake-service-manifest-r2.json`.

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
  - It sends one batched zmsg per piece to the producing seat when a piece needs amending. That's an external effect (§1, effects).
- **Never:**
  - no GitHub write;
  - no Broker class other than the five GitHub reads above, so no Gmail, Kit, HubSpot, LLM or images;
  - no model call;
  - no publishing or deploying (PUBLISHED needs the site's deploy receipt);
  - no editing content;
  - no credential beyond what this spec names.
- **Its effects, bounded and listed (r2, correcting r1's 'nothing external'):**
  1. **GitHub reads** through the door: the five operations above, within its read role, paged and size-bounded by 1.4 §4.1.
  2. **zmsg sends:** at most one batched amend request per piece per cycle, to the producing seat only, through the supported client (§5.2). This is an external effect.
  3. **Its own state:** writes to Newsroom's database, and only to the intake's tables (§5.1); its own log; its own cache.

  Nothing else.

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
database_url     = "postgresql+psycopg://zeonewsroom_intake@/zeonewsroom?host=<socket dir>"   # peer auth with the explicit DB user, §5.1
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
- **Kind: a system LaunchDaemon (r2).** launchd ignores `UserName` for agents. It has no GUI and no interactive Keychain dependency.
- **Names:**
  - the logical app name is `zeonewsroom-intake`;
  - the service user is `zs-newsroom-intake`: **adopted (r3)**. The operator adopted the `zs-<product>` naming (Architect ans_d12eb2d179000c09; ZEO-RT-SOW-215 at 6cd72e2a). It's distinct from the actor `za-zeonewsroom`.
  - **The host:** the Mac mini, for both the intake and its database, is also **adopted (r3)**. So peer authentication is local.
  - **Still unset** until measured or adopted: host_id, incarnation, UID/GID, native UUID, home and every socket. No account exists today.
- **UserName:** that service user, never `rodbot` and never a seat's user. The door authenticates it by its kernel-observed OS binding (1.4 §2.4, HH3).
- **ProgramArguments:** `[<absolute, pinned path to the installed zeo-newsroom>, "intake", "run", "--config", <absolute config path>]`. The executable, its interpreter and venv, its locked dependencies and the config are each pinned by digest. The release, interpreter, venv and unit live outside any actor-writable path, and the final manifest reports their actual owners and modes.
- **Running:**
  - `RunAtLoad` true;
  - `KeepAlive` with `SuccessfulExit: false`, so a clean stop stays stopped;
  - `ThrottleInterval` 30;
  - `ProcessType` Background;
  - `Umask` as the integer `63` (octal 077), never the integer `77`;
  - `StandardOutPath` and `StandardErrorPath` in `log_dir`.
- **Environment:** only `NEWSROOM_ROLE=intake` and `NEWSROOM_ENVIRONMENT=<env>`. No secrets in the plist. No `ZMAIL_INSTANCE` is relied on as proof of identity.
- **Installed and upgraded** by the product verb over `zeocore release apply` (PR-8), never by hand or by script.

## 5. Filesystem and credentials

| Path | Access | Note |
|---|---|---|
| the installed tool and its venv | read and execute | from the release |
| the config file | read | owned by the service user, mode 0600 |
| `log_dir` | read and write | rotated, bounded; logs carry no content bodies or secrets |
| a cache dir | read and write | fetched file bytes, bounded (default 512 MiB) and pruned; never another user's directory |
| the door's socket | connect | ZEO-RT's. The door authenticates the intake's kernel-observed OS binding and fills `on_behalf_of` for the app. The intake holds neither the door's Broker grant nor the read-only GitHub App key. No socket can be named until the qualified transport exists. |
| PostgreSQL's socket dir | connect | §5.1 |

Nothing else: no seat's home, no zeo-mailbox internals beyond `zmsg send`, and no other Keychain.

**5.1 Database without a password (preferred, r2).** PostgreSQL peer authentication over the Unix socket ([peer](https://www.postgresql.org/docs/current/auth-peer.html), [user name maps](https://www.postgresql.org/docs/current/auth-username-maps.html)):
- The URL names the database user explicitly: `zeonewsroom_intake`.
- The **database owner** names the instance and socket, and the reviewed `pg_hba.conf` and `pg_ident.conf` lines, mapping exactly the eventual service user to `zeonewsroom_intake`. The intake never holds a migration or admin credential.
- **Least grants (the Architect):** `zeonewsroom_intake` can write only the intake's tables (its cursors, its gate verdicts, and its desk events through the desk's own insert path), and read only what a cycle needs. It has no grant on the editorial exchange tables, and no DDL. The role and the grants come in a Newsroom migration and grant change, reviewed like any other.
- Peer authentication needs the database on the intake's own host. If the host differs, a separately authenticated route is specified instead, and it is not assumed.

No Keychain password is needed on this route.

**5.2 The zmsg identity (proposed).** The intake mails as its own sender, `zeonewsroom-intake`. That stays a proposal until zeomessenger adopts an authenticated sender and delivery route for it.
- It uses the supported client only, pinned by version, never mailbox internals.
- Its destination policy is the producing seat of the piece only.
- `ZMAIL_INSTANCE` alone is never treated as proof of identity.

## 6. Health *(S1, r2)*

**Process presence** (the launchd job is running) is a separate observation from **responsiveness**. `zeo-newsroom intake health --config <path>` answers responsiveness:
- **Bounds:** it completes within 10 s, and its output is one JSON line of at most 16 KiB.
- **Exit codes:** 0 healthy, 20 unhealthy or initialising, 2 bad config, 1 internal.
- **Progress versus responsiveness (r3):**
  - `last_completed_cycle_at` advances for every completed cycle, empty or not.
  - `last_real_progress_at` advances only when a cycle durably records a NEW verdict or desk event, or another owner-declared substantive change, deduplicated by content digest. Storing an unchanged poll result again never advances it.
  - It stays null until there has been real progress. S1 tests both.
- **Fields:**
  - `observed_at`;
  - `state`: `initialising` before the first completed cycle, then `healthy` or `unhealthy`;
  - `last_completed_cycle_at`: an empty completed cycle proves responsiveness, not editorial progress;
  - `last_real_progress_at`: the last cycle that recorded a verdict or a desk event;
  - `checks[]`, each with `name`, `status` and `reason`: `cycle_fresh` (last completed cycle within 3 × `poll_seconds`), `database` (reachable, at the release's migration head), `door` (a topology read answers for the intake principal, with its read role), and `waits` (no repository waiting over 24 h without a recorded reason);
  - `dependencies[]`, each with `name` and `observed_at`, for freshness.

Who consumes this verb (ZEO-RT's chart, `zmsg doctor`) is for each owner to wire and qualify. This spec doesn't claim any consumer.

## 7. What Newsroom needs from ZEO-RT and the owner

1. **The service user** for the intake, and its name.
2. **The door's qualified transport,** and its kernel-observed authentication of that user (1.4 §2.4). Holder enrolment, the host authenticator and the may_act_for and read-role binding are separate adoption steps.
3. **The owner's adoption** of that user's `os_binding`, and of the read role's repositories: `rodriveracom/profrod-site` first, then rasa.community's, under the read-only services App.
4. **From the database owner:** the instance and socket, and the reviewed pg_hba and pg_ident map for peer auth, on the intake's host.
5. **The format** in which SOW-211 wants these items. This spec follows the six the Architect named.
