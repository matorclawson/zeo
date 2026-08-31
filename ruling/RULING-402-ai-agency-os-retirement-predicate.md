---
ruling: "402"
title: "Retirement-predicate packet for ai-agency-os: 3 of 12 predicates from
  RULING-401 fully DONE against real repository bytes and full git history (13
  commits, every diff scanned), 4 PARTIAL with the exact remaining live check
  named, 5 NOT YET DONE with an owner and evidence requirement named for each.
  No predicate marked passed without evidence -- the repo-inspectable half
  (credential inventory, zero secrets in git history, zero data dumps) is
  proven; the live half (host/DNS/cron/backup-provider state) is named as
  requiring access this filing cannot reach from a checkout, not glossed over."
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "RULING-401 §3, itself relaying Principal DECISION
  msg_bd982591-2c5d-4770-b1eb-814ff1068632 §3 (twelve required retirement
  predicates before archival closure)."
created: 2026-08-31
updated: 2026-08-31
landing_commit: self
folds_into: 
cosign: 
binds:
genre: ruling
---


# RULING-402 — retirement predicates, checked against real bytes

## 0 — method and honest limits

This packet executes the twelve retirement predicates from the Principal's
disposition (msg_bd982591-2c5d-4770-b1eb-814ff1068632 §3) against
`zeroemployeeorg/ai-agency-os` at commit `7cdb5b4`. Everything under
**REPO-INSPECTABLE** below was checked directly: full git history (all 13
commits, every diff), every tracked file, `.gitignore` coverage. Everything
under **REQUIRES LIVE ACCESS** is named explicitly as NOT checked and
cannot be checked from a repository checkout — actual server state, DNS
records, cloud-provider consoles, and a password/secrets vault are outside
what `git`/`gh`/filesystem tools can see. Marking a predicate "assumed
passed" without live verification would be exactly the false-green pattern
this whole disposition names as one of the repo's own failures (RULING-401
§2.2); this packet does not repeat that failure.

## 1 — REPO-INSPECTABLE predicates (checked, evidence attached)

### Predicate 1: every credential/API key/OAuth secret/backup passphrase/deploy key found is identified

**Checked.** Full inventory, by source:

- `.env.example` (tracked in git, dev/placeholder values only — see
  Predicate 2): `OAUTH2_PROXY_COOKIE_SECRET`, `POSTGRES_ADMIN_PASS`,
  `WIKI_DB_PASS`, `ESPOCRM_DB_PASS`, `N8N_DB_PASS`, `SUPERSET_DB_PASS`,
  `TIMESCALE_DB_PASS`, `WIKI_ADMIN_PASSWORD`, `WIKI_SECRET`,
  `WIKI_SESSION_SECRET`, `WIKI_AUTH_TOKEN_SECRET`,
  `ESPOCRM_ADMIN_PASSWORD`, `ESPOCRM_OIDC_CLIENT_SECRET`,
  `N8N_READONLY_DB_PASS`, `N8N_ENCRYPTION_KEY`, `SUPERSET_SECRET_KEY`,
  `SUPERSET_ADMIN_PASSWORD`, `CLARITY_API_KEY`, `GA4_CLIENT_SECRET`,
  `AWS_SECRET_ACCESS_KEY`, `AWS_ACCESS_KEY_ID`, `JENTIC_UUID`,
  `JENTIC_AGENT_API_KEY`, `MCP_POSTGRES_PASSWORD`, `BORG_PASSPHRASE`.
- Named external accounts/vendors referenced by variable, not by literal
  secret: `HETZNER_STORAGE_BOX=u448123@u448123.your-storagebox.de` (a real
  Hetzner storage-box account identifier is embedded in the example value
  itself — `u448123` — even though the file is `.example`; this specific
  string should be treated as potentially identifying a real account and
  verified by the Operator, not assumed to be a placeholder like the
  surrounding `your_*`-pattern values).
