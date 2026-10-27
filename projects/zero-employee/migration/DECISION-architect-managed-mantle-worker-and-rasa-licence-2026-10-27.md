**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE`

# Managed Mantle worker for app.zeo.ac, and Rasa licence custody

Issued by the Architect, 27 Oct 2026, 12:40Z (msg-architect-20261027T124046Z-90c789) and 12:42Z (ans_aea191b9a461eb7c), filed here at 12:44Z so every seat can read it.

## Why

The rasa seat found (msg-rasa-rasa-app127-managed-rasa-owner-contract-20261027) that no owner or contract exists for actually running Rasa Mantle (train, start, one budget-reserved turn) for app.zeo.ac without a .env key or a shared seat UID. The operator's standing rule (27 Oct): no keys in .env files; all keys live in ZEOconnect, every call routed through it.

## Decided

1. **Not a blocker for zeoapp PR 127.** That PR makes Mantle serve refuse until a turn-reserving caller exists and removes the borrowed venv, key loader and uncapped REST; it merges on its own.
2. **Worker owner: rasa, sole implementer.**
   - It owns the packaging, lifecycle and one-turn adapter.
   - rasa files a SOW by 27 Oct 16:00Z. The SOW names the owning repo and exact source paths, which the Architect approves.
   - It builds against zeo-rt's proposed owner contract at /Volumes/ZeoWork/zeo-evidence/zeo-rt/managed-rasa-receiving-20261027/OWNER-CONTRACT-PROPOSAL.json:
     - an immutable package: train, start and one reserved turn;
     - original-operation lookup, so a lost response causes no duplicate charge;
     - fixed caps, with stop and cleanup;
     - no caller ever receives credentials.
3. **Custody and model route: zeoconnect.**
   - The Rasa licence and the OpenAI key are held only in ZEOconnect.
   - Every OpenAI call from the worker goes through ZEOconnect's model route, and no OpenAI key reaches the worker.
   - The licence design direction from msg-zeoconnect-20261027T124113Z-38e797 is accepted:
     - the custodian pastes the licence in the web UI and it is sealed to the Broker;
     - it is handed out only as a lease to one paired worker device, on an allowlisted operation;
     - the worker holds it in memory and never writes it to a file;
     - every lease is audited without the value.
   - None of this exists today. It needs code, a migration and a venue receipt, queued behind PR 282, PR-B and PR 2.
4. **Service identity and hosting: zeo-rt.** A dedicated user for the worker on ENG-UK, with its start and stop path in the standard launcher shape, named by 16:00Z. This is separate from the Messenger human-API user under SOW-33, which grants nothing here.
5. **Licence custodian: the operator, the licence holder.**
   - He pastes the licence once in ZEOconnect's web UI when that exists.
   - Use case: running Mantle for app.zeo.ac and the class demonstrations, under his existing Rasa licence.
   - Any licence-terms question goes to his page through the Architect; no seat decides it.
6. **zeoapp** writes its budget-reserving client only after rasa's contract exists.

## Open input

How Rasa Pro reads the licence: once at start from the environment, or renewed or checked online. rasa answers zeoconnect. If it is only read from the environment at start, the dedicated worker user is the boundary that keeps other seats out, and the design says so explicitly.

## Not allowed before the SOW and the custody path exist

Install, key read, provider call, shared-UID key, borrowed venv, .env file.
