**Created:** 2026-10-23T13:05Z · **Last-updated:** 2026-10-23T13:05Z · **Status:** FINDING (read-only research for the runtime Architect; no repo, config or mailbox was changed)

# Product boundary: zeofetch and zeocreator (which domain owns them)

The question: does each product belong to ZEO infrastructure, to DuckTyper (`dt-`), or should it split, with the reusable part going into an existing shared product? Two tests apply. First, being used by several brands does not make something infrastructure. Second, general infrastructure must not move into DuckTyper just because the newsroom used it first.

## Sources read (exact heads)

The local clones were behind, so I downloaded the upstream `main` tarballs into the session scratchpad.
- **zeofetch:** rodriveracom/zeofetch@7bba3155, 2026-10-23T04:23Z. It is PRIVATE, repo id 1423654259, created 2026-10-17. The local fork clone `/Volumes/ZeoWork/zeofetch/zeofetch` sits at 2c87da0 (10-18), which is stale.
- **zeocreator:** zeroemployeeorg/zeocreator@6b509e5b, 2026-10-18. It is PUBLIC, MIT-licensed and published on PyPI, repo id 1357757063. `profrodai/zeocreator` redirects to it. The local clone at `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator` is the matorclawson fork at 44923a3.
- **Records:** `/Volumes/ZeoWork/zeo-evidence/architect/threads/`, `/Volumes/ZeoWork/zeofetch/CHARTER-zeofetch-v2.md`, rodriveracom/org-zeroemployeeorg `projects/{zeofetch,zeocreator}/sow/` (via the API), and the Architect memory files.

In the citations below, `zf:` means the zeofetch upstream tree and `zc:` means the zeocreator upstream tree.

---

## 1. zeofetch

### 1.1 What it actually provides
- **Self-description:** "Newsletter-first RAW collection for the zeo infrastructure layer" (zf:README.md:3). It has no installable distribution: `pyproject.toml` contains only ruff and mypy settings (zf:pyproject.toml:1-10). It uses the standard library only (zf:README.md:21-23) and does not import zeocore (grep found nothing).
- **Entry points:** `python3 -m zeofetch.gmail` (zf:README.md:7; zf:zeofetch/gmail.py:1344), `python -m zeofetch.arxiv_collect` (zf:zeofetch/arxiv_collect.py:249-250), the `zeofetch.arxiv_worker` subprocess (zf:zeofetch/arxiv_collect.py:65) and the `pair.py` CLI (zf:zeofetch/pair.py:346). There is also an OFF-only Chrome extension preview named "Zeo browser pool — OFF development" (zf:browser/manifest.template.json:3).
- **Modules (7,461 Python lines):**
  - `raw.py`: a frozen RAW run and store with SHA-256 provenance and tombstones (849 lines).
  - `gmail.py` and `broker_http.py`: the paired-instance Broker caller for Gmail, fixed to the origin `https://broker.connect.zeo.ac` (zf:zeofetch/gmail.py:39).
  - `pair.py`: ZEOconnect device pairing.
  - The arXiv modules `arxiv_atom`, `_scan`, `_http`, `_pacing`, `_attempts`, `_pages`, `_purge`, `_collect`, `_worker` and `_mailing`.
  - `browser_intake.py`: the X List capture ledger.
  - `social_offline.py`: X and Reddit fixture adapters.
  - `source_state.py` and `native_source_state.py`: the admission query.

