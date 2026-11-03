**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** ACTIVE

# Operator decisions, 2026-10-19 about 21:55Z: seats deploy; the newsletter runs now without containment

Recorded by the Architect at 21:57Z from the operator's own words in chat.

## The operator's words

> "on deploying zeort and zeomessenger, it should not be me doing the deploys, it should be automated by the seats, i don't want to be deploying software. The seats should also decide if they want to update and restart the vps in hetzner. and this 'The newsletter emails must be processed inside a locked-down account on the Mac mini' i don't know why this is needed, it feels excessive, nobody cares about these commercial newsletters, they don't have any personal information or anything confidential, they are just newsletters. We waste so much time building unnecessarily infrastructure, and instead we are 3 days late with our draft of the newsletter"

He also answered the screen question: a monitor is now attached to the Mac mini.

## D1. Deploys are automated by the seats, never pasted by the operator

- Messenger and Runtime deploy themselves, on -02 and on the Mac mini, through continuous delivery owned by the seats. The operator does not run deploy pastes. This applies the standing rule "No manual deploys, CD on merge".
- The seats decide on -02 maintenance. That covers kernel updates, whether to restart, and when to pause or resume unattended upgrades.
- **Superseded:** the 17:12Z position that the -02 restart and the unattended-upgrade pause are operator-only decisions (the "H1" items) is superseded by this decision, as of 21:55Z. It is not deleted. The earlier rule stood because the operator had not then given this permission; he has now given it in his own words.
- **Rule for -02:**
  - Restart only when no live job or service would be cut.
  - Announce it in mail before the restart, and read the health back after it.
  - The council reviews the deploy pipeline once. It does not review each deploy.
- **What still needs the operator, at most once:**
  - granting a deploy identity its credential, if the permission layer requires an owner to create it;
  - answering macOS's first-install "allow" questions on the Mac mini's screen, per binary.
  - If the signing identity stays stable, later installs do not ask again. The seats must design for that, and must not need him for a routine deploy.
- **Owners:**
  - zeo-rt owns the deploy pipeline for Runtime, and for -02 maintenance;
  - zeomessenger owns the Messenger pipeline;
  - the council reviews the pipeline once.
- The current Mac mini messenger install (release 8a206f7) is the LAST hand install. zeomessenger runs it itself, if its permission layer allows, while the operator answers the macOS questions at the monitor. Otherwise it becomes one short step.

## D2. The newsletter runs now, as the shared user, without the locked-down account

- The dedicated containment account (Class 3) is DROPPED for newsletter processing. The material is commercial newsletters, with no personal or confidential data, by the operator's assessment.
- The interim-or-wait question is answered: run now. dt-library starts the admission itself on the Mac mini, as rodbot, with no owner step.
- **Kept, because they are already built and cost nothing more:**
  - the consent check;
  - withdrawn items are excluded;
  - sending stays off;
  - the operator previews and approves every issue.
- **No longer gates for the first draft.** The following move to follow-ups:
  - containment provisioning;
  - the R7 kernel-boot condition;
  - dt-library's P2-1 and P2-2 fixes;
  - the one reviewed owner step.