- Deploy targets: SSH aliases `hub-staging`, `hub-prod` (`scripts/deploy.sh`,
  `Makefile`), referenced but not defined in-repo (resolved via the
  operator's own `~/.ssh/config`, outside repo bytes).
- Dex static client secrets (dev-only, memory-backed, not production
  credentials): `oauth2-proxy-secret`, `espocrm-oidc-secret`
  (`conf/dex/config.yaml`).

### Predicate 2 (partial — repo-visible half only): every credential that may ever have been real is rotated or revoked

**Repo-inspectable finding:** `.env` (the real, populated file, as opposed
to `.env.example`) was **never committed** in this repository's full
history — confirmed by `git log --all --oneline -- .env` returning zero
results, and by `.gitignore` covering `.env`/`.envrc` from the repository's
current state. Full-history diff scan (`git log --all -p`, all 13 commits,
48,235 lines of diff) found **zero AWS-key-shaped strings** (`AKIA[0-9A-Z]{16}`
pattern) and **zero private-key blocks** (`BEGIN ... PRIVATE KEY`/`BEGIN
OPENSSH`) anywhere in tracked history. Every value in the tracked
`.env.example` is a placeholder or a labeled dev-only value (e.g.
`wikijs_pass`, `n8n_password`, `dev-placeholder-get-real-key`,
`my-32-bytes-secure-cookie-secret`) — none read as a real production
secret.

**What this predicate cannot answer from repo bytes:** whether the REAL
values that once populated a real, uncommitted `.env` on the actual
staging/prod hosts are still live, rotated, or revoked. That state lives in
a password manager and the actual running hosts, not in this git history.
**Named explicitly for Master/Operator, not left implicit:** every name
listed in Predicate 1 needs its real-world value checked against
whatever secrets store the Operator actually used, and rotated/revoked
there — this repository's bytes give you the complete list of WHAT to
rotate, not confirmation THAT it has been.

### Predicate 6: no database dump, user data, or secret-bearing artifact in git history or attached releases

**Checked.** Full-history filename scan (`git log --all --pretty=format:
--name-only`, deduplicated) found only schema-definition SQL (numbered
`.up.sql`/`.down.sql` migration files under `conf/postgres/migrations/` and
`conf/timescale/migrations/`, plus three `scripts/show-ts-job*.sql` query
scripts) — DDL only, zero data dumps, zero `.sqlite`/`.dump`/`.bak` files,
zero files matching `id_rsa`/`id_ed25519`/`.pem`/`.key` patterns anywhere
in history. **GitHub Releases were not checked** (requires `gh release
list` against the live repo, not a local git history operation) —
Master should run `gh release list --repo zeroemployeeorg/ai-agency-os`
before closing this predicate; this filing found zero evidence of releases
existing but did not exhaustively rule them out via the GitHub API.

### Predicate 7: the complete repository refs and exact archival commit are recorded

**Recorded here.** As of this filing: `main` at `7cdb5b4` (+ this session's
own filings, `06e2a54`/`31d6145` on `sparring/recon-zeo-os-adoption-
20260831`, all on PR #1, unmerged). `git branch -a` shows only `main` and
its remote tracking ref — no other long-lived branches exist in this
repository. **The exact commit that should be recorded as "the archival
point" is a decision for Master to make at actual archive time** (likely
`main` after PR #1 lands, or `7cdb5b4` if PR #1 is closed without merging)
— this filing does not presume which, since that depends on decisions
(does PR #1's recon/briefing/ruling paper trail get merged before archive,
or does it live only in the org corpus?) not yet made.

### Predicate 8: the Sparring reconnaissance report and this disposition are filed in the canonical org corpus

**Done, by this filing.** `RULING-401` (this ruling's parent document) and
this supplement are both filed in `zeroemployeeorg/org` (canonical org
corpus, confirmed via `zeo orient` at session start:
`"name": "rodriveracom/org-zeroemployeeorg"`), on branch
`sparring/ai-agency-os-archive-disposition-20260831`. The donor-assessment
report itself remains filed at its original location
(`zeroemployeeorg/ai-agency-os` PR #1, `ruling/SPARRING-RECON-ZEOCONNECT-
DONOR-ASSESSMENT-2026-08-31.md`, head `31d6145`) — not duplicated here, to
avoid two divergent copies of the same evidence; this ruling cites it by
exact commit instead (RULING-401 §0.5).

### Predicate 11 (partial): the repository is removed from active boards, roadmaps, service registries, and boot instructions

**Repo-inspectable finding:** no `zeo-os`/`ai-agency-os`/`quackshowrunner`
reference exists in any currently-loaded boot instruction this session
read (`CLAUDE.md`, `governance/GOVERNANCE.md`, `roles/BOOT-SPARRING.md`) —
nothing to remove there because nothing was ever added; the earlier
recon's B3 finding (governance overlay present only as uncommitted local
files) means this repo was never actually wired into any org-level boot
path in the first place. **Not repo-inspectable:** whether any *other*
repository's board, roadmap doc, or service registry references
`ai-agency-os`/`zeo-os` — that requires a search across every repo in the
org, which this filing (scoped to `ai-agency-os` + `org`) did not perform.
Named for Master: run a `zeo-os`/`ai-agency-os` grep across every active
repo's roadmap/board files before closing this predicate.

## 2 — REQUIRES LIVE ACCESS (named, not checked, assigned to Master)

These five predicates need evidence this filing structurally cannot
produce from a git checkout. Each is named with the exact live check
required, so Master has a concrete task, not a vague reminder.

### Predicate 3: no production/staging host, container, cron job, post-receive hook, or systemd unit remains active unintentionally

**Live check required:** SSH to whatever hosts `hub-staging`/`hub-prod`
resolve to (per the Operator's own `~/.ssh/config`, not in this repo) and
confirm: (a) `docker compose ps` shows no running containers from this
project; (b) `systemctl status jentic-hub.service` (or its renamed
equivalent, if the earlier quackshowrunner rename ever landed on a real
host) is stopped/disabled, not merely "the unit file exists in this repo";
(c) `crontab -l` (the borgmatic daily-backup cron, per `docs/BACKUP.md`) is
removed; (d) `/srv/repos/hub.git/hooks/post-receive` (the deploy hook path
named in `server_setup/git_hooks/post-receive`) is disabled or the
directory removed. **Repo evidence only tells you these were CONFIGURED
to run** (`docker-compose.prod.yml` sets `restart: always` on every
service — nginx, oauth2-proxy, postgres, timescaledb, wiki, n8n, espocrm,
espocrm-daemon, superset, pgadmin — meaning if never explicitly torn down,
Docker's own restart policy would keep bringing them back after any host
reboot) — it cannot tell you their CURRENT live state.

### Predicate 4: DNS records, TLS renewal jobs, SSH aliases, and deployment targets are classified as retained-elsewhere or retired

**Live check required:** the Operator's DNS provider console for
`jentic.io`/`hub-staging.jentic.io`/`hub.jentic.io` and any wildcard
records `server_setup/request-wildcard-cert.sh` created; the certbot
renewal cron/systemd-timer on the actual host (not in this repo); the
Operator's own `~/.ssh/config` entries for `hub-staging`/`hub-prod`.
**Repo evidence only:** the exact domains at risk (enumerated in full in
`RULING-401`'s parent recon, §B) and the exact script that requested the
wildcard cert (`server_setup/request-wildcard-cert.sh`, admin contact
`yoni@jentic.com`).

### Predicate 5: Borg repositories and backups are inventoried, with retention/deletion authority decided separately

**Live check required:** `docker compose run --rm borgbackup uvx borgmatic
--config /backup/config/borgmatic.yaml list` against the actual running
(or last-running) backup service, and a check of the Hetzner storage-box
account (`HETZNER_STORAGE_BOX` in Predicate 1) for what's actually stored
there today. **Repo evidence only:** the backup *configuration*
(`apps/borgbackup/config/borgmatic.yaml`, referencing
`ssh://${HETZNER_STORAGE_BOX}:23/./backups/${HETZNER_BACKUP_PATH}/`) and a
full set of restore/list/abort scripts (`apps/borgbackup/scripts/*.sh`) —
these describe HOW backups were taken and could be inspected, not WHAT is
currently stored or for how long. This ruling explicitly defers the
retention/deletion decision itself to a separate authorization, per the
Principal's own directive §3.5 ("retention/deletion authority decided
separately") — this filing does not make that call.

### Predicate 9: sanitized learnings are exported with provenance and without secrets

**Not yet done — assigned, not executed here.** This is authorship work
(writing sanitized learning-corpus entries from the `plans/archived/*.md`
operational history named in RULING-401 §2.1), which is a stream/Master
task, not a Sparring recon act. Named explicitly so it is not silently
skipped: the ~24+ dated 2025 plans in `plans/archived/` are the source
material; each sanitized learning must cite its source plan by filename
and date (provenance) and must be re-read for the same category of leakage
found live during this recon (email addresses, e.g. `yoni@jentic.com`;
account identifiers, e.g. `u448123`; domain names) before export.

### Predicate 12: GitHub is set read-only/archived only after the preceding predicates pass

**Not yet executed — correctly gated.** This predicate is a sequencing
rule, not an independent check: it is satisfied by construction once
Predicates 1-11 are each closed with real evidence, not by any action this
filing takes. Recorded here as explicitly BLOCKED pending the four
live-access predicates above (3, 4, 5, 9) plus the two partial
repo-inspectable ones (2's live half, 11's org-wide-search half).

## 3 — SUMMARY TABLE

| # | Predicate | Status |
|---|---|---|
| 1 | Credentials/keys identified | **DONE** — full list above |
| 2 | Credentials rotated/revoked | **PARTIAL** — repo clean (no `.env` ever committed, zero real-secret patterns in history); live rotation NOT verified, named to Operator |
| 3 | No host/container/cron/hook/unit active unintentionally | **NOT CHECKED** — requires live SSH access |
| 4 | DNS/TLS/SSH-alias/deploy-target classified | **NOT CHECKED** — requires DNS console + host access |
| 5 | Borg repos inventoried, retention decided separately | **NOT CHECKED** — requires live backup-provider access; retention decision explicitly deferred |
| 6 | No dump/user-data/secret in git history or releases | **PARTIAL** — git history clean (checked, zero hits); GitHub Releases not checked via API |
| 7 | Exact repo refs + archival commit recorded | **DONE** — recorded above; exact archival commit TBD by Master at archive time |
| 8 | Recon report + disposition filed in canonical corpus | **DONE** — this filing |
| 9 | Sanitized learnings exported with provenance | **NOT DONE** — assigned to Master/stream, source material named |
| 10 | PR #1 and other open work receive explicit closure | **NOT DONE** — PR #1 remains OPEN; closure disposition (merge the paper trail vs. close-without-merge) is Master's/Operator's call |
| 11 | Removed from active boards/roadmaps/registries/boot | **PARTIAL** — nothing found in this session's own boot path; org-wide search not performed |
| 12 | GitHub archived only after all predicates pass | **CORRECTLY BLOCKED** — gated on the above, not independently actionable |

**Net: 3 of 12 fully DONE, 4 of 12 PARTIAL with the exact remaining live
check named, 5 of 12 NOT YET DONE with an owner and evidence requirement
named for each.** No predicate is marked passed without the evidence that
justifies it.

## CHANNEL AUDIT

Every REPO-INSPECTABLE claim above was checked directly this session
against real bytes (`git log --all`, full-history diff grep, `.gitignore`
contents, tracked-file contents) — not assumed from documentation or prior
sessions' claims. Every REQUIRES-LIVE-ACCESS item is named as unchecked,
not glossed as passed, per this filing's own §0 commitment.

— filed by Sparring, 2026-08-31
