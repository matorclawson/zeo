---
design: unified-ci-strategy-v1
project: zero-employee
genre: design
created: 2026-10-14
status: OPEN
---

QUESTION: Should the fleet use one exact-source gate contract across eligible GitHub-hosted and isolated native/provider execution, or require every repository's full gate on one provider before migrating anything?

APPROACHES:
- name: One contract, qualified execution classes, staged per-repository migration
  evidence: Public Core/Creator already use hosted Ubuntu; private Architect uses hosted macOS but its current private-fork policy prevents PR runs. Messenger's full gate has Mac/relay/live-store dependencies; Pomar includes Swift/signing/Virtualization. Runtime and records retain existing native/legacy providers. Actual full receiving522 completed in9s, while native UI and mutation gates have different obligations.
  tradeoff: Preserves native and database coverage while moving eligible stateless jobs, but requires exact source/runner/issuer admission per class and an independent publisher. Public/private visibility alone cannot choose a runner or prove qualification.
- name: One full-gate provider for all repositories
  evidence: A single provider could offer one queue, receipt and administration model; the current inventory contains Python, Go, Node, Swift, macOS UI/codesign/VM and disposable PostgreSQL gates.
  tradeoff: Requires proving every tool, architecture, database and native capability first. Hosted Mac has virtualization limits; local provider/scheduler gaps are still explicit. Replacing full gates with portability subsets would lose required coverage.

NOT DECIDING HERE: Paid resource enrollment, private Actions policy/budgets, new provider/runner/UID/key installation, deleting runtime services, changing release/signing authority, shortening mandatory gates, retiring current required contexts before replacements prove, or claiming complete fleet coverage from the installed Merger's18-repository list.

## Inventory boundary and source custody

This is a provisional strategy from19 exact retained owner/courtesy reports plus RT's own gold inventory and ownerless Sovereign readback. Reports are observations at their stated Oct14 times, not fresh final merge/activation proof. SOW528 evidence hashes each supplied report and copies Sovereign's read-only source/metadata; no file, workflow, service or rule has been deleted/changed for inventory.

The installed Merger18 baseline has15 reported/read rows,3 missing rows. A row being present is not complete timing, ownership or exact-head eligibility evidence. Extra Merger and Rasa-community reports are outside that baseline; DuckTyper Ops' pinnedv0.1.8 is not DuckTyper gold. Other fleet-owned repositories may exist; Architect's ownership register must close the scope. Machine-local consumer clones and account services are separate from committed gold configuration.

| Gold repository | Evidence pin/owner | Current gate or missing input |
| --- | --- | --- |
| profrodai/sovereign-agent PUBLIC | RT owner=none/Architect-read,8c1d77bd9543ae6515e612392cbec87fec336af9 |3 Ubuntu workflow files; main has no required CI. Two recent CI failures20/23s are not a passing-gate average.17 zeo workflow elapsed proxies average4.91min, not billed job time. zeo workflow installs retired Python zero-employee0.12.0; reviewed replacement needed |
| rodriveracom/org-profrodai PRIVATE | Profrod7ff93f073faa0a0bfca3f5deeebcfa0987267dc8 |No root Makefile/workflow; external zeo context issuer15368; records schema gate, not a fabricated make verify |
| rodriveracom/org-rasahq |MISSING owner gold block |Do not substitute Rasa-community courtesy report |
| rodriveracom/org-zeroemployeeorg PRIVATE | Ledger report7e3876fd, main inventory in report |No tracked Actions workflow, one registered legacy workflow;8 Woodpecker configs and wheel. Required ci/zeo/org, actual publisher to reconcile; reported verify68s local, not hosted average |
| rodriveracom/profrod-site PRIVATE | Profroddce0bc69c7374c4c63d03d02a2650c7df5e298d2 |No workflows; CI exact[]. Husky precommit transforms/stages assets; prepush subset. Full current gold timing UNKNOWN; old20s hook comment not current full gate |
| rodriveracom/zeo-site |MISSING owner gold block |No runner or deletion assumption |
| rodriveracom/zeoapp |MISSING owner gold block |Native UI/full make verify obligations remain; consumer messages cannot replace owner inventory |
| rodriveracom/zeoarchitect PRIVATE | Architectb3dfd5b, reported short head |macos-15 verify-full PR/push workflow; current fork policy prevents actual private-fork runs. Recent7–13min workflow elapsed vs local15s verify/25–30min mutations; one recent failure, no fake passing average |
| rodriveracom/zeobroadcastingstudio PRIVATE | ZBS28bf3969 tree;6da7dacb gate |No workflows; manual/provider full gate69.8s warm. Network pin-status and Node dependencies require exact offline closure; cold/hosted timing UNKNOWN |
| rodriveracom/zeobroadcastingstudio-assets PRIVATE | ZBS gold main, exact head not returned |No workflow; ENGINE.lock + content gate builds pinned engine. Its cost is not a second independent engine average; exact engine/content pair needed |
| rodriveracom/zeoconnect PRIVATE | Connect67e3931a, short head |No workflow; verify62–75s local,325 PG tests deferred. venue-qualify PG17 is separate required behavior proof; legacy Vercel deployment candidate is not legacy CI |
| rodriveracom/zeocouncil PRIVATE | Council9b2fb896, short head |No workflow/hooks; full156-mutation gate6m25/6m28. Exact head full mutations remain review evidence, not replaced by fast PR checks |
| rodriveracom/zeomessenger PRIVATE | Messengerbc0039f189b0, short head |No workflow; gold23 suites. Reported full15m01/15m26 under load4–8, relay/Mac/live-store dependencies. Hosted portability/complete hermetic coverage unproved; live restart/wake separate |
| rodriveracom/zeonewsroom PRIVATE | Owner0f7361fe8299c1047b3d53abcbb4464347585112 |No workflow.25.6s branch verify had8 PG skips; full verify-ci requires disposable PG and forbids skips, timing/provider execution UNKNOWN |
| rodriveracom/zero-employee PRIVATE | RT8b6ded10913a61ef581df0ea7401c107e9e71ebf |No tracked Actions YAML;2 platform dynamic registrations. Existing Woodpecker/native/Colima provider code and7 own-UID descriptors remain. Full gold/native UI average UNKNOWN; candidate512's23min is not gold average |
| zeroemployeeorg/pomar PUBLIC | Owner865cb14977ba9cd0c14c53c629d80c4d96952e02 |No workflow; Go/race/Linux shim/Swift/signing full gate and no-host-Docker rule. Gold passing average UNKNOWN; ef5a4ee cold382.41s is one different candidate, not average |
| zeroemployeeorg/zeocore PUBLIC | Core3e9bf6ec, short head |Ubuntu full CI; verify-all and zeo required. Reported CI3.7min, docs.4,zeo.6,postmerge release7.5; per-job billing input still needed. Gold no tracked hooks; proposed#131 not gold |
| zeroemployeeorg/zeocreator PUBLIC | Creatorb51cddf, short head |Ubuntu CI/docs/tag publishing; main ruleset disabled. Local full4min vs workflow6–14min including queue/setup. Enabling required verify needs reviewed policy, not an inferred current check |

