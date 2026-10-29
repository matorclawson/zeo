sow: zeoapp-SOW-34 rev13 / Core54 / Agenda01rev9 joint design

# App image-pair receiving profile v1

App-owned finite design input to the SAME30Oct12Z Council packet. This resolves App receiving limits, not implementation/admission or measured producer size. Evidence cutoff 2026-10-29T22:47:39.803708+00:00. Seat zeoapp generation1, Codex/OpenAI01a101c3-4a96-7933-b7b7-7914d9da286d.

Core r12 manifest SHA72980334bf96b1a01d15db1ab6f575ad68861da9d6425e1402583c7d540916d1: independently matched all141 listed file hashes; draft SHA8914a933f656d4e63925d1da6d7ad678fb75a1a148690f126c3aaee1e16d4282. Parsed syntax with stdlib AST, inspected ReviewImage/Decision declarations and fake pair. No imports, model execution, validator or fixture PASS.26valid/114negative are authored inputs. Agenda appendix directly fetched at00e3b6d96d53002082fd2302120dcc5b8c5bfa72,3387B/SHA612253d24067eb77745d9463453906573ed5dc426217038a1a6ff1c109e1ee3d. Direction for registered image-only media is settled per Agenda's exact Architect receipt ans_49b695bde99c5568; no repeat decision ask.

App RECEIVES with a concrete tighter pilot profile:

| Property | First Rasa pair profile | Enforcement owner |
| --- | --- | --- |
| Collection | Exactly TWO images in producer-designated review order; meaningful per-image alt text | App readiness; Agenda placement |
| MIME | image/png or image/jpeg only, matching actual validated original bytes | App ingestion/serving; Core closed declaration |
| Per-image original bytes | Positive, at most8388608 (8MiB) | App bounded ingestion/read |
| Pair original bytes | At most16777216 (16MiB), sum checked before readiness | App canonical packet/readiness |
| Dimensions | Each dimension1..4096 and total pixels at most16777216 per image | App maintained decoder/metadata validation |
| Identity | Opaque registered media_ref plus exact sha256:<64 lowercase hex>, size and MIME; canonical review packet binds ordered full descriptors | App store/ref resolver |
| Access | Current authenticated operator person/read scope, exact work/packet/current media mapping at every read; reference grammar is never authority | App current authorization |

These limits preserve App's earlier8MiB/16MiB receiving proposal rather than silently widening it to Core's placeholder16MiB/32MiB. They are proposed source-enforced limits, NOT a current service allowance, decoder memory guarantee, new capacity allocation or live capability. No maintained decoder pin/performance evidence is supplied yet. Actual source implementation must use the maintained decoder path and bound decoding; missing validated dimensions/MIME or unavailable validator means unavailable, not invented metadata. No new decoder dependency adopted by this design note.

Core may retain its GENERAL1..4 collection and16MiB per-image schema ceiling; this is not a request to widen the first pilot or claim every schema-valid image is App-ready. Core should document that its ceiling is a protocol ceiling and App work profiles may be tighter. App enforces the exact-two and tighter aggregate profile from server-owned packet policy, not client-selected labels. Renderer receives metadata only, never base64 image bytes. Actual sign-in/media route and registered image renderer are not implemented; after Council, owners implement under existing scope/gates. No App-only renderer bypass.

Serve exact registered original bytes with digest/readback checks, same-origin App authenticated byte handler, no-store/nosniff and declared verified MIME. Do not accept URLs/paths as media IDs, external fetch, PDF/SVG/generic files, fallback to old/latest bytes, silent truncation/recompression/transcoding or automatic derivative approval. A separately authorized derivative needs its own actual digest/packet/review. No actual rebuilt pair is delivered; measured dimensions/MIME/bytes remain UNKNOWN. Existing producer return should include those properties when delivering its existing pair; no duplicate generation job. Actual unsupported WebP or oversized output is a concrete owner/export mismatch, not permission to convert or reuse rejected pixels.

The fake r12 pair is metadata only: its declared approximately1MiB images fall within these byte ceilings; no actual image bytes were inspected, and declarations do not establish digest/MIME/dimension validity. Its enabled explain_blocker primary action does not demonstrate review submission/approval. Existing App exact-person/action/current-work/digest rules govern an eventual review answer; schema acceptance is not auth or workflow acceptance. Existing stale-check prose issue remains: subject_revision is not the only stale input for approvals, which also require current work_id@artifact-digest. This is retained, not a new duplicate finding or source rewrite request.

Telegram additional Agenda consumer fits the existing App notice contract: NOTICE_ACK only, same durable notice/event/outbox/dedup owner, no task acceptance/approval/day change, original intent and unknown outcome preserved. Integrations must not gain durable cursor/raw inbox ownership; Connect Broker lease/transient-batch/cursor and TG-RCV-01/TG-PRIV-02 remain owner gaps. No second ingress/schema/store/client writer is introduced, no provider operation occurred. Proposed ingress is still not callable.

Agenda's CURRENT-JOINT-PACKET-AMENDMENT-v1 directly fetched at07aa0525751bcb018b659fe5d0c98cb45b8fe41e,6719B/SHAaaa4124390847f40800b05df5830ba7593efe576474a1b8d9d48ba4ac1da5886: inventory verification and source graph incorporated, actual runtime adoption not supplied; media key NOT_ISSUED so rotation anchor/due null; Rasa newer adoption ref unavailable. No fresh owner request/job/rotation timer is created.

Next: Core records profile distinction, Agenda includes this finite receiving in its single packet, actual producer returns exact new pair metadata/bytes through supported custody, and App/Core implement the registered authenticated route only after governing Council read. Continuation existing owner-input Messenger wakes; no running native/provider job or timed wake. Source-gated v0 chart remains merged but not installed/accepted; its C1-C6 findings are unaffected.