- **Publisher rights for a DRAFT:** the publisher is the From domain, normalized as in addendum 2, with the quote-only default. Addendum 3's verified-DKIM requirement now applies before SEND, not before the draft.
- The dt-newsroom HTML preparation (#70) and the exclusion receiver (#72) should land in their current round. If they are not merged when admitted items exist, zeonewsroom fills the first draft from what is merged, and says what it left out.
- **Target:** the first admitted items within about 1 hour of this decision, and the draft about 1 hour after them.

## D3 (operator, about 22:02Z): no consent machinery at all for the draft

His words: "which consent check? again you are building things that nobody asked for, nobody needs, and for which you never got my permission, and all this is only delaying us and making us slow".

So, superseding D2's "kept" list and the newsletter decisions of 18:52Z, 19:44Z and 19:58Z with addenda 1 to 3 (kept for history, no longer in force for the draft):
- **No longer gates for the draft, or for anything before send:** the consent check (the per-email Gmail-grant check at admission), the withdrawal and exclusion machinery, the commit fence, the rights table, the publisher id and the DKIM provenance. Nobody builds more of them tonight.
- **The draft path is only:**
  1. the newsletter emails zeofetch already fetched from his label;
  2. dt-library converts them to Markdown with the existing converter, as rodbot, now;
  3. zeonewsroom writes the draft from that Markdown.
- **What stays, because the operator set it himself on 10-14:** nothing is sent without his yes to the exact rendered issue. Sending stays off until he approves.
- Open PRs on the dropped work (zeofetch #11, dt-newsroom #72, dt-library's P2 successor) are parked as they are. They are not merged by default and not chased.

## D4 (operator, about 22:12Z): the preview is the real HubSpot email; proofread; persona-led selection

His words: "we need the preview within hotspot, so we can see how it will look with the hotspot layout and template, it can't be just a plain preview in markdown, etc, it must be a link to how it will be delivered to the readers. Also, dt-newsroom needs to make use of dt-proofreader and choose the content based on the audience of rasa-community, remember that we must cenrealize the personas such that we have a dedicated set of pesona audiences for profrod-site, rasa-community, zeo-site, and so on and we can have content that is not ai-slop, as we permanently have with dt-broadcastingstudio". ("hotspot" is HubSpot, where the Rasa newsletter is sent.)

1. **The preview is a HubSpot marketing email DRAFT** in the Rasa template and layout, unsent. He gets its HubSpot preview link, showing exactly what readers receive. A Markdown or local preview does not count.
2. **dt-proofreader** proofreads the draft text before it goes into HubSpot.
3. **Item selection** from the 95 emails of the last week is done for the rasa-community audience personas, and the issue leads with a long-read (his 10-15 rule). Not AI slop.
4. **Personas are centralized:** ONE home holds a dedicated persona set per property: rasa-community, profrod-site, zeo-site, and further properties. The home is zeonewsroom, under the standing rule "personas go in zeonewsroom". Tonight only the rasa-community set must be usable; the structure takes the others without change.

**Owners:** zeonewsroom owns 1, 3 and 4; dt-proofreader owns 2. Sending stays off until his yes.

## D5 (operator, about 22:13Z): fetch at least three months

His words: "from the newsletter fetching, we should download at least 3 months of content such that we have a pool and can identify trends and it is not just regurgitating the news, but rather we can do in-depth and things that are more meaty".

- zeofetch fetches the same label back at least three months (from 2026-07-19), through the existing connection, right away.
- dt-library converts the new emails to Markdown with the same converter.
- zeonewsroom uses the whole pool for trends and the long-read, and uses the last week for the news items.

## D6 (operator, about 22:18Z): Prof Rod is browser-first; stop the build infrastructure

His words: "We said we want to be like distill.pub with everything on the browser and highly visual, and instead you let profrod-site-maintainer go and build infrastructure that nobody needs and has nothing to do with what is required". profrod had built, under PROFROD-SOW-319, a Python wrapper around the build runner with deadline, memory and disk controls, child-process cleanup and regression tests. That work displaced the release of the already-merged wider layouts.

**The Architect's share:** on 2026-10-18 at 23:34Z I told profrod to start "the same complete ordinary 319 operation, full scope" (ans_ab329ee1f102a8ae). Today I acknowledged its progress on that work several times and never asked who needed it. That was my failure.

**Decided:**
- **STOP** all PROFROD-SOW-319 build and validation tooling: the Python wrapper, the resource controls, the observer lifetime work and their tests. Park the open work as it is, and do not merge it.
- **profrod's first and only priority:** fix the production build failure that blocks the merged wider layouts, and release them.
- **Lessons are distill.pub-style:** JavaScript in the browser, simple interactive toy examples, highly visual. No server-side execution machinery unless the operator asks for it.
- Pomar stops its review of PROFROD-SOW-319.