Extra/private Merger has no Actions/hooks and no required CI; owner local14s and RT exactff3878fb receiving9s differ in source/run context. Rasa-community is PRIVATE per non-owner Rasa-ops courtesy report: compatibility matrix workflow wall18.5min over8 completed runs, four daily release-maintenance1.1min and daily health.7; owner/head/per-job active durations and billed API0 interpretation unresolved. Netlify repeating make verify is separate provider cost. DuckTyper gold owner report and org scope still missing. No eligibility/cost total is inferred for these gaps.

## Proposed common gate contract

Require clean pushed source and exact repository/ref/head/base/tree, recipe/toolchain/dependency closure, declared full stages, runner image/OS/arch, sandbox/custody/admission and original occurrence id before execution. The source candidate gets only reviewed read-only checkout/dependency permissions; it gets no App signing/publisher/release key, private service/admin credential, tailnet SSH agent or host control socket. Fork/source workflow changes cannot silently change the trusted gate definition. Pin reused actions/containers/tools and trusted workflow provenance; identify a PR head vs generated merge ref explicitly.

Retain project complete make verify semantics, plus mandatory native/DB/full mutation stages as distinct required classes. A fast format/vet/unit feedback job may be optional; it cannot replace the exact-head complete gate used by Council. No skip/truncation, shell zero, supplied digest or version string upgrades a partial run into success. Every job result includes actual terminal outcomes, cleanup/release/admission receipts and full bounded logs. Independent trusted publisher verifies custody/head/base/recipe/stage outcomes and posts the enrolled CI context; candidate code cannot issue its own authoritative check. Unknown/timeout/lost acknowledgment parks the original occurrence, never spawns a fresh successful-looking run.

Merger follow-up must enumerate all effective required contexts/issuers and resolve both status contexts and check-runs for the exact candidate source, with stale/missing/wrong issuer/pending/error/ambiguous results holding. Installed Merger b7b50d58 checks Council only; it does not provide that CI guard. Current approved CI layering option(b) keeps each original CI rule while adding review bypass and installs an independent CI-only clone without Merger first. This preserves GitHub enforcement, not a claim that installed Merger checks every CI. Source guard, actual CI issuer check and policy migration are separate reviewed work.

## Execution classes and schedules

Prefer existing eligible standard-hosted Linux for public stateless complete gates. Private stateless Linux can be proposed only with reviewed organization fork policy, billing plan/budget and actual receipt qualification; do not enable write tokens/secrets for fork builds. Private forks can be allowed with read-only tokens/no secrets under configured policy, so private visibility alone is not a categorical technical prohibition. Current Architect repo's disabled behavior remains its observed local setting. [GitHub fork policy](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/enabling-features-for-your-repository/managing-github-actions-settings-for-a-repository#enabling-workflows-for-forks-of-private-repositories).

