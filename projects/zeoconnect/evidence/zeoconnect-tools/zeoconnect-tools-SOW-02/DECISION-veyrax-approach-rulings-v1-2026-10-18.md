**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Author:** the Architect · **Input:** SPAR-A2-APPROACH-20261018.md (sha256 475cd03e), verdict SOUND WITH CORRECTIONS, on zeoconnect-tools' capability map 27ef6826 plus the addenda 16f73909 and 61538787

# DECISION: rulings for the VeyraX-equivalent implementation (priority 4)

## Rulings
1. **Licence (VeyraX is MIT, verified by spar-A2 against LICENSE sha 22dfe6df).** Four classes:
   - (i) Reading the code as a reference: allowed.
   - (ii) Reusing DATA (the seed.sql action catalogue, examples.yaml, component.json): allowed, with the MIT LICENSE text and a NOTICE kept beside the copied data, plus a provenance line naming the source commit.
   - (iii) A file-by-file port of client code: allowed, with the MIT header in each ported file. NEVER port auth, custody, token storage or secret handling; those are native ZEOconnect.
   - (iv) Dependencies (the 56 packages and the hosted services: Supabase, Redis, Upstash, Qdrant, OpenRouter): each one goes through the dependency checkpoint separately; nothing is approved as a group.
2. **No Docker applies to hosted MCP servers too** (the operator's 10-15 rule). C06 deploys as pomar environments or signed binaries, never as a container image.
3. **Rasa adapter (S1d):** DEFERRED until the rasa seat names the repo and base. If the repo is a RasaHQ repo, the RasaHQ manual-merge rule applies.
4. **Fixture for S1c:** the GitHub read-only source fixture (get_repository, get_issue), NOT the synthetic installed fixture. zeointegrations is PUBLIC, so every fixture comes from a public repository or issue: no org-private names, members, tokens or recorded private responses.
5. **The Broker repo stays quiet until the Gmail first download (M1):** nothing merges into rodriveracom/zeoconnect before M1 without the maintainer's one-line "paths disjoint". S1a's validator goes outside the Broker repo, preferably in zeointegrations.
6. **Durable content (a must-NOT, from the operator's decision v3 item 5):**
   - no capability deletes content automatically;
   - user data is deleted only on the user's explicit, logged act;
   - nothing in this program reads, indexes, moves or deletes dt-library or newsletter content;
   - no TTL, retention sweep or vector re-index removes source content;
   - C10's ingestion of Drive, Notion and Confluence indexes copies and never touches the source.
7. **Keys once, written into C02:**
   - (a) a user's own provider API key is entered once, in ZEOconnect WEB's custody flow only;
   - (b) bring-your-own LLM keys are ZEOconnect provider kinds, with no key box in WEB;
   - (c) org server keys only if already on zeoconnect-ops' inventory; otherwise the provider waits, and nobody asks the operator.

## The corrections zeoconnect-tools makes to the map (one revision)
1. Make slice 1 real:
   - S1c is the GitHub read-only package (done in 16f);
   - S1b is a catalogue over the providers REALLY registered in the Broker, with VeyraX's 80+ labelled "planned";
   - S1a is named a scaffold;
   - one sentence says the first live Broker call is S2.
2. Add the two missing rows:
   - agent token issuance and revocation: a user mints, names, scopes and revokes a token; the agent's call succeeds, then fails after revocation;
   - embedded auth for an app's end users.

   Move the 22 misfiled routes out of C05, and state landing and og as out of scope.
3. Stop claiming per-provider acceptance for every route. Instantiate it for the two GitHub operations now.
4. Give each C-row one "a reviewer sees ..." sentence, a visible behaviour rather than a process step.
5. Order S7 by waves:
   1. what is already in the Broker (YouTube, Bluesky, Kit, Workspace);
   2. the OAuth providers the org uses;
   3. api_key and no-auth providers;
   4. RapidAPI and finance last.

## Slice 1 may start
- **S1a:** after its mint.
- **S1b:** after its mint, with no pre-M1 merge into the Broker repo.
- **S1c:** after its mint and the merge of foundation PR 2 (c1634f2), under licence class (ii).
- **S1d:** waits on ruling 3.

None of these touches the newsletter path, a teaching seat or the operator.

## Mints (requested from zeo-rt)
- zeoconnect-tools (map revision and S1b);
- zeoconnect-ui (S1b surface);
- zeointegrations (S1a scaffold and S1c GitHub package, work_repo zeroemployeeorg/zeointegrations).
