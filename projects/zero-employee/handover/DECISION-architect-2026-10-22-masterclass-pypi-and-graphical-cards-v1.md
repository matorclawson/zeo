# Masterclass: a zeocore release participants pip install, and graphical cards

**Created:** 2026-10-22 · **Last-updated:** 2026-10-22 · **Status:** SUPERSEDED-BY DECISION-architect-2026-10-22-masterclass-pypi-and-graphical-cards-v2.md · **Owner:** the Architect
**Authorizing words (operator, chat, about 00:14 UTC 2026-10-22):** "ok, then things are not ready, we need a zeocore release such that participants can do pip install directly, then, we need graphic cards, nobody wants to see boring text cards"
**Class:** Thursday 22 October 2026, 13:30 to 16:30 UTC.

## Facts this decision rests on (read 00:13 to 00:15 UTC)
- PyPI has zeocore 0.28.1 (2026-10-21 03:09 UTC) and requires Python 3.14 or newer. zeocore main is 4de0d20d and has no `contracts/ui/widgets.py` and no `integrations/agents`.
- The class runs on two development wheels committed in the class repository: dev17 from matorclawson/zeocore ab338c6d for participants, and dev20 from 801b0794 for the facilitator's live worker.
- The widget contract, the Agents API wrapper and the Python 3.12 floor are in zeocore #159, #160 (stacked on #159) and #161. The council approved all three at their heads, but they are not merged.
- zeocore releases itself on every merge to main (publish.yml: computed version, PyPI trusted publishing, smoke install on the floor). So merging is releasing; no tag or version act is needed.
- The merger App mator-merger already has `workflows: write` (public App record, 00:14 UTC). Why #159 and #161, which touch .github/workflows/ci.yml, are still unmerged is UNKNOWN. Either the zeroemployeeorg installation has not accepted the new permission, or the merger refuses them for another reason. Asked of the merger's owner.
- The class cards are text. `project/lib/card_text.py` says so: "These are text cards, not a claim of native arbitrary widget support." The values come from a constructed classroom fixture, not live sources.

## Decision
1. **Release.** zeocore #161, #159 and #160 merge in that order, as soon as the merge route is known. Each merge releases itself. The target is a PyPI version, with Python 3.12 or newer, that includes `zeo_core.contracts.ui.widgets` and `zeo_core.integrations.agents.run_native`, so participants run `pip install zeocore==<version>` instead of the committed wheel.
2. **Graphical cards.** The shared part, an HTML renderer for a validated WidgetBoard snapshot, lands in zeocore first, per the operator's zeocore-first rule. It is in the same release line, a second automatic release. The class example shows the rendered cards beside the Mantle conversation. The display route is the rasa seat's call: Mantle's own inspector if it can show rich content, else a local page the briefing service serves on 127.0.0.1.
3. **Fallback, untouched:** class commit 74adca16 with text cards and the scripted path stays exactly as it is, until the new route has passed the keyless fresh clone. If the new route is not ready by 09:00 UTC, the class runs on the fallback and the operator sends the current addendum.

## Must-NOTs for the cards
- A card never shows a number from model prose. It shows only values from a Core-validated DataRef.
- The REPLAY or sample-data label stays visible on every card. A sample is never shown as live.
- No key, token or briefing capability appears in a card, page, URL or log.
- The page binds only to 127.0.0.1 and loads nothing from the internet at class time, so no CDN.
- All text is escaped. A card with an invalid reference shows "unavailable", never partial values.

## Timeline (UTC, 22 October)
| By | What | Owner |
|---|---|---|
| 00:45 | Merge route for #161, #159 and #160 found and stated | zeo-ledger (merger owner) |
| 02:00 | Release with widgets, run_native and the 3.12 floor on PyPI; clean `pip install` on 3.12 proven | zeocore |
| 03:00 | HTML renderer PR open, with tests | zeocore |
| 05:00 | Renderer reviewed, merged and released | council, Architect, zeocore |
| 07:00 | Class PR: pip-installed zeocore plus graphical cards | rasa |
| 08:00 | Keyless fresh clone of that PR head; screenshots of the cards | rasa-ops |
| 08:30 | Council comment; the operator merges the class PR | council, operator |
| 09:00 | New addendum, or the current one if the new route missed | Architect to operator |
| 10:00 | Live check or scripted | operator |
