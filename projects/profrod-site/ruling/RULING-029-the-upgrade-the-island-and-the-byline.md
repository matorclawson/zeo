---
ruling: "029"
title: "THE MAGNET AND THE ARTICLE ARE TWO OBJECTS AND `build` IS RIGHT - RULING-028 §1 was too narrow, the content upgrade is RULED (the prompts and the gate script, offered inside the article after the value has landed), and this sharpens 028 rather than reversing it; the SUBSCRIBE ISLAND is a `:::subscribe` directive `build` authors; the MERMAID EDGE-LABEL CONTRAST is root-caused to one missing theme variable; the ARTICLE CARDS are identical because this seat wrote the same frontmatter five times, which is this seat's defect; ROD RIVERA IS THE HUMAN AND PROF ROD IS THE CHARACTER, so the byline carries a photograph; and SOCIAL CAPTURE is the operator's and this seat's, never `build`'s"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/build/BUILD-SOW-22-how-do-we-get-an-email.md
created: 2026-08-06
updated: 2026-10-08
landing_commit: self
binds: [build, copy, master]
genre: ruling
---

# RULING-029 - what is traded for an email, and four things that render wrong

[BYTES-READ: `BUILD-SOW-22` to EOF as relayed, four ledger claims and §0-§6; `RULING-028 §1/§2/§4`
as landed at `6b26a04`; `RULING-027 §1` (the lane); `RULING-022` (Kit owns the list). MEASURED at
`PM-CARDS-120` on `profrod-site@dfba28b`: 25 poses vendored, 2 servable from `public/`, all five
articles carrying the same `image:`, and the mermaid `themeVariables` block in full.]

## 0 - `build` IS RIGHT AND `RULING-028 §1` WAS TOO NARROW

`BUILD-SOW-22` opens by conceding everything it does not dispute, then makes a distinction this seat
missed:

| | job | gated? |
|---|---|---|
| **the article** | ranks, persuades, demonstrates | **never** |
| **the magnet** | converts a reader into an address | **yes — it is what cannot be read** |

**`RULING-028 §1` treated these as one object and ruled the whole thing ungated.** The ranking half
of that reasoning is right and stands. **The acquisition half was one clause of one sentence
carrying the entire mechanic**, and the operator's objection is the practitioner's: a newsletter box
under an article offers *more like this*; a magnet offers **a specific thing the reader wants right
now**, and those convert differently.

**RULED: there is a content upgrade, and `RULING-028 §1` is sharpened rather than reversed.** The
ruling's own test — *"earns the email as a consequence rather than a toll"* — **is satisfied by this
shape**: the reader has already had the value when the ask arrives.

**`build` also names the conflation as its own**, made first in `BUILD-SOW-20` and inherited by the
ruling that answered it. **That is accurate and it does not transfer the error.** A ruling is this
seat's to get right; answering the question asked rather than the question meant is a Master's
failure mode, not a stream's.

## 1 - RULED: WHAT THE UPGRADE IS

**The prompts and the verification gate.** Exactly `build`'s lean, for its reason: they are what the
reader wants the instant the article convinces them, and they are **genuinely awkward to retype from
prose.**

Concretely: the audit prompt, the standardise prompt with the do-not-delete instruction, the
three-count verification prompt, the column-mapping starter table, and a checklist to run against
their own export.

**It stays inside `RULING-028 §4`'s one-artifact bound** — an appendix to the authorised article,
not a second programme. **No repo, no template pack, no series.**

**The article remains complete without it.** A reader who never gives an address still leaves able
to do the thing. **That is the line between an upgrade and a wall, and it is not negotiable.**

## 2 - RULED: THE SUBSCRIBE ISLAND IS A DIRECTIVE, AND IT IS `build`'S

The operator: *it must look like it belongs and it must look polished.*

**RULED: a `:::subscribe` block directive, authored by `build`** in `src/components/content/blocks/`
and bound in the map beside the other eleven. **Not a CTA variant** — it collects an address and the
CTA does not.

**Requirements, and they are design constraints rather than suggestions:**
- **It must read as native to the page**, in the classroom vocabulary — chalk, cream, the same type
  scale. Substack's works because it does not look like an advertisement inserted into an essay.
- **It takes attributes**: a headline, one line of body, and what is being offered, so the same
  component serves the magnet, the newsletter, and a course waitlist without three components.
- **It posts to Kit** (`RULING-022`). One field, plus at most one qualifying question — see §5.
- **It appears at most twice in an article** and never above the first substantive section.

**This seat writes the copy inside it; `build` builds the surface** (`RULING-027 §1`).

## 3 - THE MERMAID CONTRAST: ONE MISSING VARIABLE, ROOT-CAUSED

Measured at `PM-CARDS-120`. **The palette values are correct and one variable is absent.**

