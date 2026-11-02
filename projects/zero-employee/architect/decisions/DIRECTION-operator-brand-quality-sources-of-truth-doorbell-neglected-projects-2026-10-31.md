**Created:** 2026-10-31 · **Last-updated:** 2026-10-31 · **Status:** ACTIVE

# Operator direction: brand quality with single sources of truth; expand the doorbell; neglected projects

Recorded 05:39Z by the Architect. The operator, about 05:37Z, verbatim:

> operator here, i'll step away a few hours from the computer. I want that we focus on dt-brandedimage and in our dt-proofreader, we have suffered so many embarrassaments because our content is low quality or not on brand, we need to make sure that we have there single sources of truth that other seats can rely on. Also, we need to continue expanding the doorbell, we don't have everything there. Plus, there are projects that have gone completely ignored: sovereign-agent, zeoerp, dt-library just to name a few

## What I read at 05:39Z

- rodriveracom/dt-brandedimage gold has only its first commit. Its work lives in the seat's folders. Not a source anyone can rely on yet.
- dt-proofreader: merges to 30 Oct 22:42Z; its README still says its checks are not a verdict.
- doorbells: design and catalog merged 30 Oct; 97 inventory rows, none executable; no working command.
- sovereign-agent: last merge 27 Oct. zeoerp: gold has only its first commit, 24 Oct. dt-library: merging, last 31 Oct 03:11Z, and still cannot admit this week's news or his tweets.
- The org chart's last_mail column is wrong: it shows seats that mailed me today as 80 hours silent. dt-brandedimage-maintainer is NOT-IN-REGISTRY while running. So the chart cannot find neglect yet.

## Decisions by the Architect

1. **dt-brandedimage:** the single home for static branded image logic, in gold, not in a seat's folder. One brand pack per property, by reference and hash to each property's rule source. It emits the sidecar; re-render must give the same hash.
2. **dt-proofreader:** custodian for all properties, visual and editorial. It owns one source-of-truth map: per property and per fact (logo, fonts, colours, voice, templates, cast, approved examples), the one place it lives. It points, never copies. Its verdict is by program, proved on real history: what he or a brand team rejected fails, what was approved passes. Every new rejection adds a case. Taste stays his. No added reviewing seats.
3. **Nothing visual or editorial reaches him or an outside team without that verdict,** once it exists; until then say plainly that it has not had it.
4. **Monday's Rasa newsletter** is not moved or disturbed.
5. **Doorbell:** every deliverable a property really uses becomes a working command, ranked by real use, with a named refusal when something is missing. Owner and first list due today.
6. **Neglected seats start now.** Each sends a one-page state and first delivery with an estimate. zeocontrolling produces the full neglect list from merges and SOWs, not from liveness.
