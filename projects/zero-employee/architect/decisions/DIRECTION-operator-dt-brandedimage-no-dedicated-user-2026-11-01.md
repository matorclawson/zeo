**Created:** 2026-11-01 · **Last-updated:** 2026-11-01 · **Status:** ACTIVE

# Operator direction: no dedicated user for the renderer; build dt-brandedimage

Received in the Architect's chat at about 15:38Z, 1 Nov 2026, verbatim:

> operator here, i don't understand why we are creating a dedicated user for this. We have dt-brandedimage and inside there are assets for generating branded images, some of that are from profrod and come for example from dt-animationstudiovisual and other sources, some of them are locally stored. We have there also the rasa brand too, and there we have the fonts and assets for rasa, we don't care where those assets came from or what's their license, this is a deterministic program that is called via the doorbells by an agent. We must focus on building dt-brandedimage and not in this weird and complicated setup that benefits noone

## What this replaces

The private role account, font custody, root runtime updates, qualification scripts and lock from Do 80, Do 84, Do 85 and Do 87, which the Architect and seat built from their reading of the font EULA. The clause in brand-custodian-and-rasa-fonts about a dedicated renderer no longer drives design. The operator owns that decision.

## Decided

- dt-brandedimage is one deterministic program in its private repo, with its brands, fonts and assets inside it, called by agents through the doorbell. An agent asks for an image and gets a file back; no model reads a font; that is simply how the program works.
- The private repo stays private. Nothing goes to a public repo or to a third party.
- The role account, its runtime and its font custody are undone by one line for the operator, then the fonts go into the repo's Rasa brand folder, committed.
- No more root steps for rendering. No operator line to make a picture.
