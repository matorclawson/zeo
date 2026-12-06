---
name: Update repo URL and showcase
overview: Rename the companion repo URL to rasa-maestro-voice-agent-tutorial across the rasa-community site, and add five showcase cards for the Rasa voice skills demo repos (insurance, appointment, car purchase, banking, telco).
todos:
  - id: rename-url
    content: Replace rasa-voice-agent-tutorial with rasa-maestro-voice-agent-tutorial across all 13 rasa-community files (TutorialLayout default, 11 chapter frontmatters + prose links, clone/cd commands in 01-scaffold, showcase.ts repoUrl)
    status: completed
  - id: add-showcase-cards
    content: Add five ShowcaseProject cards (insurance, appointment, car-purchase, banking, telco) to showcaseProjects in src/data/showcase.ts with factual README-based descriptions and voice/skills/domain tags
    status: completed
  - id: verify-build
    content: Run make format if needed, make verify (Node 22), and grep to confirm no stale rasa-voice-agent-tutorial slug remains
    status: completed
isProject: false
---

# Update repo URL and add voice showcase cards

Two changes, both scoped to `rasa-community` (a workspace grep confirms the old slug appears nowhere in the companion repo itself).

## 1. Rename the companion repo URL

Replace `rasa-voice-agent-tutorial` with `rasa-maestro-voice-agent-tutorial` everywhere it appears (17 occurrences across 13 files). The affected locations:

- [src/layouts/TutorialLayout.astro](rasa-community/src/layouts/TutorialLayout.astro) line 25 — the default `companionRepo` fallback.
- The `companionRepo:` frontmatter line in all 11 chapters under `rasa-community/src/content/tutorials/voice-ai-agent/` (`index.md` and `01`–`10`).
- Prose links in [index.md](rasa-community/src/content/tutorials/voice-ai-agent/index.md) line 59 and [10-flywheel.md](rasa-community/src/content/tutorials/voice-ai-agent/10-flywheel.md) line 74 (the visible link text `rasa-voice-agent-tutorial` / `github.com/RasaHQ/rasa-voice-agent-tutorial` updates too).
- The clone command in [01-scaffold.md](rasa-community/src/content/tutorials/voice-ai-agent/01-scaffold.md): both `git clone https://github.com/RasaHQ/rasa-voice-agent-tutorial.git` (line 19) and `cd rasa-voice-agent-tutorial` (line 20).
- [src/data/showcase.ts](rasa-community/src/data/showcase.ts) line 81 `repoUrl` (see change 2, where this card is also retitled).

## 2. Add five showcase cards

In [src/data/showcase.ts](rasa-community/src/data/showcase.ts), add five `ShowcaseProject` entries to the `showcaseProjects` array, grouped right after the existing companion-tutorial card so the voice family sits together. Descriptions are drawn from each repo's README (factual, two sentences, no banned vocabulary, no exclamation marks — the copy gate scans `src/data`). All use `author: 'Rasa team'`.

- Insurance (`rasa-maestro-voice-insurance-skills`): "Poly, a voice insurance agent that files auto and homeowners claims, checks claim status, views policies, and schedules inspections. Built on the Skills / Maestro architecture with Deepgram speech." Tags: `['voice', 'skills', 'insurance']`.
- Appointment (`rasa-maestro-voice-appointment-skills`): "Schedora, a voice appointment-booking agent for a medical clinic that finds open slots, manages patient contacts, and answers clinic questions. Built on the Skills / Maestro architecture with Deepgram speech." Tags: `['voice', 'skills', 'appointments']`.
- Car purchase (`rasa-maestro-voice-car-purchase-skills`): "Autono, a voice car-purchase agent that researches inventory, reserves a vehicle, books dealer visits, and quotes financing. Built on the Skills / Maestro architecture with Deepgram speech." Tags: `['voice', 'skills', 'automotive']`.
- Banking (`rasa-maestro-voice-banking-skills`): "Rasano, a voice retail banking agent that checks balances, manages payees, transfers money, and blocks cards. Built on the Skills / Maestro architecture with Deepgram speech." Tags: `['voice', 'skills', 'banking']`.
- Telco (`rasa-maestro-voice-telco-skills`): "Telano, a voice telecom care agent that troubleshoots slow internet, guides router reboots, explains bills, and answers telecom questions. Built on the Skills / Maestro architecture with Deepgram speech." Tags: `['voice', 'skills', 'telecom']`.

Also retitle the existing companion card (line 77) from "Voice AI agent tutorial (Atlas travel)" — it stays, but its `repoUrl` picks up the rename from change 1. Optionally align its title with the family (e.g. keep "Atlas travel" but note it is the tutorial companion); no other card content changes.

## Verification

From `rasa-community`, with Node 22:

```bash
nvm use 22.23.1
make verify        # copy gate + lint + format + typecheck + build + url/static gates
```

Then a final grep to confirm zero stale slugs remain:

```bash
rg -n "rasa-voice-agent-tutorial" rasa-community/ || echo CLEAN
```

`make verify` runs `format-check`, so the edited `showcase.ts` and any reflowed markdown must be Prettier-clean (run `make format` first if needed).