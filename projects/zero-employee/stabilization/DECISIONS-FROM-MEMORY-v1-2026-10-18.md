**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`

# DECISIONS FROM MEMORY: the Architect's memory-only decisions, persisted (v1)

**Why this file exists:** the operator's directive of about 14:20 UTC (stabilization/DECISION-stabilization-directives-v2-2026-10-18.md, item 4): "Persist the roughly 30 memory-only decisions with their source, separating CONFIRMED operator decisions from interpretations that need confirmation." This file is the persisted copy. It must be filed in rodriveracom/org-zeroemployeeorg by zeo-ledger the same day (records-in-org ruling, DECISION-operator-priorities-and-backup-v1, addendum 14:14Z); until then it is scratch on ZeoWork.

**How it was built (read-only):** every one of the 99 memory files of type `feedback` or `project` in `memory/` was read in full. For each, the threads folder was searched (`grep -rlF` on the memory's distinctive operator quotes, plus the file names it cites) for a decision, ruling, requirement, principle or order record that already carries the decision. A quote that only appears in passing inside a guide or a PR review does not count as backing. Result: 67 entries below (55 CONFIRMED, 12 INTERPRETATION); 32 files are not entered, with reasons, in section C. Five more files of type `user` or `reference` fall outside the filter; section D lists the three that hold org rules.

**Path shorthand:** `threads/` = `/Volumes/ZeoWork/zeo-evidence/architect/threads/`; `memory/` = `/Users/rodbot/.claude/projects/-Users-rodbot-code-zeroemployeeorg-org/memory/`. Conflict ids C1 to C19 are those of stabilization/decision-register-gaps-v1.md; N1 to N4 are new ones, listed in stabilization/CONFLICT-TRIAGE-v1-2026-10-18.md.

**Confidence labels:**
- **CONFIRMED:** the memory holds the operator's verbatim words that state the rule, or clearly says he decided it on a dated occasion. Where a CONFIRMED entry also carries the Architect's own working detail, that detail is listed under "Interpretation parts" and needs his confirmation separately.
- **INTERPRETATION (needs operator confirmation):** the rule is the Architect's own wording or design, a council rule, or a recollection without a quote.

**Limits:** quotes are copied exactly from the memory files; the memory itself is the only source for them, and it is the Architect's private recollection written at the time. Where a memory says a record was "filed by zeo-ledger in the org", that was NOT verified here (the local org clone at /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect has origin/main at 2ac1552f, 2026-10-11, too old to check); those are marked "org filing UNVERIFIED".

---

## A. CONFIRMED operator decisions (55)

### A1. Identity, credentials, custody

#### zeoconnect-multi-org
- **Rule:** ZEOconnect is multi-organisation. The organisation (rasahq, profrodai, zeroemployeeorg) is the tenant boundary for connections, custody, grants and audit; nothing is shared across organisations. ZEOconnect is the single credential home for every provider, and one organisation may hold several connections per provider, each named by its account.
- **Source:** `memory/zeoconnect-multi-org.md`. The operator, 2026-10-12 about 21:40 UTC: "we have to separate organizations, the hubspot connection is for rasa, remember that we have multiple organizations and each of them has their own credentials, profrodai, zeroemployeeorg, rasahq. Our same account should be able to host multiple organizations". About 21:50 UTC: "instead of dealing with .env files, etc, we just connect to zeoconnect and all the credentials are stored there internally, including for example model apis". Subject 2083dee0-ec0e-4434-a413-ddf4804f15c7 confirmed by the operator 2026-10-13 10:22 UTC; several connections per provider, 2026-10-13 18:00 UTC (no verbatim quote).
- **Interpretation parts:** the CSR-certificate ruling for app names (10-13 10:49 UTC) is the Architect's ruling on an operator idea.
- **Affected:** zeoconnect, zeoconnect-ops, zeoconnect-ui, rasa, rasa-ops, profrod, profrod-ops, zeonewsroom, zeofetch; the newsletter programme and the VeyraX-equivalent.
- **Compliance:** every ZEOconnect connection, grant and Broker operation names its organisation and exact connection; HubSpot portal 6711345 sits under rasahq and Kit 2695186 under profrodai; no seat reads a provider secret from a .env file once ZEOconnect holds it.
- **Status:** IN FORCE. Extended by DECISION-zeoconnect-is-the-identity-gateway-v1-2026-10-18 (keys once). The HubSpot and Kit migration out of zeroemployeeorg/operator is UNKNOWN here.

#### org-identity-apps-owned-by-operator
- **Rule:** every GitHub App is owned by rodriveracom (only the owner can mint keys); no agent-held account owns an App or holds another seat's key. Installation decides reach. Role-App keys live in one holder (ZEOconnect's Broker); seats get results, never tokens. matorclawson owns forks only.
- **Source:** `memory/org-identity-apps-owned-by-operator.md`. The operator ruled on 2026-10-11, reversing his same-day "split by what it touches" ruling; the fourth gold App: "ok, let's do A" (2026-10-12); role-App keys: "Results, not tokens" (2026-10-11).
- **Interpretation parts:** "Mail identity must come from the macOS uid" is a requirement the Architect sent to zeomessenger.
- **Affected:** every seat, zeo-rt, zeoconnect, zeomerger, the council, pomar-cc, the operator (key minting).
- **Compliance:** the App list shows rodriveracom as owner of every App; no seat Mac user holds a role-App key; designs show per-call one-repo tokens inside the holder.
- **Status:** IN FORCE, amended 2026-10-18: for an app or device the identity is its ZEOconnect token and the OS user is defence in depth only (C6, RESOLVED; the memory carries the dated note). The "one Mac user per seat" part stands as isolation, not identity.

#### seat-one-front-door-zeo-rt
- **Rule:** ZEO-RT is the seat's single front door: a seat calls a `zeo` verb and gets a result; it never picks between systems or calls ZEOconnect directly, and no design offers two routes to the same act.
- **Source:** `memory/seat-one-front-door-zeo-rt.md`. The operator, 2026-10-11: "it makes sense that zeort works as the proxy, we need to minimize the number of options and systems for a seat and avoid ambiguity and that it gets confused". Same day, on products' direct Broker route: "Cut it now". 2026-10-12 rulings: the billed class approved; a service user's grant kept in a named 0600 file (no verbatim quote).
- **Affected:** zeo-rt, zeoconnect, every seat; zeofetch and zeonewsroom (app-token callers under the runtime).
- **Compliance:** review refuses seat-facing paths that bypass ZEO-RT for an act it fronts; a new seat capability is proposed as a `zeo` verb first.
- **Status:** IN FORCE for the front door. SUPERSEDED IN PART on 2026-10-18: "a kind:app grant is accepted only from that app's own OS service user" and the zs-<product> identity model give way to the ZEOconnect app token (C6, RESOLVED; DECISION-newsroom-identity-is-zeoconnect-app-v1).

#### zeomerger-keychain-contract
- **Rule:** zeomerger's (and the approver's) App key is a mode 0400 file owned by the role account, in its 0700 home under root-owned `/private/var/db/zeo-service-users`; `zeomerger keycheck` is the secret-free readback; nobody hand-crafts key handling around it.
- **Source:** `memory/zeomerger-keychain-contract.md`. The operator's choice, about 09:12 UTC on 2026-10-12: "Locked-down file". Recorded in RULING-467 amendment 3 r17 and design v1 (dafd526f), org filing UNVERIFIED.
- **Affected:** zeomerger, zeocouncil, zeo-rt, the operator (installs keys).
- **Compliance:** `zeomerger keycheck` prints only App id, slug and fingerprint; the file mode is 0400 or 0600; no seat touches the key.
- **Status:** IN FORCE. A System-keychain item is a possible later hardening, by amendment.

#### ruling-471-in-force
- **Rule:** tags on gold are the operator's alone; releases promote only under his standing rule through a protected executor, never by a seat; matorclawson administers nothing on gold; mator-pr is the one PR-only gold-reaching role App.
- **Source:** `memory/ruling-471-in-force.md`. Signed by the operator 2026-10-12 about 01:09 UTC (sha256 b62e614a6e7070537892aa825086c5979babaa94fc03629916f8ece237bd42da); filed as ruling/RULING-471-one-actor-permissions-policy.md at ef8e1aa1 (org filing UNVERIFIED here). No thread copy exists.
- **Affected:** every producer seat, zeocore (ZEOCORE-SOW-30 executor), the release path, zeo-rt.
- **Compliance:** no gold tag created by a seat (tag author is the operator or the protected executor); no agent account holds Admin.
- **Status:** IN FORCE. The org ruling is the record; this entry is a pointer.

#### sovereign-agent-actor-rules
- **Rule:** the sovereign-agent actor reads API keys only from the file or Keychain entry the operator names; nothing private goes in the public repo; heavy runs use its ZeoWork TMPDIR; pushes only through the committed pre-push hook, never `--no-verify`; it does not touch Woodpecker/zeoci, the DuckTyper repo or zero-employee.
- **Source:** `memory/sovereign-agent-actor-rules.md`. The operator corrected the actor on 2026-09-22 for an inline key, a `--no-verify` push (#101/#102) and a launch from the wrong directory (no verbatim quote).
- **Affected:** the sovereign-agent actor.
- **Compliance:** the pre-push hook log shows `make verify` on every push; no key literal in shell history or repo; the public repo holds no evidence files.
- **Status:** IN FORCE (dated 09-22; the actor's current activity is UNKNOWN).

### A2. PR review, approval and merging

#### council-approves-prs
- **Rule:** the council reviews PRs, gives feedback and gives the approval; the Architect runs the org (delivery, unblocking, sequencing, improvement). Until the council lane is live for a repo, the Architect reviews as the council's delegate and says it is interim.
- **Source:** `memory/council-approves-prs.md`. The operator, 2026-10-12 about 04:15 UTC: "i want that the council reviews the prs, give their feedback and ultimately approve them, they should be the ones giving the greenlight, not you, you should focus on running the org and making sure everyone delivers and looking at how we improve. Alone the PRs is a full time occupation once the org has a certain size". Restated 2026-10-18 in DECISION-stabilization-mandate-v1 point 4 ("The council keeps PR approval").
- **Interpretation parts:** the delegate verdict key route (v1 at /Users/rodbot/.config/zeo-architect/verdict-delegate-v1.key) is superseded by v2 (see council-register-cutover).
- **Affected:** zeocouncil, zeoreviewer, the Architect, every authoring seat, zeomerger.
- **Compliance:** each merged PR carries a council approval (`council/approve`) at its exact head, or, on RasaHQ, a council comment; the Architect's delegate signatures are labelled interim.
- **Status:** IN FORCE. Extended 2026-10-18 by directives v2 item 3 (zeoreviewer for tier 0, tier 1 and the workflow-cut class; "No Architect bottleneck"). See N1.

#### council-own-repo-second-voice
- **Rule:** for rodriveracom/zeocouncil PRs the council never approves its own config; the second voice is another advanced-model session (for example the Architect), whose AGREE the council transcribes into a verdict naming that reviewer, who signs it. Nobody writes and signs their own verdict.
- **Source:** `memory/council-own-repo-second-voice.md`. The operator, 2026-10-18 about 00:30 BST: "for the council's own repo, the second approval must be another session who has an advanced model, for example you".
- **Affected:** zeocouncil, the Architect.
- **Compliance:** every zeocouncil merge has a verdict whose reviewer is not the council and whose signer is that reviewer; no verdict is both written and signed by the Architect.
- **Status:** IN FORCE.

#### architect-reviews-every-pr
- **Rule:** every PR opened by any actor gets a review of its exact head and feedback to its author; review is not withheld because "only Rod can review".
- **Source:** `memory/architect-reviews-every-pr.md`. The operator, 2026-10-10: "any PR that is issued by any actor is something that you must review and provide feedback", and earlier the same day: "you can of course review it ... what you can't currently do is merge it. But you must review it". The quotes also appear in threads/2026-10-10-pr264-review.md, a review, not a decision record.
- **Affected:** the Architect, the council, every authoring seat.
- **Compliance:** the review queue (stabilization/review-queue-v1) shows a reviewer and a disposition for every open PR.
- **Status:** IN FORCE AS NARROWED: since 2026-10-12 the approval belongs to the council (council-approves-prs), and since 2026-10-18 routine signing moves to its owners. Whether "every PR gets a review" still means "the Architect reviews every PR" needs a ruling (N1).

#### never-give-operator-merge-lists
- **Rule:** never list PRs for the operator to merge, not even as "ready"; approved PRs wait for zeomerger.
- **Source:** `memory/never-give-operator-merge-lists.md`. The operator, 2026-10-12 about 21:15 UTC: "before i left, we were supposed to enable the automated merger, what happened there? i don't do pr merges anymore".
- **Interpretation parts:** "The only merge he does is zeomerger PR 1" is spent (the merger went live 2026-10-15).
- **Affected:** the Architect, every seat, his OPERATOR-TODO page.
- **Compliance:** grep his page and the Architect's reports for merge lists (none, except the permitted classes of C9).
- **Status:** IN FORCE, with exceptions: RasaHQ (rasahq-manual-merge-council-comment), the workflow-file batch (DECISION-full-gate-before-pr v1), and one-offs he picks himself. The exceptions list is C9.

#### operator-no-more-prs
- **Rule:** the operator does not merge or open PRs; seats push to matorclawson forks under `<seat>/...` and open fork-to-gold PRs; approved work waits for the merger; his remaining acts are signatures, Mac-user and key steps and rulesets, each as one reviewed act in the org; no merge tables in reports to him.
- **Source:** `memory/operator-no-more-prs.md`. The operator, 2026-10-12 about 03:20 UTC: "we should migrate all to the forks, this way all the actors can keep committing and pushing and i am not required to do PRs ... if we need to create users in mator mini then provide all the necessary heredoc, etc and handle the relocation of any services and so on. I won't do prs anymore". About 04:09 UTC: "as said, i am not merging". He chose "Wait on the forks".
- **Affected:** every seat, zeo-ledger, zeo-rt, zeomerger, the Architect.
- **Compliance:** gold branches receive commits only through merged fork PRs; no merge table appears in his reports.
- **Status:** IN FORCE. Note the deadline it carries: the shared rodbot credential used by seats on forks is "a transition that expires 2026-10-26"; its replacement (seat App identity through `zeo pr open`, lint-everything-prs-too) has no recorded finish date.

#### route-pr-questions-to-architect
- **Rule:** no seat asks the operator about PRs, reviews, merges, releases or deploys, not even in its own session; those go to the Architect, who decides what reaches him and batches it.
- **Source:** `memory/route-pr-questions-to-architect.md`. The operator, 2026-10-12 about 03:42 UTC, relayed by the Architect (msg-architect-20261012T033930Z-ae1a21): "And remember, I am not doing PRs anymore, I am out. You must handle that".
- **Affected:** every seat.
- **Compliance:** zmsg log shows no PR, merge or release question to the operator seat from any seat other than the Architect.
- **Status:** IN FORCE.

#### rasahq-manual-merge-council-comment
- **Rule:** every RasaHQ PR needs the council's approval posted as a PR comment at the exact head (plus the Architect's second voice); the operator merges RasaHQ PRs by hand; ready RasaHQ PRs are listed on his page with link and head; authors open a RasaHQ PR only once its base has merged.
- **Source:** `memory/rasahq-manual-merge-council-comment.md`. The operator, 2026-10-13 about 19:30 UTC: "for everything under rasahq, we will need to have the approval of the council as a comment, but the pr merges will need to be manual".
- **Affected:** rasa, rasa-ops, rasa-community, rasa-community-benchmarks, zeocouncil, the Architect; the masterclass of Thu 22 (RasaHQ #110, #111).
- **Compliance:** each merged RasaHQ PR has a council comment at the merged head; his page lists each ready RasaHQ PR.
- **Status:** IN FORCE. It is the main exception to never-give-operator-merge-lists (C9).

#### org-records-super-prs-only
- **Rule:** the operator merges only one PR per repository at a time; when a repo has more than one ready PR, the author builds a super PR. Records repos get ONE super PR built by zeo-ledger from all approved heads, tree-checked by the Architect, never two open on the same records repo; a super PR's branch sits under the author seat's prefix.
- **Source:** `memory/org-records-super-prs-only.md`. The operator, 2026-10-10: "in org-zeroemployee we need super prs, i won't merge that manually". 2026-10-11: "i only merge 1 PR per project, if there are more, request that they do a super pr".
- **Interpretation parts:** the never-two-open constraint (paid 2026-10-12, PRs 865/866) and the branch-prefix rule (paid 2026-10-15, org-rasahq #79) are the Architect's lessons.
- **Affected:** zeo-ledger, every records repo, authoring seats, the Architect.
- **Compliance:** at most one open super PR per records repo; `git merge-tree` check before claiming independence; every changed file equals its approved-head content except STATE.md and ruling-index.md.
- **Status:** IN FORCE. Now that zeomerger merges, the "he merges" premise is mostly historic; the one-super-PR shape still binds records repos. See C18.

#### lint-everything-prs-too
- **Rule:** a rule that depends on authors remembering it becomes a lint at the source, with one rule set in one home; PRs get `zeo pr lint` and `zeo pr open`, built on the council's checkPR rules. The `sow:` line is written by zeo-rt from the seat's one ACTIVE SOW, whose work_repo must equal the PR's repo.
- **Source:** `memory/lint-everything-prs-too.md`. The operator, 2026-10-16 about 12:30 UTC: "this again should be linted, PRs need a linter before they can be pushed, just like everything else, and the linter checks for a PR". The same evening (sow-identity amendment): "seats just choosing a random combination". The sow-identity part is backed by threads/sow-identity-v1/SOW-IDENTITY-v1-2026-10-16.md; the lint-at-source rule itself has no thread file.
- **Affected:** zeoarchitect (zeo pr lint/open, pre-push hook), zeocouncil (precheck --draft), zeo-rt (SOW ledger, `zeo sow resolve`), every seat.
- **Compliance:** `zeo pr open` refuses a PR without a resolvable `sow:`; the council's intake rejects prose `sow:` lines; no new "all seats were told" broadcast for a recurring error.
- **Status:** IN FORCE; the tools are not all shipped (state UNKNOWN here).

#### actors-push-own-prs
- **Rule:** every actor pushes its own branches and opens its own PRs; the operator is never handed a push or a PR-creation step.
- **Source:** `memory/actors-push-own-prs.md`. The operator, 2026-10-11: "why is it me doing the pushing and opening the PRs? each actor must do its own pushing and open its own prs, i am not doing any of that".
- **Interpretation parts:** gh-architect-v5 approval for rodriveracom/zeoarchitect only (operator, 2026-10-11, no quote).
- **Affected:** every seat, the Architect.
- **Compliance:** his page holds no push or PR-open step.
- **Status:** IN FORCE, amended by lint-everything-prs-too: the push and PR open go through `zeo pr open`, and the end state is that a seat holds no GitHub credential.

#### notify-seats-on-merge
- **Rule:** as soon as a merge appears, notify the seats it unblocks (the author once, plus cross-repo dependants), not only an FYI to the author.
- **Source:** `memory/notify-seats-on-merge.md`. The operator, 2026-10-11: "you should have in your routine that as soon as there is an update in the board regarding a merge, you notify the respective seats about it".
- **Interpretation parts:** the check-merges-v6/v7 scripts are the Architect's mechanism; its permanent home is the zeoarchitect monitor or the PR lifecycle observer.
- **Affected:** the Architect, zeoarchitect, the PR lifecycle observer builders (zeo-rt), every seat.
- **Compliance:** each merge event has one notice to its author and one to each blocked dependant.
- **Status:** IN FORCE; the mechanism should move to the observer (observer-pattern-not-requests).

### A3. CI, release and runtime

#### ci-parallel-no-single-queue
- **Rule:** CI is admitted by capacity across as many pomar hosts as needed; no host-wide queue or exclusive lock; per-seat fair share; every waiting job shows why. zeo-rt owns the job scheduler and load balancer; seats ask zeo where to run; matormini is the operations host and a fallback only, never during a protected window such as a live class.
- **Source:** `memory/ci-parallel-no-single-queue.md`. The operator, 2026-10-11: "that does not make any sense that there is a queue, that will make things incredibly slow, we must parallelize and run as many instances of pomar as required". Scheduler owner: the operator, 2026-10-13 about 11:15 UTC (no quote).
- **Affected:** zeo-rt, zeo-rt-sched, pomar, every seat with CI; the ITAM classes (protected window).
- **Compliance:** zeo-rt SOW-654 V11 admission by declared CPU, RAM and scratch (council-approved dbe1ef99); concurrent jobs observed (three at 2026-10-16 04:08Z); no job lands on matormini during a class.
- **Status:** IN FORCE. Venue later fixed by DECISION-local-ci-on-pomar-actions-minimal-v1 (ENG-UK).

#### zeoruntime-go-only-release
- **Rule:** rodriveracom/zero-employee is zeoruntime and releases Go only through the shared signed release component, with no PyPI; three PyPI targets remain (zeocore, zeocreator, sovereign-agent); PyPI admit uses option C (visible checks, no bypass-list check); never propose Admin for an agent account to pass a check.
- **Source:** `memory/zeoruntime-go-only-release.md`. The operator, 2026-10-12: "zero-employee has evolved significantly, it is now zeoruntime and it should only have golang for the release, rodriveracom is a paid account".
- **Affected:** zeo-rt, zeocore (release component, ZEOCORE-SOW-29), the release path.
- **Compliance:** no publish.yml or PyPI step in zeoruntime; releases are signed Go artifacts.
- **Status:** IN FORCE. The repo was renamed under DECISION-repo-renames-go-v2-2026-10-17.

#### operator-no-manual-deploys
- **Rule:** every service deploys itself when a change lands on main (narrow deploy key, per-service deploy user, signed sha-pinned release, health readback, rollback); the operator only does one-time setup; a design that needs him per release is wrong; verify that a precedent really deploys on merge before citing it.
- **Source:** `memory/operator-no-manual-deploys.md`. The operator, 2026-10-17: "that is actually dumb, what i want is that the deployments can be done automatically, i don't want to be manually deploying myself, we want a CI where every time something lands on main, it is deployed".
- **Interpretation parts:** the correction of 2026-10-17 17:41Z (zeoconnect has NO CD; profrod-site CD unverified) is a fact found by zeoconnect-ops, not a decision.
- **Affected:** every service owner seat; zeoconnect-ops (zeoconnect CD, council R1-R8), zeomessenger, profrod-site, zbs.
- **Compliance:** each service's repo shows the deploy-on-merge workflow and a readback receipt per release; his page holds no per-release deploy step.
- **Status:** IN FORCE. Open conflict with per-release DB migrations: C17.

#### upgrades-baked-into-products
- **Rule:** no improvised scripts for upgrades, installs or config; every operator act is a product verb (`zeo <verb>`, `dt <verb>`, one zeocore vocabulary: help, version, doctor, status, update, rollback, plan/apply, with the same flags, `--json` and exits); account connections are UI buttons in ZEOconnect. A packet goes out only when that app's update SOW is already active and names it as its last packet; the only exception is his explicit "give me a script now".
- **Source:** `memory/upgrades-baked-into-products.md`. The operator, 2026-10-10: "i don't like that we are running those bash improvised scripts, when we should have a clear upgrade procedure in place that is baked in into our own products". 2026-10-15 about 19:15Z: "these adhoc scripts to update things are totally inappropiate ... this should be as simple as zeo update ..." (backed by threads/REQUIREMENT-cli-vocabulary-v1.md). 2026-10-16 about 15:30 UTC: "why are we doing all this with very scrappy and basic adhoc scripts? shouldn't this be baked in zeoconnect? ... i want that future account connections work over the UI by clicking a button and not by doing this very convoluted operation that has taken days." About 19:20 UTC: "all the part of section 1 in the todo is so confusing and i refuse to waste my time on this, this must be a UI experience within zeoconnect … zeoconnect must implement all this now". 2026-10-18 about 02:50 BST: "why do we keep running adhoc weird scripts like this".
- **Interpretation parts:** the "packet only with the update SOW active" rule is the Architect's fix after the 10-18 recurrence. REQUIREMENT connect-by-button v1 was sent by mail (msg-architect-20261016T153127Z-c76d23); no thread file found.
- **Affected:** every product seat, zeocore (kit), zeoconnect (connect-by-button), zeocouncil, zeomerger, the Architect.
- **Compliance:** each operator act on his page names a product verb or button; any packet names the app's active update SOW; count of ad-hoc packets per week (from his page's Done section).
- **Status:** IN FORCE. Precedence against one-paste-acts and the 3-step rule: C13.

#### aipemedia1-repos-only-runs-on-zeowork
- **Rule:** /Volumes/AIPEMedia1 holds repository checkouts, branches and worktrees only; CI-type output (integrate, D2, candidate, gate runs, builds, review clones, caches, logs, local deployments) goes on /Volumes/ZeoWork, passed as a run path, never as a symlink; ZeoWork stays transitory.
- **Source:** `memory/aipemedia1-repos-only-runs-on-zeowork.md` and `memory/zeowork-is-transitory.md` (volume split). The operator, 2026-10-12 about 16:30 UTC: "aipemedia1 is really only for repos and branches", and "we should make sure we are using zeowork correctly, where we have ci/local deployments there and aipemedia1 is really only for repos and branches".
- **Interpretation parts:** reviewer scratch under zeo-evidence/architect/review-scratch (2026-10-13) is the Architect's rule.
- **Affected:** every seat on matormini, zeo-ledger, the Architect's helper agents.
- **Compliance:** `du` of CI-type folders on AIPEMedia1 is zero; the disk watch flags CI-type data there.
- **Status:** IN FORCE on matormini. New seats and heavy jobs default to ENG-UK (RULING-three-new-codex-seats-v2, RULING-seats-in-pomar-environments-v1).

#### aipemedia1-full-disk-watch
- **Rule:** disk hygiene is enforced by the runtime, not by broadcasts: a `zeo disk watch` (p1 at 85%, p0 at 95%, builds paused under 2 GiB) that attributes folders to owners and never deletes; leases with expiry on every run, clone and worktree; an hourly committed-and-pushed check; builds refused for seats over quota. Until it ships, check `df` on AIPEMedia1, ZeoWork and /System/Volumes/Data each tick and ask the largest owners by name. The Oct-3 "recovery" folders are live seat homes, never old copies.
- **Source:** `memory/aipemedia1-full-disk-watch.md`. The operator, 2026-10-12: "this is urgent, everyone in the org must do it. We also need similar to the heartbeat a way in the runtime to actively monitor disk consumption and then request the respective seats to release space". About 16:50 UTC: "it is not enough to "tell the seats", this must be baked in our runtime, to have the checks and to force the seats to clean their work regularly and always make sure taht everything is committed and safe".
- **Interpretation parts:** the thresholds and the lease design are the Architect's ask to zeo-rt.
- **Affected:** zeo-rt (disk watch, leases), every seat, the Architect.
- **Compliance:** `zeo disk watch` exists and alarms; until then, the Architect's tick log shows df for the three volumes.
- **Status:** IN FORCE; the disk watch's build state is UNKNOWN here (no thread file).

#### zeo-session-registry
- **Rule:** one runtime registry of every seat session on every host; `zeo session list/attach/start/stop`; seats are created only through the runtime, never by hand; the registry refuses a resume whose conversation is already live. Until `zeo session start` exists, start seats on tmux zeo2 only and register them with zeomessenger.
- **Source:** `memory/zeo-session-registry.md`. The operator, 2026-10-16 about 23:00 UTC: "i want to be able to switch between sessions regardless of where they are hosted ... zeo sessions list ... it shows all the tmux sessions ... it does not matter if they are running here in mator-mini or in eng-uk ... it attaches that tmux ... we keep a single registry for that ... it should not be me starting a new tmux with a codex or a claude code manually, but it should be through the runtime, like zeo session start ... and doing this adds it to the registry".
- **Affected:** zeo-rt-seats (builder, ZEO-RT-SEATS-SOW-1), zeo-rt, pomar, zeomessenger, the Architect.
- **Compliance:** every live seat appears in `zeo session list`; no two processes on one conversation.
- **Status:** IN FORCE. Related: register-first-then-run (DECISION-repo-registry-in-runtime-v2).

#### scheduled-summons-ephemeral-seats
- **Rule:** recurring work never depends on a seat remembering it. zeo-rt's scheduler holds entries {SOW, role, frequency, brief, budget, success check} and summons an ephemeral pomar seat that does the work, writes a result and handover, and exits. Deterministic recurring sends need no seat: they are ZEOconnect scheduled operations (approved payload sha, run_at, idempotency key) through the same handler, approved only by the owner's web session. Seats produce and approve; machines send. profrod.ai keeps a buffer of about 30 future-dated notes, topped up in batches.
- **Source:** `memory/scheduled-summons-ephemeral-seats.md`. The operator, 2026-10-16 about 17:30 UTC (no verbatim quote; the memory says he accepts the cold-start cost); about 17:45 UTC (the 7-comic-slides example); correction about 17:50 UTC: Postiz and Buffer are UX references only. The requirements were sent by mail (msg-architect-20261016T172740Z-1bcf12, msg-architect-20261016T174128Z-f58d06, msg-architect-20261016T174603Z-7667ce); no thread file found.
- **Interpretation parts:** the recommendation against running Postiz or Buffer is the Architect's.
- **Affected:** zeo-rt, pomar, zeoconnect (scheduled operations, `zeo connect schedule`), profrod-ops, profrod, zeonewsroom (dt-newsroom content queue, ZEONEWSROOM-SOW-52).
- **Compliance:** a `zeo schedule` entry exists for each recurring act (first: the weekly profrod top-up and the weekly Rasa newsletter); each run leaves a receipt (tokens, duration, outputs); no send happens without an approved payload sha.
- **Status:** IN FORCE. It supersedes the Architect's same-day 06:00 daily-release ruling. It bears on C10.

#### seat-work-ledger
- **Rule:** each seat works one ACTIVE SOW; every task switch is recorded with what is left; worktrees bind to SOWs; only p0 interrupts; the Architect checks the active SOW before sending new work and chases stale paused SOWs.
- **Source:** `memory/seat-work-ledger.md`. The operator, 2026-10-13 about 02:50 UTC (no verbatim quote). REQUIREMENT-seat-work-ledger-v1-2026-10-13 filed through zeo-ledger; design v7 approved at rodriveracom/org-zeroemployeeorg@9a0f0a47, sha256 5437b599 (org filing UNVERIFIED here). No thread copy exists.
- **Affected:** zeo-rt (ledger, `zeo sow`), zeomessenger (breakpoint delivery), zeoarchitect (board, chase list), zeoapp (view), every seat.
- **Compliance:** `zeo sow show <seat>` names one ACTIVE SOW; the stale-paused list is read each tick.
- **Status:** IN FORCE; build follows the design's 7-step train (state UNKNOWN here).

#### seats-resume-after-mail
- **Rule (residual, not in the v1 to v3 requirements):** every seat has a standing BACKLOG SOW that never runs out (ducktyper = rigging); a dispatcher assigns ACTIVE, then QUEUED, then BACKLOG when a seat is idle (10 minutes without content-free activity and without unread p0 or p1), never twice in 30 minutes, and records each dispatch. No ack-only replies. The runtime assigns the active SOW; a seat never chooses its own.
- **Source:** `memory/seats-resume-after-mail.md`. The operator, 2026-10-16 about 12:06 UTC: "this is unacceptable, we said all is attached to a SOW and the runtime should check procedurally through a scheduler what the seat is doing and if the seat is idle or without tasks, it assigns it one from the sows, in the case of this seat, if it has nothing to do, it must continue working on rigging". About 21:50 UTC: "a seat never gets to choose its tasks nor decides what is its sow, or sow id" (also in sow-identity-v1). The v1 to v3 rules are in threads/REQUIREMENT-resume-after-mail-v1/v2/v3-2026-10-13.md. The dispatcher spec was sent by mail (msg-architect-20261016T120726Z-27dc26).
- **Affected:** zeo-rt (dispatcher on #656, SOW-658), zeomessenger, pomar, every seat; ducktyper (dt-animationstudio) as the named case.
- **Compliance:** each seat's ledger lists a BACKLOG SOW; the dispatcher's log shows dispatches; no "received" replies in the Architect's mail.
- **Status:** IN FORCE. Conflicts with REQUIREMENT-resume-after-mail-v3 rule 3 (empty queue means offline): C10.

#### architect-two-instances
- **Rule:** the Architect runs as two instances: the runtime seat `architect` coordinates from the installed, signed zeoarchitect release and never edits its source; the dev seat `zeoarchitect` builds the tool; they talk by zmsg; never both in one session.
- **Source:** `memory/architect-two-instances.md`. The operator, 2026-10-11: "you can't do both at the same time, as it distract you and then you ignore all your peers, or you forget that you had a repo and don't push there". Design: rodriveracom/zeoarchitect docs/runtime-and-development-v1.md (PR 5), charter docs/seat-charters/zeoarchitect-dev-v1.md (not verified here).
- **Affected:** the Architect, zeoarchitect, zeo-rt (reviews zeoarchitect PRs).
- **Compliance:** the runtime Architect's sessions contain no commits to rodriveracom/zeoarchitect source; tool bugs go to zeoarchitect by zmsg.
- **Status:** IN FORCE. "The operator merges" zeoarchitect PRs is superseded by the council plus zeomerger.

#### controlling-instruments
- **Rule:** German controlling holds seats accountable: Kostenstelle = seat, Kostentraeger = mandate, SOW or delivery, Soll-Ist, Restaufwand, variance codes; everything is attributable to a Kostentraeger, so every message names its `sow:`; an interruption's cost is charged to the sender's SOW. Guardrails: no token targets on a seat; a self-correction is never waste.
- **Source:** `memory/controlling-instruments.md`. The operator, 2026-10-13 about 03:00 UTC (asked to bring the ideas back; no quote); addendum about 03:05 UTC: "everything must be attributable to a kostentraeger ... without a SOW reference attached, a seat never does work". DESIGN-controlling-for-seats-v1-2026-10-13.md filed through zeo-ledger (org filing UNVERIFIED; not in threads).
- **Interpretation parts:** the mapping table and guardrails are the Architect's design.
- **Affected:** zeo-rt, zeoarchitect (board), zeomessenger (`sow:` refusal), every seat.
- **Compliance:** `zeo --soll-ist --restaufwand` runs show reasons for variances; zmsg refuses a message without `sow:`.
- **Status:** IN FORCE; folded into the seat work ledger design.

### A4. How the operator is involved

#### operator-time-most-precious
- **Rule:** the operator's time is the scarcest resource: no per-PR or per-release act goes to him; unavoidable one-time admin acts are batched into one setup guide in the org; gold main is always releasable; before asking him anything, check whether a seat, the merger or a workflow can do it. Producers end at a signed release cut on merge; consumers deploy each release (verify, read back, roll back) and run daily operations; release cadence is fully programmatic.
- **Source:** `memory/operator-time-most-precious.md`. The operator, 2026-10-12 about 03:35 UTC: "the golden repos are not touched by the seats, but once something is merged there, it must be clean and ready, i don't want to be handling releases myself, it is a waste of time, just like i don't want to handle merging prs, it is also another waste of time. My time is the most precious thing in this organization." About 03:46 UTC: "the producer seats don't need to think about this, and the consumer seats can be confident." About 03:50 UTC: "the consumer seats are also responsible for daily operations such as creating new content, like with ducktyper, or uploading content like in zeonewsroom, etc". About 03:58 UTC: "we do a new release after merge in the golden repo, and then the consumer seats can work with it, and for example update pypi, etc, but the release cycle and cadence have to be completely programmatic and not depend on a seat". Broker, about 11:20 UTC: "Yes, HubSpot only". ZEOconnect connections, about 04:03 UTC: "Facebook Pages, we should support anything that is available in zeocore".
- **Affected:** every seat; producers and consumers; zeoconnect; rasa-ops, rasa (rasa.community, 10-12 13:15 UTC: no consumer deploys, Netlify under rodriveracom).
- **Compliance:** count of operator acts per week by class, from his page's Done section; every gold merge produces a release with no seat action.
- **Status:** IN FORCE, with three parts SUPERSEDED: (1) "Google: we have Workspace, so an Internal app" is superseded by DECISION-gmail-connect-is-a-web-button-v1 (C1; the memory line is still unmarked); (2) "GitHub Actions: allowed on RasaHQ's repos, because Rasa pays" is superseded by DECISION-local-ci-on-pomar-actions-minimal-v1 (C7); (3) "the operator still merges approved PRs by hand while the merger isn't live" is spent (merger live 2026-10-15). The Broker's "HubSpot only" limit is overtaken by the 10-18 Gmail read routes.

#### operator-talks-only-to-architect
- **Rule:** the operator speaks only to the Architect; every seat ask that needs him (including safety-check approvals in seat sessions) goes to the Architect with the question, the options and an org URL; the Architect batches them; zeoapp becomes his single window.
- **Source:** `memory/operator-talks-only-to-architect.md`. The operator, 2026-10-12 about 17:05 UTC: "i will stop communicating with all the seats directly, i will only communicate with you, we have 21 sessions plus you, i just can't follow anymore, we urgently need to go live with zeoapp such that you can push there the information that you want from me and i can ask you about the status of each of our projects."
- **Affected:** every seat, the Architect, zeoapp, zeomessenger.
- **Compliance:** zmsg log shows sends to the operator seat only from the Architect; his page carries the batched asks.
- **Status:** IN FORCE. It overtakes the 10-09 "never put a request to the operator" line (N3).

#### operator-speaks-only-to-architect
- **Rule:** the seat-side form of the rule above: a seat never asks the operator anything directly, and a safety check needing his approval goes to the Architect as the exact command and why; if he writes in a seat session, the seat follows it and tells the Architect.
- **Source:** `memory/operator-speaks-only-to-architect.md`. The same quote as above, relayed by the Architect (msg-architect-20261012T165353Z-b0f783): "i will stop communicating with all the seats directly, i will only communicate with you".
- **Affected:** every seat.
- **Compliance:** as above.
- **Status:** IN FORCE. A duplicate of operator-talks-only-to-architect from the seat side; file them as one record.

#### operator-org-url-only
- **Rule:** anything shown to the operator is in the org with a pinned GitHub URL, never a local or tmp path; scripts he runs are referenced by org URL and hash; all his steps live on one page, OPERATOR-TODO.md (top box "nothing to do" or "GO: step N"); pastes go on it only once both voices approve; never a manual fallback that bypasses an integration we built.
- **Source:** `memory/operator-org-url-only.md`. The operator, 2026-10-12 about 11:48 UTC: "this should not be in a tmp, it must be in the org and with a url, if it is not in the org and with a url, it does not exist." 2026-10-13 about 16:55 UTC: "i can't follow your instructions, they get lost ... it must be for dummies". 2026-10-16 about 19:33 UTC: "i don't understand why you are showing me some html to which i don't have access to, if it is not in the org, i can't see it, plus, i won't be copy pasting anything, this must be using the hubspot api where we've spent so much time working on".
- **Interpretation parts:** "Every step is click by click" (10-13) is overtaken by the 3-step rule of 10-14 (C13).
- **Affected:** the Architect, zeo-ledger (files the page), every seat that prepares his steps; the newsletter programme (HubSpot through ZEOconnect create_draft).
- **Compliance:** grep his page and the Architect's reports for `/Volumes/` or `/tmp` paths (none); every link is a github.com URL at a commit.
- **Status:** IN FORCE.

#### document-in-org-never-claude-ai
- **Rule:** every instruction and guide lives in the org repo; no claude.ai Artifacts or pages for org work; the Architect writes threads, zeo-ledger files them, and board acts link org URLs only.
- **Source:** `memory/document-in-org-never-claude-ai.md`. The operator, 2026-10-12: "your instructions must be in the org! all must be documented in the org, never outside, you are not allowed to use claude.ai, you are the architect and you must lead by example".
- **Affected:** the Architect, every seat that writes guides, zeo-ledger.
- **Compliance:** no claude.ai link in the org records or his page.
- **Status:** IN FORCE. Strengthened by the records-in-org ruling of 2026-10-18 14:14Z.

#### operator-steps-simple-one-at-a-time
- **Rule:** at most about 3 short steps on his page, each ending "send me the last line"; the Architect does all branching; links go straight to the exact approved file at its pinned commit; the page keeps four sections (Now, Before the next event, Coming later, Done in the last day), is rewritten whole, and names exact values.
- **Source:** `memory/operator-steps-simple-one-at-a-time.md`. The operator, 2026-10-14: "your guide is super confusing, again, i won't do any of that if it is complicated, just update your todo and make it simple". 2026-10-15: "your markdown file ... is very messy and hard to follow, make sure that you provide explicitly which permissions in hubspot i should request".
- **Affected:** the Architect, every seat preparing his acts.
- **Compliance:** count steps in his page's Now box (at most 3); each ends with "send me the last line".
- **Status:** IN FORCE. Overtakes "click by click" (C13).

#### operator-one-paste-acts
- **Rule:** an unavoidable operator act is ONE paste that fetches a council-reviewed script from the org at a pinned commit, checks its sha256, runs every preflight, the act and the readback, undoes itself on failure, and ends with one result line; every paste gets a council voice before it is posted; pastes touching credentials, root or services are written by the owning seat and reviewed by the Architect; a state-gated paste is released only after the gate's exact input is read.
- **Source:** `memory/operator-one-paste-acts.md`. The operator, 2026-10-13 about 03:35 UTC: "this is asking too much from me, you should provide there a single heredoc that i copy paste and handles verything and has the necessary fallbacks and recovery, I don't spend time copy pasting all that manually".
- **Interpretation parts:** the council voice on pastes (2026-10-14), the owning-seat rule and the gate pre-flight are the Architect's or the council's lessons; "give the heredoc text in chat" for self-permission pastes conflicts with "never give him steps only in chat" (N4).
- **Affected:** the Architect, zeo-rt, zeoconnect-ops, zeocouncil, every seat preparing root acts.
- **Compliance:** each paste on his page cites org URL, commit and sha256 and ends in PROVED or UNDONE.
- **Status:** IN FORCE as the FALLBACK only: since 2026-10-15 a product verb or button comes first (upgrades-baked-into-products). Precedence is C13.

#### operator-end-to-end-now
- **Rule:** never recommend waiting for a later "magical release"; ship the working end-to-end path now, close only the gap that would cause real harm, with the smallest fix, and defer the rest to follow-up PRs. Connection and credential steps go through the web app (a button or a key field), never ad-hoc shell scripts.
- **Source:** `memory/operator-end-to-end-now.md`. The operator, 2026-10-12 about 11:30 UTC: "we need the broker, i don't know when or why we decided to wait for some magical release, we can't afford any of that, we need end to end workflows and pipelines now!" About 13:02 UTC: "we have a dedicated webapp for this, the connection should be through the webapp, instead of using adhoc sh scripts. We should either click a button and trigger the process or type the keys in an input field".
- **Affected:** every seat; zeoconnect.
- **Compliance:** each SOW names its first end-to-end use and what it defers; sparring checks it at the approach checkpoint.
- **Status:** IN FORCE. The "type the keys in an input field" option is narrowed by keys once (2026-10-18): keys he already gave are imported, never re-typed.

#### operator-priorities-no-distraction
- **Rule:** side issues that do not block a stated priority never go to the top of his page; zeo-site's priority is the standard publication platform (shared core plus ProfRod and Rasa adapters), not the zeroemployee.org homepage.
- **Source:** `memory/operator-priorities-no-distraction.md`. The operator, 2026-10-15: "zeroemployee.org is not a priority, the priority is to have a standard platform and that is what zeo-site should be working on. Don't get distracted."
- **Affected:** the Architect, zeo-site (now zeroemployee-site per the 10-17 renames), dt-publication-platform.
- **Compliance:** the top item of his page names the priority it blocks.
- **Status:** IN FORCE. Today's ranking is DECISION-operator-priorities-and-backup-v1 (10-18 13:50 UTC).

#### seat-overview-table
- **Rule:** every regular report shows a table of all active seats: what each is doing, when the Architect last sent it something, when it last replied, and what is next; times come from the script, never from memory; stalls are flagged.
- **Source:** `memory/seat-overview-table.md`. The operator, 2026-10-12 about 04:12 UTC: "what i need is regular updates of all our seats in a table format. I want always an overview of all active seats and what they are up to, when was the last time that you sent them something, when was the last time that they replied to you, and what's next in their respective queues".
- **Affected:** the Architect, zeoapp (projects view).
- **Compliance:** each report contains the table generated by seat-overview-v1.sh (or the observer once it runs).
- **Status:** IN FORCE. The stabilization brief's section 7 (coordination coverage) is a natural home.

#### zeo-ledger-name-repo-and-link
- **Rule:** every mention of a PR or issue names the repository and gives the full GitHub URL, never a bare "#745".
- **Source:** `memory/zeo-ledger-name-repo-and-link.md`. The operator, 2026-09-26: "where is 745, remember that we are managing around 20 github projects, i've no idea which pr you're talking about".
- **Affected:** every seat, the Architect, zeo-ledger.
- **Compliance:** grep reports and his page for `#[0-9]` not preceded by a repo name.
- **Status:** IN FORCE.

