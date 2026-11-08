**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `ACTIVE` (inventory started; where the code lives awaits the operator's yes)

# Operator direction: one agentic command entry point ("doorbell") per property

Received in chat at about 22:40 UTC on 28 Oct. Verbatim:

> the debacle of using profrod brand in the rasa community newsletter, and the other event of using similar but low quality not-fully branded images for the profrod newsletter show that by now we have a very complex system with too many moving pieces and is very easy for an agent to get lost, not identify what it needs and just create something from scratch, what we need instead are agentic cli entrypoints or doorbells for each of our properties, where we list there what it is possible to do, for example for profrod we can create a comic slide, or an animated episode, or a social media hud, or a newsletter, or a branded diagram, or an article, or a note, or a course, or a newsletter, etc, all that we expose it in the cli and as you see, this connects multiple projects or repos, the profrod-site, but also dt-animationstudio, etc So when an actor is tasked to do something for profrod, take for example the newsletter, it has that entry point, that entry point guarantees that all will go according to plan, that everything will be fully branded and then the actor can focus on the content and the actual deliverable and not try to recreate anything or make sure if it is following the brand, or if it missed a field, etc. Same for rasa-community, and of course that will be the case for zeroemployee.org, aiproduct.engineer and basically any other website that we build. Thus. the very first step should be that we do an inventory of all the type of content pieces and elements that can be created respectively and of the systems that we have for authoring, and we should map that, such that then we can create those agentic clis that serve as doorbells. Logistically, we have to think where will the code will live, in which repo, etc. In a sense, we already do this a little bit with our makefiles, but the makefiles are project/repo specific and also they are just a way to bundle the cli calls of a project, here the idea is rather about properties or brands that make use of multiple tools. Thus, think about it and make your suggestion in the todo

## What exists today (read at 22:42Z)

The DuckTyper engine already has a `dt` command with 128 commands, `dt commands --json` as an agent catalogue, and a generated CAPABILITIES.md. It also holds brand files for profrod and zero-employee; on GitHub main, edca0103, there is no Rasa brand yet.

The gap: those commands are organised by tool (render comic slides, render a HUD), not by property and deliverable. They also stop at the engine's edge, while the profrod-site renderer, the newsroom and Loops sit in other repos. So an actor has to assemble a deliverable itself, and that is where both incidents happened.

## The Architect's proposal (for the operator's yes)

1. **One menu per property, one command.**
   - `dt <property>` lists what can be made for that property.
   - `dt <property> <deliverable> new` makes one, for example `dt profrod newsletter new`, `dt profrod diagram new` or `dt rasa-community newsletter new`.
2. **Each menu entry is a recipe:**
   - the required inputs, which it asks for and refuses without;
   - the brand profile it locks;
   - the existing tools and repos it calls, in order;
   - the checks it runs: brand side by side, proofreader, phone size;
   - where the result lands.
   An item not on the menu means stop and ask for a new entry, never build from scratch.
3. **Where the code lives: the DuckTyper engine.** It already has the `dt` command, the agent catalogue, the brand files and, from tonight's ruling, the figure module.
   - Each property gets one menu file beside its brand: `brands/<property>/menu.yaml`.
   - Content stays in the property repos. The engine calls their existing commands through a declared contract and never copies their code.
   - Seats still enter through `zeo`; `zeo` forwards to `dt`.
   - Rejected: menus in zeo (it is infrastructure and has no brands), and one command per property repo (duplicates brands and tools; Rasa has no repo of ours).
4. **First step, started now: the inventory.** One table per property listing:
   - each deliverable, in plain words;
   - where it is published;
   - who makes it today;
   - which repos and commands are used, in order;
   - which brand files;
   - the required inputs;
   - the checks before publication;
   - known failures, with dates;
   - whether one command does it end to end today.

## Times

| Delivery | Owner | Due |
|---|---|---|
| Inventory rows | each seat | 29 Oct 12:00Z |
| Inventory rows | profrod-ops and zbs (class day) | 29 Oct 16:00Z |
| Assembled map, filed | ducktyper | 29 Oct 18:00Z |
| Design (menu format, contract with other repos, first two entries: profrod newsletter and profrod diagram), to council and the operator's page | ducktyper | 30 Oct 10:00Z |

## Addendum, about 22:50 UTC: the operator doubts the engine as the home; revised proposal

Verbatim:

> Regarding on where the code should live for that cli command, i am not sure. I agree that this could be "dt profrod" but at the same time, what about rasa? dt rasa? and also ducktyper is dt-animationstudio, that cli is currently only for the animationstudio, it would be strange that we store there the logic for creating a newsletter, or for creating a new article for the profrod-site, same for example for anything rasa related, it does feel like we might need to have a dedicated repo somewhere? I don't know, maybe one repo per org a cli repo? or I don't know, I am afraid that the actor gets confused or again, it can't find by default and then goes and invents something

The Architect agrees. The engine is the animation studio's tool, and a newsletter or a site article does not belong there. The earlier proposal (menus beside the engine's brands) is SUPERSEDED by this one:

