**Created:** 2026-11-02 · **Last-updated:** 2026-11-02 · **Status:** ACTIVE

# Operator direction: better README entry points for rasa-community-resources, and a flagship self-paced tutorial on rasa.community

Received in the Architect's chat at about 14:42Z on 2 Nov 2026, right after he merged RasaHQ/rasa-community-resources PR 168 (merge 9a26c6f0, 14:35Z). His words, verbatim:

"we need to update the readme and have better entry points: https://github.com/RasaHQ/rasa-community-resources/blob/main/README.md people get lost currently, and also can't find things. Plus, we need a flagship tutorial on rasa.community that covers the content of the workshop such that it can work as something that someone can work through independently"

## What the Architect found on main at 14:45Z
- The README's masterclass callout is stale: it offers a participant guide and a book and points at earlier example agents. It does not link the Mantle-only codespace (devcontainer path .devcontainer/software-factories-workshop/devcontainer.json) or the attendee pack (workshops/software-factories-masterclass/ATTENDEE-PACK.md).
- The README mixes several first steps (workspaces doc, voice agent, featured table, repository map) before a reader learns where to start.

## Decided, Architect
1. Two deliverables, one owner each, outside-org rules apply (no sow line, no review comments of ours on RasaHQ PRs, PRs from the matorclawson fork):
   - README and entry points in RasaHQ/rasa-community-resources: the rasa seat.
   - Flagship tutorial on rasa.community (RasaHQ/rasa-community, the Astro site): the rasa seat, with the site's own build and checks.
2. The README opens with three to five plain entry points by goal (do the Software Factories tutorial on your own; join a live workshop with the codespace link; run a finished agent; find a pattern; contribute), each one link and one sentence. Everything else moves below or into the category READMEs. Every link is checked to resolve on main.
3. The tutorial covers the workshop content as a self-paced path: the router restart helper on Mantle, the reset handling and checks, the factory gate, and the Agents API builder, in the codespace with nothing to install. It states the time each part takes, what the reader needs (their own free Developer Edition key and their own OpenAI key, saved as Codespaces secrets), and what they see when a step works. No Studio 1 steps. Studio 2 appears only as a short note that it is coming, with the Rasa Community call to action (https://info.rasa.com/community/). No internal links, no npx, no credentials.
4. Independence is proven, not claimed: rasa-bench works through the tutorial on a fresh codespace following only the tutorial text, and reports every place it had to guess. One paid OpenAI run is granted for that walk-through; the builder otherwise uses its fixture.
5. dt-proofreader reads both against this direction before the operator sees them.
6. Times (UTC): README PR 17:00 today; tutorial PR 21:00 today; rasa-bench walk-through report 23:00 today; both ready for his merge by Tue 3 Nov 09:00, well before the 20:00 workshop. The workshop PR 168 content is not reopened; any change to it goes in these PRs and is named.
