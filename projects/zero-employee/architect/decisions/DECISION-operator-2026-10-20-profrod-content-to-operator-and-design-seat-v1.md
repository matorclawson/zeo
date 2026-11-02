**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** ACTIVE

# Operator decision, 2026-10-20 about 03:25Z: ProfRod content belongs to profrod-site-operator; a new Codex seat, profrod-site-design, owns on-brand consistency

Recorded by the Architect at 03:3xZ from the operator's words in chat.

## The operator's words

> "the content must be the task of profrod-site-operator and not of profrod-site-maintainer. We also need a seat in codex for profrodsite-design, it's mandate is to make sure that all pages and components are on-brand and in-world, the quality varies greatly, you have pages like this https://www.profrod.ai/skills where the header is good, but the rest of the body is very basic. This part here, the entries are also very basic https://www.profrod.ai/opportunities. And then the opportunity entry like this https://www.profrod.ai/opportunities/anthropic-code-rl is extremely barebones and super boring looking, same for example here https://www.profrod.ai/researchers and here https://www.profrod.ai/researchers/aaron-bernstein-6f61e234 ... Overall, the site needs to be much more consistent."

## Decided

1. **Content goes to profrod-site-operator** (mail: profrod-ops). That covers the daily notes (PROFROD-SOW-334), the articles, and the content repair of /articles/calibrate-an-ai-judge-before-you-trust-its-error-score (its figures as reader-opt-in, in-world chalkboard JavaScript interactives, D6).
   - **Superseded:** the Architect's 03:2xZ allocation of that article repair and of the daily notes to profrod-site-maintainer.
2. **profrod-site-maintainer** (mail: profrod) keeps the platform: build, release, the shared renderer and components, and deployment. Where content needs a platform capability, the operator seat asks for it and the maintainer receives it. Under "requester implements", the operator seat may contribute it.
3. **New Codex seat: profrod-site-design** (canonical name; mailbox id profrod-site-design).
   - **Mandate:** every page and component of profrod.ai is on-brand and in-world, and the site is consistent.
   - **First pages, his examples:** /skills (good header, very basic body); /opportunities (very basic entries); /opportunities/anthropic-code-rl (extremely bare and boring); /researchers; /researchers/aaron-bernstein-6f61e234.
   - **Owns:** the design system and its application across pages and components: layout, typography, in-world elements and component styling.
   - **Does not own:** content (the operator seat) or the build and release platform (the maintainer). Design changes land as reviewed PRs in rodriveracom/profrod-site.
   - **Success:** a visible, consistent improvement, judged on the rendered pages at phone and desktop widths, never on green tests alone.
   - **First outcome:** the five pages above brought to the standard of the best existing page header, through shared components rather than one-off styling.
4. **Onboarding:** through Runtime's supported onboarding once it exists (DECISION-operator-2026-10-20-seat-onboarding-and-mailbox-provisioning-v1). Until then, the Architect's existing seat start in tmux zeo2, after the mailbox exists.

## Owners

- profrod-ops: content.
- profrod: platform.
- profrod-site-design: design consistency.
- zeo-rt-ledger: issues the SOWs (profrod-site-design SOW-01; content SOWs re-owned to profrod-ops).
- zeomessenger: the mailbox.
- The Architect: tracking.
