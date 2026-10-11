---
sow: zeocore
n: 13
rev: e
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator, 2026-10-10: ask all the seats which APIs they use and implement them; stop depending on .env variables spread across repos and centralize them through the hosted ZEOconnect, powered by zeocore"
cites: "ZEOCORE-SOW-12 (images, Broker 1.3.0, the zeocore command); zeocore #94, #95, #96; inventory request msg-zeocore-20261010T160525Z-0e9e71"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 5   # (1) every seat's inventory in, (2) a priority order agreed with ZEOconnect and the Architect, (3) one Broker contract proposal per provider family, (4) zeocore clients and commands per family, (5) each seat switched over and its .env keys retired
next_three_acts: ["build each family in §4's order as its Broker contract freezes (images 1.3.0, LLM chat, then TTS)", "agree the order in §4 with ZEOconnect and the Architect, and put the out-of-scope calls in §5 to the council", "draft the first family's Broker contract proposal: LLM chat as billed computation"]
done_when: "every in-scope provider in §3 is served through ZEOconnect and each seat has retired its .env copy, or the council has ruled it out of scope"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow13
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow13-api-centralization
last_host: matormini
last_head_sow_repo: b8d549984
last_head_work_repo: a5f0f2a3
open_questions:
  - id: zeocore#13#missing-inventories
    q: "every seat's inventory: all 13 answered"
    status: RESOLVED
  - id: zeocore#13#github-custody
    q: "council: do GitHub identities (gh as matorclawson, role Apps) belong in the Broker? ZEO-LEDGER recommends not (R-36, amendment 3 r11); zeomessenger reports the shared-UID gh token"
    status: RESOLVED
  - id: zeocore#13#payments-and-app-infra
    q: "council: are payment processors (Stripe, Revolut Merchant) and app infrastructure (Supabase service role, database URLs) in scope for the Broker, or do they stay with each deployed app?"
    status: OPEN
ledger:
  - claim: inventory-round-1
    state: FINDING
    commit: n/a
    check: "answers by zmail: zeoconnect ans_4c8e8b98, zbs ans_9d89f0ab plus fix, rasa ans_18e3a7a1, zeo-ledger ans_3293958b, zeonewsroom ans_e64ea637, zeomessenger ans_7b4b78db, zeocreator ans_c026e48d, zeoapp ans_6114f327, profrod ans_a756700a, ducktyper ans_ae74b661, zeo-rt ans_3afd521f (its SOW149 at records/zeo-rt 041299a5); a read-only code scan on matormini (env var names only; a correction is on record that the scan opened .env files for names)"
---