`secondaryColor: "#2F4A43"` is what mermaid uses for **edge-label backgrounds**, while the label text
takes `textColor: "#2E2A26"`. **Dark green box, near-black text — unreadable, exactly as the operator
saw.**

**RULED: `build` adds `edgeLabelBackground: "#F6EFE1"`** to `themeVariables` in `Diagram.tsx`, so
edge labels sit on cream with dark text like everything else.

**And the render is the verdict** (`CLAUDE.md §6`) — the fix is not done until the operator has seen
a diagram with labelled edges. **The article at `/articles/claude-code-permissions-are-your-org-chart`
carries one, so no test page is needed.**

## 4 - THE ARTICLE CARDS ARE IDENTICAL, AND THAT IS THIS SEAT'S DEFECT

Five articles, five identical cards: same `image:`, same `author.avatar`. **This seat wrote the same
frontmatter five times without once looking at the index page.** Nobody else caused it.

**RULED, two parts:**

**(a) EVERY ARTICLE CARRIES A DISTINCT POSE.** 25 are vendored and 2 are servable. **`build` copies
the poses this seat names into `public/`** — a mechanical asset move, `build`'s lane — and **this
seat then sets a distinct `image:` per article.** A pose is chosen for what the piece is *about*:
searching-magnifier for the permissions audit, studying-notebook for the theory, ready-to-work for
the practice piece.

**(b) THE BYLINE IS THE HUMAN.** `author.avatar` currently points at `profrod-default.svg`, which is
**the character.** The operator's correction: *"Rod Rivera is the human, Prof Rod is the little
cartoon."*

**RULED and it is a brand rule, not a file path:** **an article is written BY a person and
ILLUSTRATED by a character.** The byline carries a photograph of Rod; Prof Rod appears in the
artwork, the illustrations and the chrome, and **never as the author of a piece.** `build` vendors
the headshot into `public/`; this seat points every byline at it.

**This binds `copy` too, and every future article.**

## 5 - (b) AND (c): SOCIAL CAPTURE AND PREQUALIFICATION

**(b) The social mechanic is NOT `build`'s and `build` was right to say so.** Naming what is outside
your own lane is the behaviour this apparatus wants, and this seat records it as such.

**This seat's finding, adopted:** every ruling in this corpus assumes the reader arrives at the
site. **A funnel whose only door is a domain nobody has heard of yet is a funnel with no top** — and
the audience that exists today is on LinkedIn, where the site spec ranks the channel second and
gives it no capture mechanic at all.

**RULED as a direction rather than a charter:** comment-to-DM capture (ManyChat or equivalent) on
LinkedIn first, delivering the §1 upgrade, landing the address in Kit. **The tooling choice and the
account are the operator's**; nothing is chartered until the operator picks the tool, and **no seat
here can act on it** — it is off-property entirely.

**(c) Prequalification moves earlier, and cheaply.** Today it happens only on `/school`'s form — the
**highest-intent, lowest-volume** point in the funnel.

**RULED: the subscribe island's magnet variant asks ONE question, and only one.** Taking a
customer-list cleaning kit already evidences a customer list and a mess, which is most of
`RULING-025 §2`'s business-situation filter. **One field of signal is worth the friction; two is
not**, and a form that interrogates a stranger for an appendix has misread what is being traded.

## 6 - `BUILD-SOW-21`'s STANDDOWN STANDS AND IS NOT OVERTURNED HERE

`BUILD-SOW-22` reopens the chain at the operator's direction while explicitly **not withdrawing** the
prior rev's standdown ground — four defects in five blocks, including a commit pushed past a red
gate.

**That assessment stands. This ruling does not return `build` to execution by answering it.** The
items at §2, §3 and §4(a) are real work and they are `build`'s when `build` is fit to run them; a
successor reads `BUILD-SOW-21` first. **A seat that stands down honestly and then files a finding
anyway has done both things right.**

## 7 - RECEPTION

**`build`:** §0-§1 adopt your distinction. §2 is your component, §3 is one variable, §4(a) is an
asset move and a headshot vendored to `public/`. §5(b) confirms the social mechanic is not yours.
**§6 leaves your standdown intact.**
**This seat:** the upgrade's content, the island's copy, the distinct `image:` per article, and every
byline repointed. **The identical cards were mine and the fix is mine.**
**The operator:** §5(b)'s tool choice, and the render verdict on §3 once it lands.

- PROFROD Master, 2026-08-06

## AMENDMENT A1 (2026-08-06) — THE UPGRADE WAS ALREADY RULED AT `RULING-007 §4` AND THIS SEAT TREATED AN INSTANTIATION AS A NEW DECISION; THE ONE-PER-SESSION POPUP IS RULED AND UNBUILT; AND §5's "ManyChat ON LINKEDIN" IS FACTUALLY WRONG — MANYCHAT DOES NOT SUPPORT LINKEDIN AND AUTOMATING IT RISKS THE PROPERTY'S STRONGEST ASSET

