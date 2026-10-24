---
doc: DELIVERY-CHECKPOINT
rev: 1
created: 2026-10-24
updated: 2026-10-24
status: FINDING
lifecycle: RECON
schema_rev: 18
author: architect (runtime Architect seat)
snapshot: "2026-10-24 15:31 UTC"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
---

**Created:** 2026-10-24 · **Last-updated:** 2026-10-24 · **Status:** `FINDING` (delivery checkpoint, rev 1)

# Delivery checkpoint: what you and your readers can use, and what stands between us and it

**Snapshot:** 2026-10-24 15:31 UTC. **Prepared by:** the Architect, answering the advisers' review of overview rev 2. **Governing principle (the advisers'):** every project needs a clear route from its current work to something the operator or his audience can use. The full seat inventory stays in ZEO-ORG-OVERVIEW-v2-2026-10-24.md as supporting detail.

Labels as in the overview: VERIFIED (read by the Architect from the source), SEAT-REPORTED, UNKNOWN (with who resolves it).

## 1. The first cross-project delivery test: profrod.ai newsletter issue 1

**Acceptance outcome:** the operator reviews a real profrod.ai issue 1, assembled through the agreed content flow, previews its recipients and content, and explicitly authorises delivery through Loops. **The milestone now:** the complete UNSENT issue in Loops, with evidence that the delivery path works. Sending stays the operator's act.

**Accountable delivery owner:** zeonewsroom (named about 14:20Z).

**What exists** (SEAT-REPORTED by zeonewsroom at 14:31Z, files under its evidence directory; the merge VERIFIED):
- The reviewed text: 497 words, subject "The check decides what gets paid".
- The Loops email in Loops' own markup (rev 3), built by a guarded renderer with 13 negative tests; the council's design pass PASSED.
- ZEOconnect's Loops connector, zeoconnect PR 235, merged 05:03:53Z. Its writes need the operator's approval and expire after 30 minutes; it has no send operation.
- The draft-only Loops caller and its runbook.