### 1.2 Editorial and publishing policy inside it
The source selection is hardcoded, and it was chosen for editorial needs:
- **arXiv categories:** `CATEGORIES = {"cs.LG","cs.CL","cs.AI"}` (zf:zeofetch/arxiv_atom.py:15) and `QUERY = "cat:cs.AI OR cat:cs.CL OR cat:cs.LG"` (zf:zeofetch/arxiv_scan.py:16). A different set, which adds stat.ML, appears at zf:zeofetch/arxiv_mailing.py:14.
- **Reddit:** an allowlist of `SUBREDDITS = {"MachineLearning","LocalLLaMA"}` (zf:zeofetch/social_offline.py:19).
- **X:** the source is "operator-curated public X Lists … public researchers he selects" (zf:docs/social-offline-v0.md:6-9). The capture is bound to a List (zf:zeofetch/browser_intake.py:159-162). Caps are 300 a day and 50 a batch (zf:zeofetch/browser_intake.py:22-23).
- **Gmail:** scope is a newsletter label and query, which fails with `newsletter-label-not-uniquely-bound` (zf:zeofetch/gmail.py:645). The README names the purpose: "zeonewsroom selects clean items for Rasa newsletter issue 2" (zf:README.md:11-13).
- **The DT handoff:** "before handing them to DT" (zf:zeofetch/browser_intake.py:219); PR #21 "Read retained arXiv metadata for explicit DT handoff".
- **Who sets the priorities:** dt-library "owns the feedback … These set zeofetch's source priorities" (threads/DESIGN-knowledge-base-and-newsroom-split-v1-2026-10-17.md:53).
- **What is not in it:** rankings, personas and scoring.

### 1.3 General-purpose parts
These parts have no editorial content of their own:
- the frozen RAW custody store, with immutable blobs, tombstones, deletion recovery and a lock (`raw.py`);
- persistent pacing per HOME (zf:zeofetch/arxiv_pacing.py:1-25);
- attempt reservations and retry holds (`arxiv_attempts.py`);
- the bounded, fixed-host, no-redirect transport (zf:zeofetch/arxiv_http.py:1-27);
- source-state admission (`source_state.py`);
- the device pairing and Broker client (`pair.py`, `broker_http.py`). These duplicate zeocore's public `zeo_core/integrations/hosted/pairing.py` ("Explicit device pairing and secure local custody for ZEOconnect sessions"), which dt-newsroom already uses (zeonewsroom/scripts/hubspot_issue_transport.py:1-8).

**Unrelated ZEO consumers: none found.** zeoconnect mentions zeofetch only in tests (zeoconnect/tests/test_gmail_page_golden.py:3; tests/test_web_consumer.py:964). The only reason given for putting it in the zeo layer is hypothetical: "reusable for the future data properties" (CHARTER-zeofetch-v2.md:13; DESIGN…split-v1:47). That data-properties layer is "not yet ruled" (memory future-data-properties-layer.md:10).

### 1.4 Current consumers
- **dt-library** is the only one: "Read retained RAW through the agreed zeofetch interface" (/Volumes/ZeoWork/dt-library/dt-library/docs/newsletter-v0.md:41,111,145).
- **GitHub code search:** "zeofetch" appears only in rodriveracom/zeofetch, dt-library and org-zeroemployeeorg.
- **The operator's rule:** consumers read dt-library, never zeofetch (memory arxiv-only-zeofetch-pool-dt-library.md:11-18).
- **Downstream products:** profrod.ai news comes from the pool through dt-library (threads/DECISION-operator-2026-10-23-profrod-lineages-flywheel-and-news-sources-v1.md:25-29).

### 1.5 Who owns its roadmap and outcomes
- **The seat:** `zeofetch`, displayed as `zeofetch-maintainer` (threads/stabilization/DECISION-naming-identity-v3-2026-10-19.md:19).
- **The charter:** v2, set by the Architect on the operator's go of 10-17 (CHARTER-zeofetch-v2.md:1-13).
- **The SOW:** zeofetch-SOW-01. It has 11 amendment files up to 10-23 (org-zeroemployeeorg projects/zeofetch/sow/zeofetch/). The work repo is rodriveracom/zeofetch.
- **Review route:** the council reviews and the Architect signs.
- **Operator decisions that set its scope:**
  - 10-17: the split, plus "zeofetch (zeo layer)" approved [yes] (DESIGN…split-v1:84);
  - 10-21: only zeofetch downloads arXiv;
  - 10-23: zeofetch owns the X and Reddit sources, through their official APIs via ZEOconnect (DECISION-…-news-sources-v1:36,46).
- **Kept by the rename decision:** "Kept: … zeofetch" (threads/DECISION-repo-renames-go-v2-2026-10-17.md:27).
- **Operational outcome:** Gmail ingestion EXECUTING (threads/ZEO-ORG-OVERVIEW-v6-2026-10-19.md:196).