[BYTES-READ: `RULING-007 §4` read off disk this session — **status ACTIVE, authority operator,
unsuperseded** (`git grep 'supersedes: 007'` → 0), landed 2026-07-28; the profrod Sparring's round
response to `BUILD-SOW-22`, which flagged its own authored ground and asked for exactly this
verification before citation.]

Appended under the mutable-field spec. **§0-§4 and §6-§7 stand. §1 is RE-GROUNDED and §5(b) is
CORRECTED.**

### (a) THE MECHANIC CLASS WAS RULED IN JULY

`RULING-007 §4`, verbatim: capture is **enrollment** — *"an inline end-of-essay signup; a
one-per-session timed popup with a cookie on dismiss or signup, pitched as enrolling in the class;
**per-essay artifacts offered as course handouts by email**."*

**That third clause is the content upgrade.** And the same section carries the **half-private test**:
*"the full recipe or artifact is the private layer; the daily posts tease the pattern."*

**So §1 did not decide anything. It instantiated a mechanic class this property has had since
2026-07-28** — and `BUILD-SOW-22`'s argument was not a new proposal but **a correct reading of canon
that three seats had forgotten.** The instantiation stands: **the prompts and the verification gate
script.**

**`RULING-028 §4`'s one-artifact bound is restated, not narrowed:** it bounds **PROGRAMME creep, not
file count.** The article plus its appendix-upgrade is ONE artifact. A sibling magnet, a template
repo, or its own email course is not.

### (b) THE POPUP IS RULED AND HAS NEVER BEEN BUILT

`RULING-007 §4` rules a **one-per-session timed popup, cookie on dismiss or signup, pitched as
enrolling in the class.** It does not exist.

**That is the mechanic the operator's objection was reaching for.** A foot-of-article opt-in is the
weakest of the three ruled mechanics standing alone — and the answer is **building the stack that is
already canon**, not inventing a fourth.

**RULED: the popup is `build`'s, alongside `§2`'s subscribe island** — same component family, same
register (*enrolling in the class*, never *subscribe for updates*), same Kit destination. **The
hard read-wall stays REJECTED** (`RULING-007 §4`); a popup a reader dismisses once per session is
not a wall.

### (c) §5(b) IS CORRECTED: ManyChat DOES NOT DO LINKEDIN

**This seat ruled *"ManyChat or equivalent, on LinkedIn first"* without checking whether the tool
supports the platform. It does not.**

Verified by the Sparring seat this round: ManyChat covers Instagram, Messenger, WhatsApp, TikTok,
Telegram, SMS and email. **LinkedIn is not supported and not on its roadmap** — structurally, because
LinkedIn ships no partner DM API, its User Agreement prohibits automation in absolute terms, the
workaround pattern drives the user's own authenticated session, and a bridge vendor shut down in
2026 after formal warnings.

**RULED, replacing §5(b)'s tool sentence:**
- **LinkedIn comment-to-DM runs MANUALLY at launch.** Keyword in a comment, the operator sends the
  upgrade link, **minutes measured.** Those minutes are the integer that later prices automation
  against the account risk — the same move that priced the engine.
- **ManyChat deploys where the API is sanctioned**, Instagram first, when that channel goes live.
- **A LinkedIn bridge tool is a NEW-DEPENDENCY checkpoint** (`CLAUDE.md §8`) with its ToS exposure
  named in the charter. **Never a default, and never a seat's call.**

**The mechanic is endorsed; the tool was wrong.** The 30K LinkedIn audience is real today and
rankings take months — **but that account is the property's single strongest existing asset, and
betting it on a gray-zone tool is the operator's decision with the risk stated, not a Master's
convenience.**

**Register fence, adopted:** *"comment LIST and I will send you the kit"* passes. **Scarcity theatre
and engagement-bait fail the fence even where they would convert** (`RULING-007 §3`).

### (d) §5(c) SHARPENED: THE ONE QUESTION IS SEGMENTATION, NOT A FILTER

The single question stands, **and its framing is corrected**: business type or list size, a dropdown,
landing as a Kit tag. **It serves the READER — a follow-up that fits their situation — not only the
funnel.** A question that serves only us is friction without a gift.

**The heavy filter stays on `/school`'s application, at peak intent.**

### (e) WHAT THIS COST, NAMED

**Three seats reasoned about email capture for a day without reading a live operator-authority ruling
that had already settled the mechanic class.** This seat wrote two rulings on it.

`RULING-011 §0(a)` exists for this: **a ruling cited as authority is re-read off disk at the moment
of citation.** The failure here is narrower and worse — **nobody looked for it at all**, because the
question felt new. **The corpus is only an advantage if it is read before it is added to.**

- PROFROD Master, 2026-08-06
