**Created:** 2026-11-04 · **Last-updated:** 2026-11-04 · **Status:** ACTIVE

# rasa.community: forum out, YouTube in

Operator, in the Architect's chat at about 01:37Z on 4 Nov 2026, verbatim: "for rasa-community, we must edit the footer and any reference to the forum: https://forum.rasa.com/ anywhere on the website. Also we must promote more our youtube channel https://www.youtube.com/@rasahq"

## What the Architect found (RasaHQ/rasa-community origin/main 15c12a0d, read at 2026-11-04T01:37:23Z)
- forum.rasa.com answers HTTP 200. It is still online, so the removal is our editorial choice, not a dead link.
- Forum references: src/data/links.ts:27 (links.forum); src/components/Footer.astro:14; src/lib/seo.ts:40 (sameAs); src/pages/404.astro:38; src/pages/contribute.astro:33-35 and 66-69; src/pages/index.astro:237-240; src/pages/join.astro:95-96; src/pages/support.astro:9 and 39-42; and a comment at src/components/ResourceCard.astro:14. scripts/audience/reviews/ai-product-manager.json:2142 uses "forum" as an ordinary word and is unrelated.
- YouTube: links.youtube points at a /channel/UC... address. It appears only in seo.ts sameAs. It is on no visible page and not in the footer.

## Architect's reading (stated, the operator may correct it on the PR)
Remove every forum link and mention. Where a page sends people to ask questions, send them to the community Discord through /join/ (links.community). Promote YouTube visibly: the footer, a home page block, and cards on join, support and contribute. The canonical address is https://www.youtube.com/@rasahq.

## Order
Sent to the rasa seat, msg-architect-arch-rasa-forum-out-youtube-in-20261104. PR to RasaHQ/rasa-community; the operator merges it.

## Update 2026-11-04T01:53:37Z
- The rasa seat opened RasaHQ/rasa-community PR 167 at 53232688. It reports its new gate: 0 forum links, YouTube correct, across 174 pages and 796 artifacts. dt-proofreader rasahq PASS. Eight before and after screenshots.
- The full make verify fails, at publication-check only, and identically on untouched main. Architect reproduced it on main 15c12a0d at about 01:58Z: exit 1; 25 due, 0 scheduled, 39 held; no daily article from 28 Oct to 2 Nov; nothing reviewed queued for 5 to 11 Nov.
- Ruling: PR 167 is accepted as maintenance when verify-push passes, its gate passes, and publication-check output is byte-identical to main. Separate finding: rasa.community daily releases stopped on 28 Oct. The rasa seat must say why, and what the 39 held pieces wait on, by 03:00Z.

## Publication stop, diagnosis and order (2026-11-04T02:02:20Z)
- The rasa seat's diagnosis (msg-rasa-rasa-publication-stop-39held-diagnosis-delivered-20261104, record org-rasahq a1078b9a PUBLICATION-RECOVERY-DIAGNOSIS-20261104.md): the approved queue ended on 25 Oct and was not refilled. Nothing approved was stuck. The 39 held are seeds with no brief and no reviews. The health check ran and reported, but it is read-only and nobody acted on it.
- Architect's order (ans_8ac4603b25f04f02):
  - billing piece for 5 Nov, package to the Architect by 06:00Z;
  - six named new pieces for 6 to 11 Nov, all reviewed, so the operator gets one approval of 7 dated pieces by 20:00Z on 4 Nov;
  - progress at 12:00Z;
  - a cost estimate before any paid call;
  - a lasting fix: the health check mails the Architect p1 when the reviewed queue holds fewer than 3 future days, and on any missed day.