### 1.6 Recommendation: move it into DuckTyper as `dt-fetch`
The operator defined domain (b) as "content discovery and acquisition for editorial work", and that is exactly what zeofetch's code does:
- its source sets are editorial picks;
- its only consumer is dt-library;
- dt-library's editorial feedback sets its priorities.

The general-purpose parts have no unrelated consumer today, so keeping the whole product in ZEO on their account would be the reverse mistake.

The split, without creating a new service:
- **(a) Broker and pairing transport:** it should use zeocore's existing `integrations/hosted` client instead of its own copy.
- **(b) X, Reddit and Gmail provider access:** this stays with ZEOconnect, as the operator already ruled on 10-23.
- **(c) Frozen RAW custody, pacing and attempt journals:** zeocore is the designated home. Move them there only when a named second consumer outside editorial work exists, such as a data property. Until then, keep them free of editorial imports inside dt-fetch, so that extracting them later is cheap.

**Caveat:** this reverses the operator's own 10-17 "zeo layer [yes]" and the 10-17 "Kept" list, so it needs his explicit word.

### 1.7 Migration implications (zeofetch)
- **Product name:** zeofetch becomes dt-fetch. Update the live records and the 10-21 arXiv rule ("only dt-fetch downloads arXiv; dt-library pools"). Historical SOWs and rulings keep their names (DECISION-repo-renames-go-v2:38).
- **GitHub:**
  - rodriveracom/zeofetch becomes rodriveracom/dt-fetch. It stays private, so it stays under rodriveracom (memory repo-home-private-rodriveracom.md:8-11). dt-fetch is free: the API returns 404.
  - Rename the matorclawson fork as well.
  - Add the zeomerger and council config entries under both names, keyed on id 1423654259, before the rename (DECISION-repo-renames-go-v2:32).
- **Package, module and CLI:**
  - There is no distribution to rename. The module path `zeofetch.*` is used by `-m` invocations and by the worker subprocess (arxiv_collect.py:65). Renaming it is optional; if it is renamed, `zeofetch` needs a shim.
  - **Do NOT rename the persisted format identifiers:** `zeofetch-raw-store/v1`, `zeofetch-raw-run/v1`, `article-v2`, `zeofetch-arxiv-*`, `zeofetch-source-authority/v0`, `zeofetch-owner-stop/v1` and `zeofetch-device-pairing/v1` (raw.py:45,50,542; arxiv_scan.py:42,189; native_source_state.py:169,536,658; pair.py:69). Stores refuse unknown markers (README.md:111-114).
  - Keep the default paths `~/.local/share/zeofetch/raw` and `ZEOFETCH_RAW_ROOT` (raw.py:57), or add fallbacks.
  - **Highest-risk item:** the pacing root `~/.local/state/zeofetch/arxiv-api-pacing` (arxiv_pacing.py:25) must not change silently. A second pacing root means two independent arXiv writers, which is exactly the org-wide rate-limit risk the 10-21 rule prevents.
  - Update the User-Agent repository URL (arxiv_http.py:25-26).
  - The ZEOconnect device name `"zeofetch"` (pair.py:42) and the existing paired grant should stay. Renaming them would force a re-pairing, which is an operator step. Whether ZEOconnect records the grant under that name is UNKNOWN.
- **Seat display name:** zeofetch-maintainer becomes dt-fetch-maintainer (naming v3: `<repository>-<role>`).
- **Stable identity and routing:**
  - Keep the mailbox id `zeofetch`. Naming v3 makes the mailbox id "routing only until zeomessenger ships aliases" (DECISION-naming-identity-v3:56,65).
  - I found no seat-alias support on zeomessenger upstream 92695ab. Only `zmail` is a CLI alias (README.md:25). Treat mailbox aliases as NOT SHIPPED.
  - The waker map and council seat lists keep `zeofetch`.

---

## 2. zeocreator