Use admitted isolated native Mac for gates that require App UI/codesign/current native runtime/VM evidence, and admitted provider fixtures for real PG/guest/OCI behavior. Do not claim hosted eligibility merely from a compile; GitHub documents nested-virtualization limitations for Mac larger runners. OS/arch/toolchain entitlement and image needs must be tested with the exact full gate, not assumed from macos-latest or a price. [GitHub runner limitations](https://docs.github.com/en/actions/reference/runners/larger-runners).

Separate PR validation, main verification, release-on-merge, publication, and runtime health/backup/consumer/certificate timers. Every golden merge still cuts its admitted release; this strategy does not grant a seat discretion to suppress it. Deduplicate CI feedback by exact source/recipe/stage; cancel superseded queued unstarted jobs. Do not kill an active mutation/native job to make room or discard an uncertain side effect. Keep release/publisher jobs and production credentials outside candidate validation.

Core daily03:17 certification, Sovereign zeo certification, Rasa release4/day/health1/day, Messenger nightly backup03:17local, Connect build/consumer5m/certificate2/day and Hetzner timers, Profrod business timers, and continuous Merger/Council/Pomar services have different owners/purposes. A KeepAlive service is not a cron CI run. Change schedule only through its owner's reviewed purpose/budget/duration evidence; never delete service plists as a pipeline cleanup shortcut.

## Cost model with current primary rates

Standard hosted public repository execution and GitHub self-hosted usage are currently free of GitHub Actions execution charges; local hardware/operations and other providers still cost resources. Private hosted usage consumes the owner's plan allowance and overage/storage. Visibility, allowance and actual spending plan must be observed, not inferred from a public website or an owner's informal 'private means paid' wording. [GitHub billing](https://docs.github.com/en/billing/concepts/product-billing/github-actions).

Each job rounds active minutes up. Current standard list rates are Linux2-core x64$0.006/min,arm64$0.005,Windows2-core$0.010,Mac3/4-core$0.062; larger/custom image/storage costs differ. A hypothetical10-minute single job lists$0.06 Linux or$0.62 Mac before allowances; these are unit examples, not any repository invoice. Old blanket10x Mac multipliers in owner reports are not the current dollar formula. [GitHub runner pricing](https://docs.github.com/en/billing/reference/actions-runner-pricing).

Provisional raw eligible execution list cost is sum over actual jobs of ceil(active_seconds/60)*SKUrate. Measure each matrix job separately; workflow elapsed/queue/max timeout is not billed active duration. Include repeated attempts/failures and independently reported storage/provider usage. Account plan, remaining allowance, job frequency/retries, per-job durations and retention/budget are UNKNOWN here; do not publish a fleet monthly total or assign allowances across concurrent owners by guess. Before private enrollment, request those nonsecret billing inputs and a reviewed cap/overrun policy. 'API billed0' cannot prove zero cost. Price forecasts remain labelled assumptions if observation changes.

## Legacy and hooks migration

Retire only confirmed obsolete executable wiring after a proven replacement posts the same required context under its independently enrolled issuer. Runtime/org records have actual historical/current provider configuration to reconcile; a text hit, retained proof log, Docker media-format/product stack, OCI no-Docker invariant or syntax-highlighter fixture is not removable CI. Sovereign's retired Python zeo installer is an executable workflow dependency and needs a reviewed current replacement, not deletion of its truthful-outcome/product gates. Preserve evidence/history and tag/publish authority.

Local hooks are feedback and custody guards, not the sole merge authority. Inventory distinguishes tracked hook bytes from checkout config and proposed/uninstalled hooks. Formatting/asset-transforming precommit (Profrod/Rasa) must expose exactly what changes; it cannot silently mutate source during an independent qualification. Existing required prepush full gates remain until each owner approves any fast-hook change and independent full gate coverage proves. Mat has credentialed/static records checks; candidate source builds belong only to the admitted isolated execution route. Direct publication/credential separation hooks and exact Go governance are not bypassed for a CI migration.

Migration per repository: owner supplies complete gold inventory+definition; Council reviews one gate/receipt/issuer/class plan; Architect sequences one normal fork-to-gold PR; run one original qualified full occurrence plus required negatives; establish authoritative required checks and observe the exact readback; only then remove obsolete executable wiring in that same scoped reviewed migration or its next owner PR. Rollback restores the prior enforcement/provider before retiring the new one. Any missing admission, issuer, source, database, isolation or cost cap yields named UNSUPPORTED, not best-effort substitution. Never start all fleet providers at once or grant a candidate access to an installed CI secret to make the first test pass.

Next: missing three baseline owner rows plus DuckTyper/Rasa ownership completeness; collect exact per-job/billing/retention inputs; Council strategy shape first, Architect sequencing second. Runtime's inventory itself is delivered; this provisional strategy is not adoption or an implementation/installation receipt.