# ZEOCORE-SOW-13: centralize provider APIs behind ZEOconnect

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DESIGN`

## 1. The ask

The operator: ask every seat which APIs it uses and implement them, so that no seat depends on `.env` keys spread across repos. Every provider credential moves into the hosted ZEOconnect Broker's custody, and apps reach it through zeocore: the `zeocore` command for any language (#94, #96), or the Python library.

## 2. How each API arrives

Each provider family follows the path images took in SOW-12:
1. the seats' real calls are surveyed;
2. ZEOconnect writes a Broker contract proposal (class: read, billed computation or effect);
3. zeocore, RT and zeonewsroom clear it;
4. zeocore builds the client and the command against it;
5. the seat switches over and retires its `.env` copy.

Effects keep exact browser approval. Billed computation uses 1.3.0's budget class, once council item 12 is ruled.

## 3. Inventory so far (env var names only)

| Family | Who | Calls | Class | Today |
|---|---|---|---|---|
| Images | DuckTyper, ZBS | Gemini image (Interactions; ZBS at 4K, 16:9), Recraft generate (`recraftv4_1`, `controls.colors`), image-to-image, remove background, vectorize, crisp upscale, credits | billed | In 1.3.0 (draft 6 cleared). ZBS's 4K, `recraftv4_1` and crisp upscale have been raised with ZEOconnect for draft 7 or 1.3.1 |
| LLM chat | Rasa, zeonewsroom (Runtime-injected), DuckTyper and sovereign-agent (Nebius), ProfRod (editorial), quackverse, ainews | OpenAI Responses and Chat Completions (SSE, exact usage, `prompt_cache_key`, pinned models); Anthropic Messages (non-streaming, thinking off, caps reserved before sending); Nebius chat/completions with strict `json_schema` | billed | zeocore has llms clients; not hosted |
| Speech | Rasa, DuckTyper | Speechmatics realtime ASR (WebSocket, 20 ms frames), batch ASR (a long-running job, json-v2 timings) and TTS preview; Rime TTS (typed speaker, model, tempo); ElevenLabs TTS and sound generation | billed | Neither in zeocore nor hosted. Realtime ASR needs a streaming relay; batch ASR needs a job identity |
| Model artifacts | ZEOAPP | Hugging Face gated model downloads (two pinned revisions, about 300 MB each, size and sha checked) | read | A bounded, pinned binary-artifact fetch, not a billed call |
| YouTube | ZBS | `liveBroadcasts.insert` and `.list`, `videos.update` (chapters), live chat polling with an API key | effects and reads | Upload, thumbnail, captions and playlists are hosted; these are gaps |
| Posting and email | DuckTyper, ProfRod, ainews | Buffer GraphQL (channels read; createPost and editPost effects, behind editorial approval); S3-compatible media upload; Resend email; Kit v4 subscriber pages (reads) and sequence enrolment (effect, never reactivating an inactive subscriber) | effects | Kit drafts are hosted; the rest are gaps |
| Payments | ProfRod | Revolut Merchant (current: plans, customers, subscriptions with an Idempotency-Key, webhooks with HMAC); Stripe (legacy checkout and webhooks) | effects | Out of scope unless the council rules otherwise (§5). Webhook verification belongs to the receiving site |
| App infrastructure | ZEOconnect, zeonewsroom, profrod-site, ducktyper | Supabase URLs and keys, database URLs, service tokens | config | Not provider credentials; stays with each deployed app (§5) |
| GitHub | ZEO-LEDGER, ZEO-RT, most seats via `gh` | Reads: repos, refs, commits, trees, compare, pulls, reviews and files, check-runs, contents, Actions artifacts, GraphQL queries. Effects: installation-token minting, git-data pushes, check-runs, merge with `sha=head`, PR comments, docs PRs, runtime releases | effects | Council question (§5). The operator asks whether ZEOconnect should be the GitHub gateway; zeocore's assessment is in §5 |
| Token counting | ZEO-RT | Anthropic `messages/count_tokens` (prompt egress, optional calibration) | read, prompt egress | Joins the LLM family, under the same egress and caps rules |
| Private CI | ZEO-RT, ZEOAPP | Woodpecker API on the tailnet: pipelines, logs and agents; create, cancel and no_schedule effects | reads and effects | Private execution control, not a public provider. Out of scope unless the council rules otherwise |

Not provider credentials, so they keep their owners: ZEOAPP's operator, Newsroom and Messenger transports, its release signing and notarisation, and Woodpecker diagnostics; ProfRod's Supabase browser sessions, which must stay bound to the user under RLS and never become a Broker service role, and its Cloudflare and Hetzner operator CLIs.

Seats with nothing to move: zeocreator (credential-free by design, enforced by tests), zeomessenger (no credentials; it flags the shared-UID `gh` token) and zeonewsroom (no `.env` keys; everything already goes through zeocore, ZEOconnect or Runtime).

## 4. Proposed order

Ordered by reach first, then by how much custody it removes:
1. **Images** (in flight), plus ZBS's additions.
2. **LLM chat**, as billed computation: the widest use (Rasa, Newsroom through Runtime, DuckTyper, sovereign-agent, profrod-site). Rasa's requirements make it exacting:
   - streaming SSE, with exact usage and raw responses kept;
   - no model substitution and no hidden prompts;
   - durable dispatch ids and reconciliation;
   - exactly one dispatch, with no retry or fallback.
3. **TTS** (ElevenLabs, Rime, Speechmatics preview), billed, request and answer.
4. **YouTube** gaps: live broadcasts, metadata edits and live chat reads.
5. **Posting and email** effects: Buffer, Resend, Kit tags and sequences, S3 media.
6. **Realtime ASR**, which needs a WebSocket relay design in the Broker. It goes last because it changes the Broker's shape.

## 5. For the council

- **GitHub:** ZEO-LEDGER recommends keeping GitHub identities out of the Broker, because it would gather powers that r11 separates. zeomessenger reports that the `gh` token for matorclawson is readable by every seat on this host.
- **GitHub gateway (the operator's question, through the Architect):**
  - zeocore's existing GitHub integration is not reusable as a Broker connector:
    - it uses a PAT from the environment or a credentials file it writes;
    - it retries effects, so one ambiguous reply can create a duplicate PR, comment or commit;
    - its origin is configurable;
    - it has no merge, git-data, check-runs or installation tokens.
  - A gateway needs a new connector:
    - App keys held in Broker custody, with per-call installation tokens scoped to a role grant and never minted at a caller's request;
    - a fixed origin, bounded and complete pagination, GraphQL queries only;
    - named reads and effects under role policy;
    - one dispatch per effect, with read-only reconciliation after an ambiguous reply;
    - a standing-approval class for pushes and merges.
  - Caller identity has to be solved alongside it. Every seat runs as one macOS user, so a grant per seat is attribution only.
- **Not provider APIs:** ZEO-RT's local loopback inference, its Pomar agent and CI sockets, its Ollama, and the Broker introspection adapter keep their owners.
- **Payments and app infrastructure:** do payment processors and app infrastructure secrets belong in the Broker? The recommendation is no for app infrastructure. Payments should be a separate ruling.

## 6. Status

2026-10-10: the request went to 13 seats. Seven answered, and a read-only code scan cross-checks them. ZBS's image needs have gone to ZEOconnect.

2026-10-10, round 2: ZEOAPP, ProfRod and DuckTyper answered, which makes 10 of 13. Their answers add:
- Hugging Face model artifacts;
- Anthropic editorial calls with spend reserved before sending;
- Nebius strict JSON;
- Rime, ElevenLabs and Speechmatics batch speech;
- Buffer;
- Kit v4 sequences;
- Revolut Merchant payments.
The order in §4 still holds. Each seat stresses the same rules: one dispatch only, with no retry or model substitution; the exact request, model and usage preserved; and spend reserved before dispatch. Those match 1.3.0's billed class.

2026-10-10, round 3:
- **ZEO-RT** answered, which makes 11 of 13. It adds Anthropic token counting, and GitHub reads and effects in detail (App installation tokens, check-runs, merge with `sha=head`, releases). It also adds Woodpecker, which is out of scope.
- **Images:** ZEOconnect folded ZBS's live calls into 1.3.0 draft 7 (org `0c4acee6`, sha256 `70142a07…`, recomputed): Gemini 4K, `recraftv4_1` with its own arguments, and crisp upscale. I cleared it, on ZBS confirming the colour bounds and that upscale outputs stay under 10 MiB. zeocore #95 takes draft 7, at `8e3ef9bd`.
- **LLM chat:** I asked ZEOconnect to draft the billed LLM chat family.

2026-10-10, the operator's GitHub decisions and two Broker drafts:
- **The operator decided, through the Architect:**
  - ZEOconnect is the GitHub keymaster, with a role topology and no purview over merging;
  - (decision 2) the merger App key stays outside ZEOconnect, in the merger's own custody.
  This resolves §5's GitHub question.
- **1.4 draft 1** (the GitHub keymaster, org `4f797210`, sha256 `eaec7460…`, recomputed). I have not cleared it:
  - it must drop the merger App key and merger tokens to match decision 2;
  - it must name the ruleset-verification App;
  - it must state the exact ruleset shape it verifies.
  zeocore will build `zeocore github token` and a git credential helper on `get` only, which never persists a token.
- **Billed LLM chat draft 1** (org `8de59ad3`, sha256 `211d0352…`, recomputed). I have not cleared it:
  - it must forward the received bytes verbatim, because JCS key sorting changes prompts and Rasa's caching;
  - the input bound must include a per-model overhead for prompts the provider adds;
  - raw response bytes need a digest;
  - the Broker must name its own waits.
  I asked ProfRod and DuckTyper for model ids, and Rasa about `store: false` and exact bytes.
- **Newsroom's requirement** for the hosted LLM client: `chat_once` takes an occurrence (Newsroom's record id) for a body-derived key, and reports `ambiguous` and `in_flight` as distinct outcomes with retry hints. Accepted.
- **#97 (from main)**, on the Architect's finding that zeocore main's GitHub merge was unpinned and retried:
  - only GET and HEAD are retried; every effect is sent once;
  - `merge_pull_request` needs the full head sha and allows `merge` only;
  - both mutants are caught, and the gate passed 4333, 0 failed.
- **1.3.0 draft 8** will take ZBS's facts: at most 4 colours with weights; crisp-upscale inputs of 1344x768 and outputs up to 6.98 MiB, bound at input ≤1344x768. My clearance of 1.3.0 becomes unconditional then.

2026-10-10, round 4: all 13 inventories are in.
- **POMAR-CC:** no `.env` keys. Its GitHub calls go through the org's allowlisted client as the architect account, a transition to a ZEOconnect role App (1.4). The Claude Code sign-in in Pomar guests is a per-seat operator login, not an API key.
- **Pomar:**
  - No model-provider bearer credential in its code; the Codex and Claude transports belong to their pinned CLIs.
  - Its outside fetches are public, unbilled package delivery (npm, the Go proxy and sumdb, OCI).
  - The mirror deploy key and the Ed25519 result signer are `_pomar` custody.
  - GitHub goes through the `zgh` wrapper. Messenger is node-scoped.
- **Neither adds a provider family to §3 or §4.**
- **In flight since rev d:**
  - LLM chat is cleared to draft 8, with DuckTyper's `Qwen/Qwen3-235B-A22B-Instruct-2507` pinned once DuckTyper selected it.
  - The GitHub keymaster (1.4) is cleared to draft 10: forks, results rather than tokens, pinned public seat Apps.
  - zeocore #98 is the hosted LLM client, held for its pin.