### 2.1 What it actually provides
- **Self-description:** "The open protocol for continuous editorial and creator operations" (zc:README.md:5). It is a "public library of pure capabilities and the contracts around them" with no runtime, credentials or provider (zc:AGENTS.md:3-6).
- **Names:** distribution `zeocreator` 0.6.0 (zc:pyproject.toml:6-7), import `zeo_creator`, CLI `zeo-creator` (zc:pyproject.toml:35-36; zc:README.md:75-76).
- **CLI verbs:** capabilities, contracts list/export, contract-schema, doctor, lint-thread, runtime-provider and help (zc:src/zeo_creator/cli.py:71-285).
- **29 `creator.*` capabilities:** these include story dossiers, editorial agendas, editions, briefs, news articles, commentary, newsletters, the email campaign/message/sequence capabilities, corrections, distribution and performance (grep of `src`).
- **Also included:**
  - a deterministic thread linter (zc:src/zeo_creator/thread_lint.py:1-6);
  - the private TypeScript package `packages/publication-core` (zc:packages/publication-core/package.json:2-4), gated in zc:Makefile:116-117;
  - shared RFC 8785 (JCS) vectors (zc:contracts/jcs-shared-vectors-v1.json).

### 2.2 Editorial and publishing policy inside it
**The whole domain is editorial and publishing work.** By the operator's ruling of 10-11, house opinion is excluded. AGENTS.md forbids "house scorers, lexicons, thresholds, personas, profiles or publication names" (zc:AGENTS.md:50-51), and the architecture tests enforce that ban (zc:tests/test_architecture.py:8,37,47). The opinionated parts live in private dt-newsroom (memory zeocreator-public-zeonewsroom-private.md:12-22). Personas appear only as caller-supplied refs (zc:src/zeo_creator/contracts/commentary.py:55,69).

### 2.3 General-purpose parts
- **JCS shared vectors:** zeoconnect, a ZEO infrastructure product, consumes them ("zeocreator's shared JCS vectors v1, G8": zeoconnect/app/api/protocol.py:96; app/broker/member.py:1610; tests/test_api.py:393). zeocore already has JCS (zeo_core/adapters/runtime_host/canonical.py) and its own vectors (zeocore/contracts/broker-1.4/digest-vectors.json).
- **publication-core:** this is TypeScript website infrastructure for publishing sites. It is consumed, or snapshotted, by:
  - rodriveracom/dt-publication-platform, whose README says "Creator retains ownership and release authority … Architect confirmed 2026-10-16";
  - zeo-site (homepage/provenance/publication-core.json, sourced from dt-publication-platform@b79bf5eb);
  - profrod-site;
  - RasaHQ/rasa-community (Makefile:837, "Unwired … source qualification").
- **The operator on 10-16 about publication-core:** "zeocreator is for authoring of content, not for shared website infrastructure". Conflict C15 proposes dt-publication-platform as its home (threads/stabilization/CONFLICT-TRIAGE-v1-2026-10-18.md:231-240).

### 2.4 Current consumers
- **dt-newsroom** pins `zeocreator==0.5.4` (rodriveracom/dt-newsroom pyproject.toml:26; local zeonewsroom/pyproject.toml:23). Its tests use the linter identity `zeocreator.lint-thread` (tests/test_thread_linter_creator.py:22).
- **dt-animationstudio** (ducktyper) uses `@ducktyper/zeo-creator-adapter` (packages/zeo-creator-adapter/README.md:1-12; contracts/pin.json:2).
- **dt-broadcastingstudio** has a Node port of the contracts (scripts/creator/contract.mjs:1-10).
- **zeoconnect** uses the JCS vectors only.
- **zeocore's release tooling** lists it as a PyPI target (zeocore/src/zeo_core/release/pypi/targets.py:49-51).
- **sovereign-agent:** no current code reference found. Only September briefs mention it.

### 2.5 Who owns its roadmap and outcomes
- **The seat:** `zeocreator`, displayed as `zeocreator-maintainer`. It runs on Claude (zeomessenger/deploy/codex-seats.json:29-32; DECISION-naming-identity-v3:28).
- **SOWs:** ZEOCREATOR-SOW-01…06 and zeocreator-SOW-24…26 (org-zeroemployeeorg projects/zeocreator/sow/zeocreator/).
- **Status:** PARKED (ZEO-ORG-OVERVIEW-v6:206). Open PRs are #38 and #40.
- **Rulings:** the operator's topology ruling of 10-11 calls it "Ducktyper Creator", in the studio layer (memory org-topology-factory-studio-mastheads.md:15-19). The 10-17 rename go-v2 decided `zeroemployeeorg/zeocreator → zeroemployeeorg/dt-creator`, with "PyPI name unchanged" (DECISION-repo-renames-go-v2:22).
- **Not carried out:** dt-creator still returns 404 today, and this gap was already flagged (threads/stabilization/ARCHIVE-26-CONSEQUENCES-v1-2026-10-18.md:155). zeomerger draft configs carry `zeroemployeeorg/dt-creator` aliases (threads/zeomerger-kb-v1/config-new.json:698,1009). Whether the installed configs carry them is UNKNOWN: the local zeomerger and zeocouncil clones show neither alias.