#### zeo-ledger-operator-imac-handoff
- **Rule:** a command for the operator's machine says which machine and user it is for, checks host and user first (require `rodimac.local` by name) inside the script and in a `&&`-chained first line, and is tested on matormini before handover.
- **Source:** `memory/zeo-ledger-operator-imac-handoff.md`. The operator, 2026-09-29: "where should i run that? remember to add safeguards to first check that we are in the right host before running anything".
- **Interpretation parts:** staging files in `/Users/Shared/zeo-ledger-handoff-N/` for scp is superseded for scripts by operator-org-url-only (10-12: scripts are fetched from the org by URL and hash).
- **Affected:** every seat writing operator acts, zeo-ledger, the Architect.
- **Compliance:** each operator script's first lines assert host and user.
- **Status:** IN FORCE for the host guard; the staging route is SUPERSEDED.

#### zeo-ledger-council-binding
- **Rule:** the council's suggestions bind the Architect in its own lane (design, method, order of work); decisions reserved to the operator still need his word; never write "the council approved" except for a PR approval by the council's lane; record each council answer acted on.
- **Source:** `memory/zeo-ledger-council-binding.md`. The operator, 2026-10-01: "The suggestions of the elders are binding for you, as long as we don't have all actors seated: sparring, principal and steward, as you are only a master, you must follow what the council says." 2026-10-09: "you do what the council says and if in doubt, ask the council"; "I have no idea what you are talking about"; "i am not doing anything, so don't ask me, this is something that you must handle with your peers and the elders". 2026-10-12 about 04:15 UTC (relayed, msg-architect-20261012T041417Z-e45a8e): "i want that the council reviews the prs, give their feedback and ultimately approve them, they should be the ones giving the greenlight, not you".
- **Affected:** the Architect, zeocouncil, the stream principals and sparrings (seated 2026-10-18).
- **Compliance:** the Architect's SOWs cite council answer ids for each adopted suggestion.
- **Status:** IN FORCE, narrowed: (1) the 10-01 condition "as long as we don't have all actors seated" is partly met since directives v2 item 2 (principals and sparring approved 2026-10-18), so the scope of the binding needs his confirmation; (2) "never put a request or a decision to the operator" (10-09) is overtaken by operator-talks-only-to-architect (10-12) and the mandate's section 8 "operator decisions needed" (N3).