1. **One dedicated private repo for all properties' menus,** not one per org: an actor must find it in one place, whatever the property. One folder per property (profrod, rasa-community, zeroemployee, aiproduct-engineer). Each holds:
   - the menu;
   - the recipes, one per deliverable: required inputs, the brand files to lock, the steps that call the existing tools in their own repos, the checks, and where the result lands.

   A working name is `rodriveracom/doorbells` (private repos live under rodriveracom).
2. **One generic command in zeo runs any menu,** for example `zeo make profrod newsletter`; `zeo make` alone lists the properties. zeo stays brand-free: it only reads a menu, asks for the inputs, runs the steps and checks, and refuses anything not on a menu. Every seat already enters through zeo, so nothing new has to be found.
3. **Finding it by default, and not being able to invent:**
   - every seat's boot text gets one line: "anything made for a property starts with zeo make <property>";
   - step 2: the renderers, the newsroom and the mail tools refuse a branded job without a ticket from zeo make, so an invented path fails loudly instead of shipping;
   - the council checks that branded deliverables carry a ticket.
4. **Owners:**
   - zeo-rt builds the generic runner;
   - ducktyper leads the menus, with each property's seat;
   - the inventory continues unchanged.

   The design is due 30 Oct 10:00Z, from ducktyper with zeo-rt, for the operator's yes.

**Figures, same message:** the operator keeps the chalk numerals ("we never defined I ... We do want that all looks very in-universe and consistent"); the serif-numbers variant is cancelled. His question on the title font was sent to ducktyper: the title is Fraunces, the brand's display face, but the site's figures may set no Fraunces inside images.

## Addendum 2, about 22:59 UTC: decided by the operator

Verbatim:

> I agree, we can call it doorbells and it has access to all our properties and projects, and it should be action oriented, for example, for sending a message via zeomessenger, there should not be a zmg send or similar, but rather something such as zeo send message or similar. I don't know if this is a good idea but my impression is that an actor should not know which systems are behind, an actor should rather have abstractions that represents specific actions and outcomes, and yes, we can have it with zeo as the entry point command, i agree. Thus, one repository, and i don't know if make as the only verb, we don't want that this is a massive deep tree, we should have zeo + other verbs i would assume, or what works best for agents? regarding who owns aiproduct.engineer, this is a separate org and right now it has no seat, but we will create it

**Decided:**
1. The name is doorbells: one repository covering all properties and projects.
2. zeo is the entry point.
3. Commands are action- and outcome-oriented. The actor does not know which system sits behind them (`zeo send message`, not zmsg).
4. aiproduct.engineer is a separate organisation; its seat will be created.

**The Architect's recommendation on the verb shape (for his yes):** a shallow verb plus thing, never deeper: `zeo <verb> <thing> [--for <property>]`.
- **A small fixed set of verbs, listed by `zeo` alone:**
  - `make`: newsletter, diagram, comic-slides, episode, hud, article, note, course;
  - `send`: message, test-email;
  - `review`: proofread, brand-check, council;
  - `publish`: approved items only;
  - `find`: paper, source, record, message;
  - `file`: a decision or report into the org;
  - `status`: where something is.
- **Property:** a required `--for` on branded work, asked for when missing.
- **Behaviour of every command:**
  - help with one example;
  - `--json`;
  - asks for missing fields;
  - `--dry-run` shows the steps;
  - every refusal names the next step.
- **Why:** agents choose well from a short, flat, self-describing list and generalise verb-plus-thing across properties. A tree of properties times deliverables grows deep and is where they get lost.