**The dt-library question, answered.** Issue 1 does **not** draw from dt-library. Its sources are two profrod.ai articles (the operator's own site) and one link to a Rasa guide. So the dt-library design under council review (18:00Z) is **not** on issue 1's critical path. It remains on the path for later issues that draw from ingested material.

**Critical path** (each step BLOCKS issue 1 unless marked):

| # | Step | Owner | When | State |
|---|---|---|---|---|
| a | The Loops database update (one paste) | operator | his time | prepared, on his page, first item |
| b | In the Loops web app, create the empty profrod.ai list FIRST; then store the Loops key on the ZEOconnect page, connect Loops for profrodai, tick the ten newsletter operation rows | operator | after a | the Architect sends the steps after a's OK line. **Order matters** (zeoconnect, 14:51Z): the connection pins the team plus its lowest list id, so a key stored before the list exists would have to be reconnected |
| c | PR 235 live on the Broker, not only merged | zeoconnect-ops | minutes after a | **Not deployed, and step a releases it** (zeoconnect-ops, 14:45Z live read: 0.1.65 running). The release with PR 235 adds three migrations, so the consumer held it; the operator's paste applies them and clears the hold, and the consumer then deploys by its normal pass |
| d | The list is filled: a CSV of current subscribers uploaded in the Loops web app | profrod produces the CSV from its own reader database (fallback: the operator exports a Kit snapshot); the operator uploads it | any time after the list exists; profrod's time due 15:45Z | ZEOconnect has no contact operation, so the upload is the operator's act with his Loops login. The file is personal data and travels only by the private route. Stopped addresses carry over as stops; nothing unconfirmed becomes sendable |
| e | **The four comic panels** (hero, idea, reads, exercise), rendered and accepted by the operator. He ruled earlier: no fallback art | ducktyper; the operator accepts | 1200x750 WebP files due 17:00Z | **the binding constraint.** The source is authored and linted. The diagrams failed the lettering floor in the 1200x627 landscape layout. Ruled about 14:00Z: that size binds only the social preview card; the body panels use an existing taller format, with no new layout code. First taller attempts (checked by dt-comic-slides at 14:47Z): the Instagram post format stopped at a camera step before the lettering check; the story format reached 38px lettering against the 50px floor. At about 14:53Z ducktyper produced four portrait panels (1080x1920). The Architect looked at them at email width: readable, but they carry deck page marks, leave large empty bands, render the digit 1 like a letter I, and the hero shows a detail rather than the issue's idea. Returned for fixes. **The operator ruled at about 15:07Z: the panels are horizontal 16:10, 1200x750, in WebP; never vertical or square.** Two re-exports since (15:08Z, 15:23Z) fixed the content (one toy input, plain words, lettering 64px) but still had mixed heights and PNG. Cause: the engine never had a 16:10 output (the operator confirmed at about 15:25Z; comic slides had only 1:1 or similar), and the Architect's own earlier "no new layout code" rule blocked adding one. The rule is lifted: ducktyper builds a 16:10 output with WebP export as a real engine feature, renders issue 1's panels from its branch by 17:00Z and opens the engine PR by 18:00Z; then the council's design pass, then the operator |
| f | Read-aloud proof of the Loops email rev 3 | dt-proofreader | short | pending |
| g | Upload panels, rebuild the email with Loops-hosted images, delta proof and council delta, create the draft, set the audience, read back | zeonewsroom; each write approved by the operator (3 for the draft, 2 per panel) | about 90 min after a to f | ready to run |
| - | CAN FOLLOW: the web twin page on profrod.ai; the contacts and preview connector; two small newsroom fixes | profrod-site-design, zeoconnect, zeonewsroom | after issue 1 | - |

**Earliest honest time** for the unsent issue in Loops: about 90 minutes after the last of a to f. Without the panels there is no honest time. If the panels are accepted by about 18:00Z and the operator's acts are done, the draft can be in Loops this evening.

**Delivery path evidence still owed.** A Loops draft read back through the API, the audience count shown in the preview, and the operator's own preview in the Loops web app. No test send goes to readers.

## 2. The other visible outputs

| Product | Next visible output | Owner | Critical path and state | Evidence of usability |
|---|---|---|---|---|
| **DuckTyper** | One complete editorial asset produced through the supported workflow and reviewed by the operator | ducktyper | **The issue 1 panels are that asset** (row e above). Main is green again today (PRs 333 and 335 merged); its feature PR 334 merged after the council's approval | The operator's acceptance of the four frames |
| **profrod.ai** | One published article with its working explorable on its real page | profrod (site integration), profrod-ops (text) | The reasoning article's text was frozen at fe65eeb2. The council's fact check was dated 27 Oct 18:00Z, but the council could not trace who set that date: it was not a council slot or capacity. The date was void. The council received the text at 14:55Z and **finished at 15:09Z**: every number recomputes, the five priority points are confirmed, and six wording corrections came with source-checked replacement sentences. profrod-ops applied all of them as revision 2 (7872c693) at 15:11Z; the council re-reads the changed sentences. Then: profrod integrates the text and the built explorable into the page (PROFROD-SOW-344, issued 14:53Z; its start and finish times due 16:00Z), runs its gate, and the operator decides publication | The live page, read on a phone |
| **profrod.ai** | The first newsletter ready for the operator's approval | zeonewsroom | Section 1 | The unsent draft in Loops |
| **Cockpit (zeoapp)** | The first screen the operator uses | zeoapp | The web conversation screen merged today (zeoapp PR 116). By the council's condition it is not deployed and has no public URL. PR 115 is signed. **Next milestone and date: UNKNOWN; zeoapp names it** | The operator using it once |

## 3. ZEO: the capabilities needed to repeat those deliveries

Each infrastructure seat names, by 17:00Z, the first real workflow its next release enables and the seat that will exercise it (asked about 14:20Z):

| Capability | First consumer proof | State |
|---|---|---|
| **Messenger group send** | zeomessenger's install-done notice, sent as one group send to the operator, the Architect and zeo-rt, after the readback | Merged (93, 95), **not deployed**. The deploy is one install that waits only on the operator's keychain unlock (his page, second item), together with the four new seats' wake-up entries |
| **Runtime placement** | ONE demonstrated job: submitted, executed in the intended environment, evidence returned, a failure handled, completion observed by its consumer | **Deadlocked.** zeo-rt named the job at 14:59Z (building the Loops package in its intended environment, consumer zeointegrations, target 20:00Z, at risk). Its 15:00Z answer: the isolated worker cannot issue receipts today; the push hook refuses everything without one, so zeoruntime has had no code on main since 10-17. Ruled at about 15:00Z: ordinary zeoruntime PRs use the own-lane full gate like every other repository; zeo-rt names the one publisher change by 16:00Z |
| **Integrations out of zeocore** | ZEOconnect's Broker running the Loops package | Package merged (zeointegrations PR 3). The wheel was rebuilt twice, byte-identical (records PR 4). The release format for it: zeoconnect PR 241 (producer) signed and merged; PR 240 (installer) re-gates on the new main for the council's verdict, and the swap (PR 242) waits until 240 is installed. The root install is batched with the operator's next round. **Not on issue 1's path:** issue 1 uses the Broker's current Loops client |
| **Seat overview (zeocontrolling)** | The decisions taken from it. Today: the red list led to the own-lane gate ruling, and the count error was corrected after the operator's catch | The per-seat count (PR 19) is signed. The three-dimension version (delivery, execution, blocker) has its design note due 18:00Z |
| **Pomar** | The first seat environment or CI run a real seat uses | Named by 17:00Z |
| **Agenda** | The first real agenda a seat or the operator uses | Named by 17:00Z. PR 1 passed its tests, but at 15:04Z the council and zeoreviewer found a timing race in it (a stale "absent" reading can release a slot while the original is still live); fixed within minutes, re-approved by both, **signed at 15:29Z**. First consumer: zeocontrolling's report follow-up reminder, target 26 Oct |

## 4. The Architect as a bottleneck (measured, not assumed)

- **Open asks:** the mail tool lists **5,760 p1 asks to the Architect without a closing reply**, accumulated over weeks; it shows only the newest 50, so this was invisible until today. Many were acted on (signed or ruled in another thread) but never closed, so the number overstates what waits and hides what does. Today the Architect closed the 130 from 23 and 24 October (5 remain open, all under an hour old). The older backlog is NOT being closed by hand: the only close is a reply, and thousands of replies would flood the seats. zeomessenger is asked for a verb that closes a stale ask without sending mail. Until it exists, this queue is not a usable measure of the Architect's responsiveness; signature turnaround is.
- **Approval turnaround today:** verdict to signature is usually under 10 minutes. Signature to merge is the merger's next pass. zeocontrolling will measure both, plus overdue decisions, open dependencies and the operator's waiting actions, in its new section (design note 18:00Z).
- **Countersigning:** every PR still needs the Architect's signature. That is a deliberate control, and the measurement above will show when it becomes the constraint.

## 5. Rulings adopted from the advisers today

1. **Draft PRs open early. The full gate on the exact head is required before approval and merge.** Baseline failures are recorded with an assigned repair, never waived. Backups (`<seat>/wip/<topic>`) are independent of tests. Repository texts that say "green before any push" are amended by their maintainers today; until those PRs merge, seats follow the text and keep git bundles.
2. **Measurement in three dimensions:** delivery, execution and blocker. A mandated hold is its own state and never makes a group look failed.
3. **Infrastructure held to an immediate consumer** (section 3). The placement architecture is not a prerequisite for ordinary development. Applied at about 15:00Z to zeoruntime itself: its own isolated-worker requirement had blocked all its code for a week.

## 6. The operator's actions, ordered by what they unblock

1. **The Loops database update** (5 min), then in Loops: create the empty list, then the key, the connection and ten ticks, and later the subscriber upload: unblocks newsletter issue 1 (steps a to d). The paste also deploys ZEOconnect's Loops connector.
2. **The keychain unlock** (3 min): deploys Messenger's group send, makes two silent seats wakeable, and installs the four new seats' wake-up entries. Unlocking after about 17:00Z covers all of it in one go.
3. **Accept the Xcode licence on the Mac mini** (2 min): releases two finished Pomar fixes and the Pomar work stacked on them.
4. **The merger install sitting** (30 min): the automatic merger can then merge PRs that change GitHub workflow files.
5. (Removed today: the approval-app step for dt-creator. The operator confirmed that all our GitHub apps see all repositories; the next dt-creator signature confirms it.)

## 7. Decisions needed from the operator

1. **The PR rule.** The Architect amended the operator's 18 Oct wording "tests run before the PR opens" to "before approval and merge", with draft PRs opened early. Heavy tests still never run in PR CI. Confirm or reverse.
2. **zeonewsroom's standing instruction from the operator**, "No code pushes, no merges, nothing destructive". Lift it for its two small fixes (a route helper and a draft inspector)? Neither is on issue 1's path.
3. **WebP in the email.** The classic Outlook desktop app on Windows shows WebP images as empty boxes; Gmail, Apple Mail and current Outlook show them. Keep WebP everywhere, or use a JPEG copy in the email only while the website keeps WebP. Until he answers, WebP as ruled.
4. **Only if the panels slip past about 18:00Z:** keep "no fallback art", so issue 1 waits for the panels, or allow a first issue without panels. The default is to keep his ruling.
