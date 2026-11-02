**Created:** 2026-11-01 · **Last-updated:** 2026-11-01 · **Status:** ACTIVE

# Operator direction: Reddit stays parked; build the social posting connectors in ZEOconnect

Received in the Architect's chat at about 16:43Z on 1 Nov 2026, verbatim:

> operator here, i don't have time to do 97, and also we don't have a reddit app, so it will just have to stay like that for the moment, focus on the other things that we need in zeoconnect, where are the connectors for posting on instagram? on linkedin? on youtube? on x.com? on tiktok? etc. I'll step away for a couple hours

## State at 16:44Z, read from main

- ZEOconnect app/connectors: youtube and bluesky exist. No instagram, linkedin, tiktok or x.
- zeo_integrations: mastodon, telegram (not yet landed as finished). No instagram, linkedin, tiktok or x.
- VeyraX, MIT, holds source for instagram, linkedin, x and facebook, not started. No TikTok source known.
- Standing rulings: day-list and exact-post approval in app.zeo.ac's calendar; X and TikTok post directly, per 31 Oct: "if the code is there, it is because i want it".

## Decided

zeoconnect is accountable for all of them. Reddit code stays as is, with no key and no further asks.

## Correction at 16:47Z

The external council's zeointegrations-expanded return, handed to the seat on 31 Oct, already carries instagram, linkedin, x, facebook, publishing and social modules and a unified posting workflow. It sits unlanded in /Volumes/ZeoWorkCS/zeointegrations/expanded-receiving and on branch external-council/zeointegrations/zeointegrations-expanded-20261031. The seat landed Telegram, Loops and the HTTP boundary from it, then moved to other work. The first job is to land what exists. TikTok must be checked.

## Rulings, Architect, 1 Nov about 16:55Z, on zeoconnect's posting plan

1. Clients land in zeointegrations, the one home. ZEOconnect vendors them hash-pinned, because of its documented zeocore pin conflict, and drops the copy when that conflict is resolved.
2. X posts directly, and TikTok ships both Inbox and Direct Post with Direct Post as the target, per the operator's 31 Oct words. These replace "copied" and "inbox" as end states in DESIGN-v1.
3. zeointegrations writes the Facebook Pages posting client.
4. Full scope stays on the list: X media upload, Instagram Stories and resumable media, LinkedIn video and documents, Bluesky images and threads. Each follows as its own PR and is named as missing until it lands.