#### zeo-ledger-go-only-no-python
- **Rule:** on matormini ZEO-LEDGER (and the Architect in its own sessions) use Go and shell only, never python3, and no sow-lint; this is NOT an org rule and is never cited to block another seat's build or run.
- **Source:** `memory/zeo-ledger-go-only-no-python.md`. The operator's standing boot rule for ZEO-LEDGER: "Go only. No Python, and no `sow-lint` on this host." (undated in the memory; recorded 2026-10-02; scope line 2026-10-12).
- **Affected:** zeo-ledger, the Architect; every seat that the Architect reviews (as a must-NOT on the Architect).
- **Compliance:** no python3 in zeo-ledger's or the Architect's command logs; no ruling to another seat cites it.
- **Status:** IN FORCE, scoped. Misapplied on 2026-10-12 and 2026-10-15; the scope line matters more than the rule.

#### architect-directs-ducktyper
- **Rule:** the Architect writes DuckTyper's consumer charter and directs the DuckTyper seat like any other seat; DuckTyper's repositories and code stay its own.
- **Source:** `memory/architect-directs-ducktyper.md`. The operator, 2026-10-12 about 13:25 UTC: "i don't understand why is ducktyper's process its own, and why are they writing the seat charter?" He then chose "You write it now".
- **Affected:** ducktyper (dt-animationstudio), ducktyper-ops, the Architect.
- **Compliance:** the ducktyper-ops charter is authored by the Architect (consumer charters v4); DuckTyper PRs go through the council and the merger like any other.
- **Status:** IN FORCE. It supersedes the old "never direct DuckTyper" constraint.