### 2.6 Recommendation: rename it into DuckTyper as `dt-creator` and split two pieces out
This was already decided. The capability set is authoring and editorial work, with no ZEO infrastructure function.

Two pieces leave the repo:
- **publication-core** goes to rodriveracom/dt-publication-platform, which is TypeScript publishing-site infrastructure. That closes C15 and marks RULING-shared-education-core-home-zeocreator-v1-2026-10-14 SUPERSEDED.
- **The JCS shared vectors** go to zeocore, which already owns canonicalization and digest vectors that zeoconnect consumes. Creator then cites the zeocore vectors.

### 2.7 Migration implications (zeocreator)
- **Product name:** ZEO Creator becomes DuckTyper Creator / dt-creator. Update the README title and badges (zc:README.md:3-16).
- **GitHub, public:**
  - Rename id 1357757063 to zeroemployeeorg/dt-creator, as decided.
  - Alternatively, transfer it to the `ducktyper-ai` org, which exists (the API resolves it). The repo-home rule says "public goes under its own org", but a transfer needs the operator's word (memory repo-home-private-rodriveracom.md:11-14).
  - Public consequences: 26 in-repo references to `zeroemployeeorg/zeocreator`. The PyPI project URLs (zc:pyproject.toml:29-33) and CI badges change. The docs site `site_url: https://zeroemployeeorg.github.io/zeocreator/` (zc:mkdocs.yml:3) changes path. To my knowledge GitHub Pages does not redirect after a rename (UNVERIFIED), which would break the public docs links.
  - **PyPI Trusted Publishing is bound to the repository name and workflow** (zeocore targets.py:51; precedent at :49-50). It must be re-bound on PyPI and in zeocore's TARGETS before the next release, or the publish fails.
- **Package, module and CLI:**
  - Keep the PyPI distribution `zeocreator`, the import `zeo_creator` and the CLI `zeo-creator` for now. A rename means a new PyPI project, and consumers pin 0.5.4. The previous rename from `zeo-creator` to `zeocreator` already cost a manual uninstall (zc:README.md:76-78).
  - A `dt-creator` distribution can come later as a new name plus a compatibility shim.
  - Released schema and identity strings (`zeocreator.*/v1`, `zeocreator.lint-thread`, `thread-lint-rules/1`) are frozen per release (zc:AGENTS.md:52-53) and are matched by dt-newsroom. Do not rename them in place.
  - Capability ids `creator.*@x` are neutral and need no change.
  - The ducktyper adapter's package name `@ducktyper/zeo-creator-adapter` is optional cosmetics.
- **Seat display name:** zeocreator-maintainer becomes dt-creator-maintainer.
- **Stable identity and routing:**
  - Keep the mailbox id `zeocreator` (zeomessenger/deploy/seats.json:15; codex-seats.json:29).
  - Keep the council mapping `"zeroemployeeorg/zeocreator": ["zeocreator"]` (zeocouncil/deploy/config-v1.json:58,110-111) and add the dt-creator repo key alongside it.
  - zeocore fixtures use `prn_zeocreator` (contracts/broker-1.4/digest-vectors.json:338). Those are fixture data and can stay.
  - Mailbox aliases are not shipped (see 1.7).

## UNKNOWN or not verified
- Whether the installed zeomerger and council configs already alias dt-creator, or include zeofetch.
- Whether ZEOconnect keys zeofetch's grant to the device name "zeofetch".
- Whether GitHub Pages redirects after a rename.
- Whether `ducktyper-ai` is the agreed home for public dt- repos (D5 was open on 10-11).
- Whether zeointegrations (public, README only on main, pushed 10-17) is a live home for anything. It was not used in either recommendation.
