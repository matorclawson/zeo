**Created:** 2026-10-30 · **Last-updated:** 2026-11-02 · **Status:** ACTIVE

# Operator direction: his todos in app.zeo.ac, not markdown

Given by the operator in chat about 21:24Z, verbatim:

> when is app.zeo.ac live? i want to see my todos there and that we can build that experience instead of dealing with markdown files

## State read 21:25Z

app.zeo.ac does not resolve from the Mac mini. ZeoApp's merged work is an authenticated read-only organisation chart and private review; PR 131, the planned-against-actual view, is a draft.

## Required, set by the Architect

Required date: Sat 31 Oct 12:00Z, first cut. Read-only: his todos from OPERATOR-TASKS.json, grouped by project, each with its one line to copy, behind his ZEOconnect sign-in, reachable on his phone. Buttons come after. Forecast and missing pieces come from zeoapp; this date is a requirement, not a promise. If it is infeasible the conflict comes to him at once.

## Operator, about 21:32Z, verbatim

> i want that we really focus on having app.zeo.ac live, because then we can really see all that we've been building in one place and really have a good experience there. As we want to have a great experience and a great UI, i assume that we must use a typescript framework with state like next.js or similar, and as this is private and behinda firewall, we don't really care about loading times or seo or nice urls, etc, we want an experience that feels ultra native to compensate for not having currently our macos app live

## Architect's reading and rulings, 21:33Z

- The repository today is Python plus plain JavaScript and HTML, with no TypeScript framework. So this is a new front end on the existing service, not a rewrite of the service. Sources keep their records; no second organisational database.
- Stack: TypeScript and React with client state. Default Vite with TanStack Query, because nothing here needs server rendering; Next.js only if zeocore's existing cards require it, and zeoapp says which after reading them. These dependencies have my word; each still goes in the lockfile through the usual gate.
- "Private and behind a firewall" is taken as his choice of the private-network first cut: tailnet only, no public login, read-only, until ZEOconnect sign-in is on. He may correct this. It is recorded as a temporary exception to the rule that apps take identity from ZEOconnect.
- Native feel is the acceptance test: instant navigation with cached state, optimistic updates later, keyboard control, installable on his phone and Mac, no page reloads, honest freshness on every view. His eyes decide: one screen shown to him before a batch of screens.
- Order of screens: what needs him (todos), then SOWs per seat, org chart, calendar, PRs and costs, from the data files that already exist.

## Operator, about 21:35Z, verbatim

> also, it must be built around our idea of ephemeral UIs with the card system that we are building through zeoconnect, and so on. And yes, right now we don't need a real sign in, as this is only for me, and this is behind tailscale

So: no sign-in for now, Tailscale only, confirmed by him. Screens are built from the ephemeral card system; no parallel card system in zeoapp. The durable records stay in their owners.

## Card system, as read 21:37Z, and the Architect's ruling

zeoconnect holds no card system and does not recognise the term. The cards are zeocore's: intervention_card, a JSON contract with seven situations, gate passed at f31fa13e, not pushed because it waited on the Architect's word. No published schema or TypeScript types, no renderer, no release.

Ruling: zeocore pushes and opens its PR now, zeoreviewer reads it, and it adds the published payload JSON Schema plus generated TypeScript types to this slice. Cards are JSON over the wire. zeoapp holds the first React renderer in its own repository, consuming only those types; it defines no card shapes of its own. If a screen needs a shape the contract lacks, zeoapp asks zeocore to add it. Moving the renderer into a shared package is decided after the first screen works.

## Architect's ruling, 21:55Z, on the first look

The first picture and the first thing he opens must not wait on a Hetzner host, DNS or CD. Pictures: built and captured locally on the Mac mini, development placement, with no scheduler slot. First preview he opens: on the Mac mini over Tailscale's own HTTPS, a named temporary exception to the placement rule, read-only; the listener goes to the council as a quick read. Hetzner, app.zeo.ac and CD follow as the next step and stay the target. No peer-identity machinery is required for the first cut: he said no sign-in, only Tailscale.

## Operator, about 22:15Z, verbatim

> because the goal with our card system is that you will in the future communicate with me via app.zeo.ac but using json as we have in the todo and in that json there will also be ids for how your reply should be rendered, etc, and we will keep our idea of a productivity system with todos, etc as we have in the macos native app. And yes, i like the layout, we should keep the colors and style consistent with the zeroemployee brand, as we do with zeoconnect and zeroemployeeorg, you can see in zeroemployeeorg our brand tokens and similar

## Earlier the same evening, about 22:08Z, verbatim

> Regarding the react system, originally, we were doing this as html to keep all in python, but what's the point of building this if we aren't dogfooding it and consuming it? Ideally, for example, an approval should also be an ephemeral component that appears in app.zeo.ac, or other interactions, the logic with the respective key etc must live in zeoconnect, I wonder if the UI too, or this should be a separate repo? Or this is becoming too many repos? The problem with just html is that the interactivity is just too basic. However, ideally this library can also be consumed in rasa mantle, so i am not sure what is best

## What this sets

- Layout approved by him. Colours and type follow the ZeroEmployee brand tokens, as zeoconnect and the zeroemployee site do.
- Direction: the Architect's messages to him travel as JSON cards in app.zeo.ac, each naming how the reply is drawn. The productivity model of the native macOS app (todos and so on) carries over. Not built yet.
- Architect's decision on his 22:08Z question: no new repo. Format and React library in zeocore, moved there after the first screen works; approval logic and keys in ZEOconnect; zeoapp thin. Rasa Mantle's docs show text and buttons only, so reuse there means the format and our own front end.

## Operator, about 22:20Z, verbatim

> yes, let's do it like that, the react library in zeocore, approval logic in zeoconnect, app.zeo.ac is a productivity cockpit for the zeo with todos, calendars, projects and the health of the seats, org chart, and so on

So this is his decision now, not only the Architect's. app.zeo.ac's scope: a productivity cockpit for the zeo. Todos, calendars, projects, seat health, org chart and so on, each read from the owner's records; no second database.

## Preview exception terms, recorded by the Architect, 22:24Z

HTTPS 4410 on the Mac mini through Tailscale serve, tailnet only. Read-only, no login, as he ruled. Audience: every device the tailnet allows; there is no per-person or per-device audit. The browser keeps only the public app shell, never task data. zeoapp owns its listener and that one route, and leaves 4397 and 4398 alone. It ends when the Hetzner service replaces it, or Mon 2 Nov 12:00Z, whichever comes first, unless the Architect extends it in this file.

## Preview extension, recorded by the Architect, 2026-11-02T10:47Z

Checked at 2026-11-02T10:47Z: the preview at https://mac-mini.tail29b7b0.ts.net:4410/ answers 200 and is what the operator uses; app.zeo.ac does not answer, so no Hetzner replacement exists. Decide 36's stated default (stay on the Mac mini and extend) applies, as the operator has not answered it. Extended on the same terms (tailnet only, read-only, no task data in the browser, zeoapp owns only its listener and route): it ends when the Hetzner service replaces it, or Mon 9 Nov 2026 12:00Z, whichever comes first, unless extended here again.