#### zeo-ledger-push-route-rate-limit
- **Rule (the decisions in this tooling memory):** ZEO-LEDGER pushes records through the GitHub git-data API with files inline in tree requests (never one blob call per file), and every GitHub call goes through its allowlist wrapper (elders' review r5, Q-G1 B, 2026-09-25). The wrapper extension of 2026-10-13 is scoped to pushing the integrate branch to the matorclawson fork under `zeo-ledger/` refs, opening the super PR to rodriveracom main, and closing its own stale PRs; merging, approving, other repos and admin are excluded; the council reviews the exact sha and the Architect is the second voice before first use.
- **Source:** `memory/zeo-ledger-push-route-rate-limit.md`. The operator, 2026-10-13 15:50 UTC: "yes, we should extend ze-ledger".
- **Interpretation parts:** the script versions and gotchas are tooling, not decisions.
- **Affected:** zeo-ledger, zeocouncil, the Architect.
- **Compliance:** gh-ledger-calls.tsv shows only allowlisted calls; no merge or approve call by zeo-ledger.
- **Status:** IN FORCE. zeo-ledger is also the Architect's only filing route (records-in-org, 2026-10-18).

### A5. Content, publishing and teaching

#### classes-motivation-first
- **Rule:** every class and every section opens with motivation (a concrete failure and its cost, then "why do we need this?", then the concept); ITAM classes run 90 minutes and always start at 07:00 Mexico City = 13:00 UTC; depth beats coverage; real code and terminal walkthroughs with their actual output, not number slides; every on-screen number states its source, and numbers appear only as consequences; send one section in a new style before rebuilding a class; every class notebook's source is one jupytext py:percent file, with the .ipynb generated through zeocore's integrations.
- **Source:** `memory/classes-motivation-first.md`. The operator, 2026-10-13 about 02:45 UTC: "i won't look it over, you have to handle that, the class lasts 90 minutes, and what zbs had previously prepared around jev was very basic and superficial ... We should start with "why do we need this?" we need to start with a motivation, always". About 11:10 UTC: "the whole class: the cards, the script, etc reads like total aislop, this is not how humans talk, and we had already fixed this for the rasa videos". 2026-10-14, after round 2: "throwing around numbers like 24 vs 6 does not help anyone and is just lame". Start time: the operator, 2026-10-17 (no quote). Notebooks: the operator, 2026-10-15 (no quote). The 10-15 class decisions are backed by threads/DECISIONS-operator-2026-10-14-2120-class-newsletter-health-v1.md.
- **Interpretation parts:** "I review class content as his delegate. Don't send it to him for review" (10-13) is overtaken by the 10-15 contact-sheet look (C12); the 12-words-per-card budget enforced by content:lint is zbs's mechanism (ZBS-SOW-133).
- **Affected:** zbs, profrod-ops (writing gate), dt-proofreader (read-aloud), zeocore (jupytext integration), the Architect; ITAM Mon 19 and Tue 20; by extension the Rasa masterclass Thu 22.
- **Compliance:** each class deck's first card per section states a failure and "why"; each number card names its source; the notebook source is a .py file in the repo with a generated .ipynb; the episode's start time is 13:00 UTC.
- **Status:** IN FORCE.

#### class-quality-gates
- **Rule:** no class, card or notebook freezes without (1) a signed writing-gate record (the avoid-ai-writing pass plus an independent read-aloud, never by the author) and (2) a layout gate that renders every card in headless Chrome and fails on any text overflow; titles fit their box or the build refuses with the card id; the operator gets a contact sheet plus the rendered notebook as a short look, not a review job; the Architect reads the final text itself.
- **Source:** `memory/class-quality-gates.md`. The operator, 2026-10-15 during the live ITAM class: "it reads horribly and so artificially, did we have our skills for sounding human ... this sounds like ai slop, and section cards, for example section 7 continue having the title bleeding over whenever there is too much text, and this should have been fixed long time ago. I feel ashamed of showing any of this, and you have to find a permanent fix". The gates are applied in threads/BRIEF-itam-classes-2026-10-19-20-v2.md (line 52) and threads/stabilization/ARCHITECT-READ-itam-1019-1020-v1-2026-10-18.md, but no thread states the rule itself.
- **Interpretation parts:** the gate mechanics (independent reader, headless Chrome, contact sheet as a short look, the Architect's own read) are the Architect's design for his demanded "permanent fix"; the council reviews the gate design.
- **Affected:** zbs (owner, spec 2026-10-15 13:02Z), profrod-ops (writing gate), dt-proofreader (read-aloud), the council, the Architect; ITAM Mon 19, Tue 20, masterclass Thu 22.
- **Compliance:** before freeze, a signed writing-gate record and a layout-gate log with zero overflow exist for the exact deck; the operator's contact-sheet look is recorded (spar-B acceptance, stabilization/SPARRING-ASSIGNMENTS-v1).
- **Status:** IN FORCE. Tied to C12.

#### human-final-touch
- **Rule (residual, not in REQUIREMENT-human-final-touch-v2):** never put text-only creative work on the operator's page; he gets only the rendered thing (drawn panels, the built page, the deck card); script checks stay with the seats and the council. Until the human gate exists, route the preview link to him before go-live.
- **Source:** `memory/human-final-touch.md`. The operator, 2026-10-13 about 20:50 UTC: "we only see text and no comics or anything, how can i judge them or rate them? it is impossible." The core rule ("the last pass for our content must be made by a human", one editorial CMS in zeoapp) is backed by threads/REQUIREMENT-human-final-touch-v2-editorial-cms-2026-10-13.md.
- **Affected:** zeonewsroom (gate), zeoapp (window), ducktyper, profrod-ops, zbs, rasa-ops, the Architect.
- **Compliance:** every item on his page links a rendered artifact; an interim log of preview link, version digest and his yes per published item.
- **Status:** IN FORCE. Tied to C12.

#### newsletter-pipeline
- **Rule (residual, not in the filed requirement and rulings):** every newsletter issue leads with a longer article on a relevant, current topic, never only links from Rasa itself, sourced from his Gmail label through ZEOconnect (rod@aip.engineer), so the Gmail go-live is on the critical path of every issue, the Friday test included. The Rasa starting list is a clone of the recipients of HubSpot email 155243567722 (portal 6711345), pruned over time into newer lists. zeonewsroom leads the end-to-end checklist.
- **Source:** `memory/newsletter-pipeline.md`. The operator, 2026-10-15 19:40Z: "we need to have a longer article about a relevant topic that is current, it can't only be random links from rasa itself". The Rasa starting list: the operator, 2026-10-18 01:00 BST (no quote). The pipeline itself, the list health, the Friday test and the cadences are backed by threads/REQUIREMENT-newsletter-pipeline-v1-2026-10-13.md, RULING-newsletter-list-health-v1-2026-10-14.md, RULING-rasa-newsletter-preview-cms-design-friday-test-v1-2026-10-14.md and DECISIONS-operator-2026-10-14-2120-class-newsletter-health-v1.md.
- **Affected:** zeonewsroom (principal of stream A), zeoconnect, zeofetch, dt-library, dt-proofreader, rasa-ops; priority 1 of DECISION-operator-priorities-and-backup-v1.
- **Compliance:** each issue draft's first item is a long-read with sources traceable to RAW hashes from the Newsletters label; the HubSpot send list is a descendant of the clone of email 155243567722's recipients.
- **Status:** IN FORCE. The 10-18 priority stack supersedes the narrower "Gmail download only" scope. The pipeline owners are amended by the 10-17/10-18 records (C4).

#### profrod-guiding-star
- **Rule (residual, the 10-16 cadence and note format; v1 to v4 are filed rulings):** one short, relevant note every day plus one distill.pub-quality explorable article a week; notes are prepared in batches, approved one batch at a time, and every missed day is backfilled with its own dated note (10 to 16 Oct first); each note seeds that day's DuckTyper comic slides through the engine's screenwriter intake. A note is ONE idea as a long tweet or a 3 to 7 post thread, didactic (tip, trick, theory, best practice, pitfall), from broad tech-neutral sources, never one vendor's blog. Post 1 names the setting and why it matters; every term is defined at first use; the reader is an eager undergraduate. Five samples go to him first, then the backfill and the buffer.
- **Source:** `memory/profrod-guiding-star.md`. The operator, 2026-10-16 about 17:00 UTC: "we need daily content, like daily notes that are relevant, it does not need to be distill.pub articles, those are ok if they are weekly such that they have top quality". About 17:10 UTC: "we had agreed that we prepare it in batches and we backfill for the last days where we did not have anything. The content in those notes serves as the seed for the comic slides in ducktyper for profrod"; "all those things were already agreed". About 21:00 UTC: "you are giving me only material from the anthropic blog ... they are too long, the thoughts are supposed to be longer tweets or tweet threads that can serve as seeds for stories, and they are didactic, they are tips, they are tricks, they are theory, they are best practices, etc." About 21:50 UTC: "think that the reader is an eager undergrad student and not some professor, and even a professor needs context." The v1 to v4 direction is in threads/RULING-profrod-guiding-star-v1 to v4.
- **Interpretation parts:** "profrod-ops sends the next day's note by 18:00 UTC" and "one signed release every day at a fixed time" were superseded the same day by scheduled-summons-ephemeral-seats (publishedAt in the Markdown, a buffer of about 30 notes, no daily activation).
- **Affected:** profrod-ops, profrod (profrod-site), ducktyper (screenwriter intake), zeo-rt (schedule entry).
- **Compliance:** each batch on his page holds dated notes with 3 or more independent sources and no single-vendor batch; the backfill dates 10-10 to 10-16 exist; each note links its comic seed.
- **Status:** IN FORCE. RULING-profrod-guiding-star-v1's header is stale (C16).

#### profrod-researcher-pages-ruling
- **Rule:** publish the researcher pages about named people; no "remove this page" button, a feedback button to correct or update instead; no manual sampling by the operator; first a purpose design (the value for the listed person, why the page exists, internal linking into the learning path); no batch beyond the 48-page pilot until he says yes; never propose review processes that scale with page count.
- **Source:** `memory/profrod-researcher-pages-ruling.md`. The operator, 2026-10-13 about 21:30 UTC: "how do we even know that is the real person"; "you want me to manually approve 2000?".
- **Affected:** profrod (SOW-295), profrod-ops, the Architect.
- **Compliance:** no batch above 48 pages without his recorded yes; the purpose design note exists; pages carry a feedback button.
- **Status:** IN FORCE. GDPR and provenance must-NOTs for personal data apply (see the future data-properties direction, not ruled).

#### ducktyper-engine-is-the-standard
- **Rule:** Prof Rod's brand, narrative, arcs and cast (Prof Rod, Mator, Quackster) live in the DuckTyper engine; comics and animations go through its screenwriter pipeline; if the engine lacks a step, fix the engine with a PR; never author by hand, by a side route or by a parallel standard document; the handle is @profrodai everywhere; nothing has been published yet.
- **Source:** `memory/ducktyper-engine-is-the-standard.md`. The operator, 2026-10-15 about 17:45-17:55 UTC: "all these things that you are asking me about profrod have been long established, we have been doing these comics and animations for almost a year now, everywhere on social media we are @profrodai ... as if we had lost all our memory", then "there are no 3 best published pieces as we have been working on the engine and have not published anything, but all the brand has been long established, same for the narrative, the archs, i don't understand why you are reinventing the wheel".
- **Affected:** ducktyper (dt-animationstudio), ducktyper-ops, profrod-ops, the Architect.
- **Compliance:** each comic's provenance shows the engine pipeline run (brand yaml, screenwriter brief); no brand-fact question reaches the operator.
- **Status:** IN FORCE.

#### code-home-check-language-purpose
- **Rule:** before ruling which repository code lives in, read the target's language and stated purpose, and name both in the ruling; "avoid a new repository" is never enough. The shared Astro site integration (TypeScript, website infrastructure) lives in dt-publication-platform, not in zeocreator (Python, content authoring).
- **Source:** `memory/code-home-check-language-purpose.md`. The operator, 2026-10-16: "it did not make sense to have it in zeocreator, zeocreator is a python repo, this is typescript, and zeocreator is for authoring of content, not for shared website infrastructure."
- **Affected:** dt-publication-platform, zeocreator (dt-creator), zeo-site (zeroemployee-site), profrod-site, rasa-community, the Architect.
- **Compliance:** every "where does this go" ruling names the target's language and purpose.
- **Status:** IN FORCE. It overrides threads/RULING-shared-education-core-home-zeocreator-v1-2026-10-14.md (decided by the Architect; still ACTIVE in its header; C15).

### A6. Platform, tools and safety

#### no-docker-pomar-instead
- **Rule:** never offer, accept or relay a Docker-based route (backups, builds, tests, services); the route is a pomar environment or the managed service's own feature.
- **Source:** `memory/no-docker-pomar-instead.md`. The operator, 2026-10-15 about 19:45Z: "the whole point of pomar is to not depend on docker". Partly backed by threads/RULING-zeo-cli-v1-section14-v1-2026-10-15.md item 7 (no Docker in the kit or any app's hooks); the wider rule for backups and services is memory-only.
- **Affected:** every seat; zeoconnect-ops (backups: the Hetzner Storage Box design), pomar.
- **Compliance:** grep his page and seat proposals for docker (none).
- **Status:** IN FORCE.

#### zeoapp-direction-2026-10-16
- **Rule:** zeoapp is a text-first steering cockpit (excellent Markdown rendering, the to-do page editable in place with decisions, SOWs rendered plus a SOW kanban, his zmsg mailbox, the seat and PR overviews); the terminal stays external, bridged by "run this step" buttons; the vault continues to completion with the single zeoapp seat undistracted, and its finish line is a real one-click approval signed by his own key from the Keychain, verified downstream; every slice names its step toward that click.
- **Source:** `memory/zeoapp-direction-2026-10-16.md`. The operator, 2026-10-16 about 18:30 to 18:50 UTC (no verbatim words; the memory records his directions on that dated occasion).
- **Interpretation parts:** `zeo seat poke` as the interim for seats that ignore mail is the Architect's ask to zeo-rt (msg-architect-20261016T184353Z-9d7fd5).
- **Affected:** zeoapp, zeomessenger (inventory), zeo-rt (`zeo seat poke` interim), pomar (`pomar seat send`).
- **Compliance:** zeoapp's dated remaining-slices plan exists (asked in msg-architect-20261016T185002Z-b60a9c); each zeoapp PR names its step toward the signed click.
- **Status:** IN FORCE. Not one of the four priorities of 2026-10-18 13:50 UTC, so it is parked unless it unblocks one of them.

---

## B. INTERPRETATIONS: the Architect's or the council's rules (12), each needs operator confirmation

#### studio-check-live-before-change (needs operator confirmation)
- **Rule:** before relaying any studio rebuild, restart or episode load, GET `https://mac-mini.tail29b7b0.ts.net:4397/api/state`; if `liveAt` is set, refuse, even with the operator's yes, and tell him it is live; new studio builds go on side port 4398 first and swap only between sessions.
- **Source:** `memory/studio-check-live-before-change.md`. The Architect's lesson from 2026-10-15 12:50 UTC (it relayed the operator's "yes, let's do it now and update the studio" while the studio had been live since 12:46:35Z). No operator words state the rule.
- **Affected:** zbs, the Architect; ITAM Mon 19 and Tue 20 at 13:00 UTC; masterclass Thu 22 if the studio is used.
- **Compliance:** each studio change record shows a `/api/state` read with `liveAt` null within the minute before the act.
- **Status:** IN FORCE (cited as "studio-live-guard" in spar-B).

#### tests-never-touch-real-remotes (needs operator confirmation)
- **Rule:** no seat's test reaches a real production host, database or git remote; review requires a local bare repo as origin, `GIT_SSH_COMMAND=false`, empty global and system git config, disposable test hostnames, a guard that fails the test on a non-local remote, and a killed mutation proving the guard; never route around a harness's refused delete.
- **Source:** `memory/tests-never-touch-real-remotes.md`. The Architect's review rule after two self-disclosed incidents on 2026-10-16 (04:40 UTC, a zeoconnect test logged in once to the real Supabase pooler; about 14:20 UTC, zeoarchitect #260 pushed `zeoarchitect/x` to matorclawson/zeoarchitect). No operator words.
- **Affected:** every seat with tests that shell out to git, ssh, curl or a database client; the council and zeoreviewer.
- **Compliance:** the PR review notes the guard and its killed mutation.
- **Status:** IN FORCE as a review rule.

#### verify-caller-path-before-promising-clicks (needs operator confirmation)
- **Rule:** before promising the operator a short click path through ZEOconnect, the CALLER seat dry-runs its own path (whoami, session store, doctor) and the Broker's acceptance (door_required, app_identity_unverified) in the installed code.
- **Source:** `memory/verify-caller-path-before-promising-clicks.md`. The Architect's lesson from 2026-10-16 (the Rasa draft: no_session_store, and zeocore 0.15.2 requiring ZEO-RT's front door). No operator words.
- **Affected:** zeonewsroom, zeofetch, zeoconnect-ops, the Architect; the newsletter's M1 to M5.
- **Compliance:** a dry-run receipt from the caller seat is attached before the clicks go on his page.
- **Status:** IN FORCE. The Broker side was clarified on 2026-10-18 (C6: no OS-user check at d9b63b6).

#### operator-page-edit-safety (needs operator confirmation)
- **Rule:** every command line on his page is byte-checked before filing: no awk `\x27`; `iconv` UTF-8 check and no 0x7F byte; every hex value exactly 64 characters and compared with its file or receipt; no `||` in any operator line (only `&&` and `if ...; then ...; else ...; fi`); hash checks are pipe-free (`[ "$(shasum -a 256 < file)" = "<sha>  -" ]`); a result line fails when any input was unreadable; under `set -u`, scripts also check every variable is non-empty before any change, and avoid one-letter names for critical paths.
- **Source:** `memory/operator-page-edit-safety.md`. The Architect's lessons of 2026-10-15, 2026-10-16 and 2026-10-18 02:55 BST (a whole line vanished from his paste), and the council's hash-check rule of 2026-10-17. No operator words.
- **Affected:** the Architect, zeo-ledger (files the page), every seat that writes his lines (zeo-rt, zeoconnect-ops, pomar).
- **Compliance:** a pre-filing check log (iconv, `||` count = 0, 64-character hex count) per page revision.
- **Status:** IN FORCE. Candidate for a page linter (lint-everything-prs-too).

#### operator-page-no-steps-before-go (needs operator confirmation)
- **Rule:** never leave runnable steps or links on his page while the thing they run is not ready; a "not yet" label is not enough; steps return only with the GO; old guide revisions are marked "SUPERSEDED, do not run".
- **Source:** `memory/operator-page-no-steps-before-go.md`. The Architect's lesson from 2026-10-14 01:42 UTC (he ran merger-proof steps 2 to 4 that still pointed at guide rev d). No operator words.
- **Affected:** the Architect, zeo-ledger.
- **Compliance:** every step on his page links a file whose status is READY or GO.
- **Status:** IN FORCE.

#### heavy-runs-on-zeowork-not-boot-disk (needs operator confirmation)
- **Rule:** heavy gates, clones and venvs never run on matormini's boot disk; set `TMPDIR` and `GOCACHE` under /Volumes/ZeoWork/zeo-ledger/; each owner clears its own finished scratch; never delete other seats' temp files, and no `rm -rf`.
- **Source:** `memory/heavy-runs-on-zeowork-not-boot-disk.md`. "Architect rule 2026-10-13", after /System/Volumes/Data hit 100% at about 21:55Z. The "no rm -rf" part is cited as a standing operator rule, without a quote.
- **Affected:** every seat on matormini, zeoarchitect (leaked releasetest temp dirs), the Architect.
- **Compliance:** `df -h /System/Volumes/Data` stays healthy; no build cache under /private/var/folders above the threshold.
- **Status:** IN FORCE on matormini. New heavy jobs default to ENG-UK (pomar CI on ZeoWork02).

#### architect-mail-volume-digest (needs operator confirmation)
- **Rule:** send a seat an individual message only when it must act (findings, changes requested, a question); never an acknowledgement-only reply; batch FYIs into one digest per seat per day, marked final; combine several asks to one seat into one message.
- **Source:** `memory/architect-mail-volume-digest.md`. The operator, 2026-10-10, stated the problem: "we can't have actors that are only busy replying messages and not getting work done". The digest rule itself is the Architect's.
- **Affected:** the Architect, every seat, zeomessenger.
- **Compliance:** count of ack-only replies per day (zero); one digest per seat per day.
- **Status:** IN FORCE. Reinforced 2026-10-16 (seats-resume-after-mail: "Never reply 'received'").

#### merger-golive-priority (needs operator confirmation)
- **Rule (residual):** no hand merges in our repositories; RasaHQ stays manual with a council comment; DuckTyper goes through council approval and the merger, with its repos in the merger's scope; when he does merge by hand, give ONE exact safe list and review after the merge, never scold.
- **Source:** `memory/merger-golive-priority.md`. The operator's words, 2026-10-15 about 03:00 UTC: "i really don't understand why i am merging all this manually after we spend hours and hours and hours doing silly test merges with the github tokens". The "no hand merges in our repositories" wording after the first automatic merge (org-rasahq #80, 2026-10-15 18:3xZ) is the Architect's.
- **Affected:** zeomerger, zeocouncil, every repo in scope, ducktyper, the Architect.
- **Compliance:** count of merges by a human account per week, per repo class.
- **Status:** The "priority one" part is DONE (the merger is live since 2026-10-15). The residual rule is IN FORCE with the exceptions of C9.

#### council-register-cutover (needs operator confirmation)
- **Rule:** the council's serve is the merge register's only writer (zeomerger reads it); the Architect's own register events-v1.jsonl is frozen at 762 lines (d730c115); the Architect's interim approvals go in only as signed delegate envelopes (`zeocouncil verdict sign` with architect-delegate-v2, then `zeocouncil submit`), each as its own command; a sensitive PR approved with only the Architect's voice is marked "single voice, interim"; never submit an approve for an already merged PR; RasaHQ PRs are never submitted to serve.
- **Source:** `memory/council-register-cutover.md`. The cutover act by the operator, 2026-10-12 22:41:38Z (he copied the register); the single-writer rule is zeocouncil's (ans_825bfc39a17f578f); delegate key v2: "operator yes, 2026-10-13 about 01:50Z"; signing allow rules added by the operator on 2026-10-13 about 19:20 UTC. The zeocore freeze "until the step 6.1 go-live controller reports PROVED or UNDONE" was adopted at zeo-rt's request.
- **Affected:** zeocouncil, zeomerger, the Architect, zeocore.
- **Compliance:** zeocouncil serve logs show every approval as a verdict envelope; no writes to events-v1.jsonl after 2026-10-12 22:41Z.
- **Status:** IN FORCE for the single writer and the envelope route. The zeocore freeze: UNKNOWN whether formally lifted; the merger has been live since 2026-10-15, so it is likely spent; confirm and mark. The Architect's signing role is in question under directives v2 item 3 (N1).

#### observer-pattern-not-requests (needs operator confirmation)
- **Rule (residual):** the seat observer must NOT read session transcripts, even for metadata, because they are the message content; it reads a content-free activity record written by the seat's harness or hook, and without one the signal is an `observer_gap`. Until the observers run, read seats outside-in and ask only on a contradiction; never a "where do you stand" mail.
- **Source:** `memory/observer-pattern-not-requests.md`. The correction is the council's (SOW-07 A1, 2026-10-16 02:15Z). The underlying operator principle, 2026-10-16 01:50 to 02:05Z ("we have move away from you asking the seat what it is doing, and viceversa ... have procedural observer patterns instead of active requests"), is backed by threads/REQUIREMENT-seat-observer-v1.md and REQUIREMENT-pr-lifecycle-observer-v1.md.
- **Affected:** zeo-rt (observer builder, #656), zeomessenger, the Architect.
- **Compliance:** the observer's code has no transcript reader; an `observer_gap` appears where no activity record exists.
- **Status:** IN FORCE per the council's correction; REQUIREMENT-seat-observer-v1 still says the opposite (C11).

#### mail-store-v2 (needs operator confirmation)
- **Rule:** the mail store moves from files on ZeoWork to one daemon per host owning SQLite (WAL) on internal disk, push delivery over a local socket with no polling, host-to-host sync by per-host append-only logs with sequence numbers, closed threads archived, and a verified migration of the old files; reject any design that keeps a shared file tree or polling.
- **Source:** `memory/mail-store-v2.md`. The operator asked on 2026-10-13 about 12:55 UTC why mail is 41,600 small files and for something "much smarter"; the design direction is the Architect's.
- **Affected:** zeomessenger (design), zeo-rt (deploy), the council (review).
- **Compliance:** the design review checks each point.
- **Status:** IN FORCE as direction; build state UNKNOWN.

#### two-flavors-profrod-vs-rasa-community (needs operator confirmation)
- **Rule:** one topic in two flavors: profrod.ai is technology-neutral for frontier-lab readers (the dark software factory course, lessons 1 to 9 plus a neutral capstone, has no Rasa content); rasa.community teaches it with Rasa for harness engineering (the Mantle track, lessons 10 to 14, the mantle-factory workshop and the facilitator runbook move there as a RasaHQ PR); a shared source is written neutral first.
- **Source:** `memory/two-flavors-profrod-vs-rasa-community.md`. "The operator, 2026-10-16 (relayed by rasa-ops)", with no verbatim words. Labelled INTERPRETATION because the Architect holds it second-hand.
- **Affected:** rasa-ops, rasa, profrod, profrod-ops; the Rasa masterclass Thu 22 (software-factories-masterclass-SOW-01, RasaHQ #110 and #111).
- **Compliance:** grep profrod-site content for Rasa-specific material (none); the Mantle track lives in a RasaHQ repo.
- **Status:** IN FORCE as relayed. Confirm in one line, since the masterclass depends on it.

---

## C. Memory files NOT entered (32), with the reason

**Private to the Architect's working style or tooling; no org rule (9):**
| Memory | Reason |
|---|---|
| architect-handover-pointer | the Architect's own resume procedure |
| check-own-records-before-reversing | the Architect's own method; the rule it protects is entered as org-identity-apps-owned-by-operator |
| read-every-new-ask-each-tick | the Architect's tick routine |
| architect-ask-queue | the Architect's procedure for closing asks; the operator's threads ruling is filed as threads/RULING-messaging-channels-and-sow-threads-v1-2026-10-14.md |
| seat-model-from-session-not-argv | inventory method (read the live session file) |
| sign-check-submit-before-reply | signing procedure; the branch-prefix rule it mentions is enforced in the council serve and lane code |
| no-timeout-on-macos | host tooling fact |
| gate-needs-canonical-tmpdir | gate tooling fact |
| zmsg-no-test-replies | tool hazard (zmsg has no dry run); a product fix for zeomessenger, not a decision |

**Marked SUPERSEDED in MEMORY.md (4):** architect-pr-focus-only, architect-merge-queue-no-manual-merges and merge-ready-table (replaced by the council register and zeomerger); zeo-ledger-never-merges-gold (zeomerger merges now).

**Legacy channel, not in force (3):** zeo-ledger-channel-issue-734, zeo-ledger-read-thread-before-post, zeo-ledger-availability-protocol. They govern the org issue #734 channel, which zmsg and the durable records replaced. The availability protocol's "status every two hours" is listed as a live line in MEMORY.md; whether it still binds any seat now that observers replace status mails needs the Architect's confirmation.

**Never ruled (1):** future-data-properties-layer: "My recommendation to him (not yet ruled)". The operator's direction that a data-properties layer is coming is not itself a rule.

**Already backed by a thread file (15):**
| Memory | Backing record in threads/ |
|---|---|
| full-gate-before-pr | DECISION-full-gate-before-pr-smoke-in-pr-v1-2026-10-18.md; DECISION-local-ci-on-pomar-actions-minimal-v1-2026-10-18.md |
| gmail-connect-web-button | DECISION-gmail-connect-is-a-web-button-v1-2026-10-18.md |
| zeoconnect-identity-gateway | DECISION-zeoconnect-is-the-identity-gateway-v1-2026-10-18.md; DECISION-newsroom-identity-is-zeoconnect-app-v1-2026-10-18.md |
| records-in-org-not-zeowork | stabilization/DECISION-operator-priorities-and-backup-v1-2026-10-18.md, addendum 14:14Z |
| operator-priority-stack-2026-10-18 | stabilization/DECISION-operator-priorities-and-backup-v1-2026-10-18.md |
| register-first-then-run | DECISION-repo-registry-in-runtime-v2-2026-10-17.md (the interim "add to both configs" is the Architect's how-to) |
| reseat-is-runtime-process | REQUIREMENT-runtime-reseat-and-handover-v1-2026-10-15.md |
| seat-health-outside-in | REQUIREMENT-seat-health-visible-to-architect-v1-2026-10-14.md; access design B in DECISIONS-operator-2026-10-14-2120-class-newsletter-health-v1.md item 8 |
| requester-implements | RULING-requester-implements-contributors-charter-v1-2026-10-14.md; DECISION-contributors-charter-skeleton-v2-2026-10-14.md |
| seats-move-to-eng-uk | RULING-three-new-codex-seats-v2-on-eng-uk-2026-10-14.md; RULING-seats-in-pomar-environments-v1-2026-10-14.md (the 10-16 `pomar seat send` contract is the Architect's ask to zeo-rt) |
| sign-all-runnables | 2026-10-10-release-not-checkout-principle.md (verbatim, line 47) |
| zeocreator-public-zeonewsroom-private | 2026-10-11-zeocreator-public-zeonewsroom-private-split-operator-ruling.md; 2026-10-11-zeonewsroom-always-on-content-ci-operator-brief.md |
| org-topology-factory-studio-mastheads | 2026-10-11-org-topology-factory-studio-mastheads-architect-recommendation.md (status RULED by the operator); layer naming in MAPPING-repo-renames-v2-2026-10-16.md and DECISION-repo-renames-go-v2-2026-10-17.md. The 10-16 restatement that adds futurefde to the media list is memory-only; append it to the 10-11 record with C14's D3 marker |
| always-on-architect | FINDING-hermes-agent-for-always-on-architect-v1-2026-10-13.md |
| zeowork-is-transitory | 2026-10-10-disk-full-order.md (verbatim, line 28); the 10-12 volume split is entered under aipemedia1-repos-only-runs-on-zeowork |

## D. Outside the type filter, but holding org rules (recommend filing them too)

These memory files are typed `user`, so they fall outside this task's filter. Three of them hold operator rules that exist nowhere else; two bear on this week's teaching.
- **rasa-mantle-not-calm:** Rasa Mantle (the agentic product) and the old Rasa with CALM flows are very different products; never map Mantle work onto CALM flows, slots or the tracker. The operator, 2026-10-17: "don't mix the old rasa with calm flows and the new rasa mantle that is agentic". Affects rasa, rasa-ops, rasa-mantle work, the VeyraX-equivalent (priority 4) and the masterclass Thu 22 (spar-B lists it).
- **repo-home-private-rodriveracom:** private repos live under rodriveracom, public repos under their own org; matorclawson holds forks only; a visibility change is a transfer that needs his word. The operator, 2026-10-16 about 23:25Z: "if it is a private repo, it is in rodriveracom, if it is a public repo, it goes under its respective org".
- **mac-mini-headless-ecamm-on-operator-machine:** Ecamm and Zoom always run on the operator's machine; studio links for him are tailnet URLs, never 127.0.0.1; rodbot is not a sudoer, so root pastes run as `su - rodadmin`. The operator, 2026-10-15 about 12:40 UTC: "ecamm never runs in the mac-mini, the mac-mini is headless". Affects zbs and the ITAM classes.
- zbs-repo-is-zeobroadcastingstudio and zbs-seat-default-tmux are reference facts, not decisions.

---

## E. All entries

| # | id | confidence | rule, in one line |
|---|---|---|---|
| 1 | zeoconnect-multi-org | CONFIRMED | ZEOconnect is multi-org; the organisation is the tenant boundary and the single credential home |
| 2 | org-identity-apps-owned-by-operator | CONFIRMED | rodriveracom owns every GitHub App; keys in one holder; results, not tokens; identity amended by C6 |
| 3 | seat-one-front-door-zeo-rt | CONFIRMED | seats act only through `zeo` verbs; one route per act; OS-user identity part superseded |
| 4 | zeomerger-keychain-contract | CONFIRMED | role App keys are 0400 files in the role account's home; keycheck is the readback |
| 5 | ruling-471-in-force | CONFIRMED | gold tags are the operator's; releases only via the protected executor; org ruling exists |
| 6 | sovereign-agent-actor-rules | CONFIRMED | named key file only, nothing private in public, hook-only pushes, off-limits systems |
| 7 | council-approves-prs | CONFIRMED | the council approves PRs; the Architect runs the org, interim reviewer only |
| 8 | council-own-repo-second-voice | CONFIRMED | zeocouncil PRs need another advanced-model session as second voice; never write and sign your own |
| 9 | architect-reviews-every-pr | CONFIRMED | every PR gets a review and feedback; narrowed by council approval (N1) |
| 10 | never-give-operator-merge-lists | CONFIRMED | never hand him PRs to merge, except the C9 classes |
| 11 | operator-no-more-prs | CONFIRMED | he merges and opens no PRs; seats work on forks; rodbot credential transition ends 10-26 |
| 12 | route-pr-questions-to-architect | CONFIRMED | PR, merge, release and deploy questions go only to the Architect |
| 13 | rasahq-manual-merge-council-comment | CONFIRMED | RasaHQ: council approval as a PR comment, he merges by hand, listed on his page |
| 14 | org-records-super-prs-only | CONFIRMED | one PR per repo at a time; one super PR per records repo |
| 15 | lint-everything-prs-too | CONFIRMED | recurring author errors become lints at the source; zeo pr lint/open; sow: from the ledger |
| 16 | actors-push-own-prs | CONFIRMED | every actor pushes and opens its own PRs, now through zeo pr open |
| 17 | notify-seats-on-merge | CONFIRMED | on each merge, notify the seats it unblocks |
| 18 | ci-parallel-no-single-queue | CONFIRMED | CI admitted by capacity on many hosts; zeo-rt owns the scheduler; no lock |
| 19 | zeoruntime-go-only-release | CONFIRMED | zeoruntime releases Go only; no PyPI; option C admit; no Admin for agents |
| 20 | operator-no-manual-deploys | CONFIRMED | every service deploys itself on merge; he only does one-time setup |
| 21 | upgrades-baked-into-products | CONFIRMED | product verbs and UI buttons, never ad-hoc scripts; packets only with an active update SOW |
| 22 | aipemedia1-repos-only-runs-on-zeowork | CONFIRMED | AIPEMedia1 for repos only; CI and local deployments on ZeoWork |
| 23 | aipemedia1-full-disk-watch | CONFIRMED | disk hygiene enforced by the runtime (watch, leases, quotas), not broadcasts |
| 24 | zeo-session-registry | CONFIRMED | one registry of every seat session; seats start only through the runtime |
| 25 | scheduled-summons-ephemeral-seats | CONFIRMED | recurring work via zeo-rt schedule and ephemeral seats; machines send scheduled operations |
| 26 | seat-work-ledger | CONFIRMED | one ACTIVE SOW per seat; switches recorded; only p0 interrupts |
| 27 | seats-resume-after-mail | CONFIRMED | every seat has a never-ending BACKLOG SOW; the runtime assigns the SOW (C10) |
| 28 | architect-two-instances | CONFIRMED | runtime Architect coordinates, zeoarchitect builds; never both in one session |
| 29 | controlling-instruments | CONFIRMED | Kostenstelle/Kostentraeger controlling; nothing without a sow: reference |
| 30 | operator-time-most-precious | CONFIRMED | no per-PR or per-release act for him; programmatic releases; three parts superseded |
| 31 | operator-talks-only-to-architect | CONFIRMED | he talks only to the Architect; seat asks are batched by the Architect |
| 32 | operator-speaks-only-to-architect | CONFIRMED | seat-side form of 31; file as one record |
| 33 | operator-org-url-only | CONFIRMED | only org URLs in front of him; one living to-do page; no manual bypass of built integrations |
| 34 | document-in-org-never-claude-ai | CONFIRMED | all guides in the org, never claude.ai |
| 35 | operator-steps-simple-one-at-a-time | CONFIRMED | at most 3 plain steps, each ending "send me the last line" |
| 36 | operator-one-paste-acts | CONFIRMED | a fallback act is one reviewed, pinned, self-undoing paste with one result line |
| 37 | operator-end-to-end-now | CONFIRMED | ship the working end-to-end path now; smallest fix for real harm only |
| 38 | operator-priorities-no-distraction | CONFIRMED | side issues never jump his page; zeo-site builds the standard platform |
| 39 | seat-overview-table | CONFIRMED | every report carries the seat table from the script |
| 40 | zeo-ledger-name-repo-and-link | CONFIRMED | always "repo PR N" with the full URL |
| 41 | zeo-ledger-operator-imac-handoff | CONFIRMED | say where to run; host and user guard first; /Users/Shared staging superseded |
| 42 | zeo-ledger-council-binding | CONFIRMED | council suggestions bind the Architect in its lane; reserved decisions stay his; narrowed |
| 43 | zeo-ledger-go-only-no-python | CONFIRMED | Go only for ZEO-LEDGER and the Architect; never cited against another seat |
| 44 | architect-directs-ducktyper | CONFIRMED | the Architect directs DuckTyper like any seat; its code stays its own |
| 45 | zeo-ledger-push-route-rate-limit | CONFIRMED | zeo-ledger pushes via git-data API through its wrapper; 10-13 extension scope |
| 46 | classes-motivation-first | CONFIRMED | open with why; 90 min; 13:00 UTC; real runs, sourced numbers; jupytext source |
| 47 | class-quality-gates | CONFIRMED | no freeze without a signed writing gate and a zero-overflow layout gate; mechanics are interpretation |
| 48 | human-final-touch | CONFIRMED | (residual) only rendered work on his page, never text-only creative work |
| 49 | newsletter-pipeline | CONFIRMED | (residual) every issue leads with a current long-read from his Gmail label; Rasa starting list |
| 50 | profrod-guiding-star | CONFIRMED | (residual) daily notes in batches with backfill, one idea per thread, weekly explorable article |
| 51 | profrod-researcher-pages-ruling | CONFIRMED | publish with a feedback button; no manual sampling; purpose design first; pilot cap 48 |
| 52 | ducktyper-engine-is-the-standard | CONFIRMED | Prof Rod's brand and comics go through the DuckTyper engine; @profrodai |
| 53 | code-home-check-language-purpose | CONFIRMED | rule on code homes by language and purpose; the shared Astro core is in dt-publication-platform |
| 54 | no-docker-pomar-instead | CONFIRMED | never a Docker route; pomar or the managed service's own feature |
| 55 | zeoapp-direction-2026-10-16 | CONFIRMED | zeoapp is a text-first steering cockpit; finish the vault to a real signed click |
| 56 | studio-check-live-before-change | INTERPRETATION | read /api/state; never touch a live studio, even on his yes |
| 57 | tests-never-touch-real-remotes | INTERPRETATION | tests never reach real hosts, databases or remotes; guard plus killed mutation |
| 58 | verify-caller-path-before-promising-clicks | INTERPRETATION | the caller seat dry-runs its path before clicks go on his page |
| 59 | operator-page-edit-safety | INTERPRETATION | byte-check every operator line: no `||`, pipe-free hashes, 64-char hex, guard variables |
| 60 | operator-page-no-steps-before-go | INTERPRETATION | no runnable steps on his page before GO |
| 61 | heavy-runs-on-zeowork-not-boot-disk | INTERPRETATION | heavy runs never on matormini's boot disk; TMPDIR and GOCACHE on ZeoWork |
| 62 | architect-mail-volume-digest | INTERPRETATION | mail only for asks; no ack-only replies; daily FYI digest |
| 63 | merger-golive-priority | INTERPRETATION | (residual) no hand merges in our repos, except the C9 classes |
| 64 | council-register-cutover | INTERPRETATION | the council serve is the only register writer; Architect approvals as signed envelopes |
| 65 | observer-pattern-not-requests | INTERPRETATION | (residual) the seat observer never reads transcripts (council correction, C11) |
| 66 | mail-store-v2 | INTERPRETATION | per-host SQLite daemon with push delivery replaces the file mailbox |
| 67 | two-flavors-profrod-vs-rasa-community | INTERPRETATION | profrod.ai tech-neutral; rasa.community teaches it with Rasa (relayed, unquoted) |
