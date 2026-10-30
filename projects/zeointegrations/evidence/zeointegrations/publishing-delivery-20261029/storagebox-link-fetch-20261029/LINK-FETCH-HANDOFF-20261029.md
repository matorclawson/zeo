# Storage Box link-fetch handoff — 29 October 2026

sow: zeointegrations-SOW-03 rev3

Seat zeointegrations; actor Mator Clawson / Codex, session 01a149cf-0362-71e0-a3b6-0bb805c9c077. Evidence cutoff 22:10Z. This is a researched integration handoff and execution checkpoint, not an implemented server, tested client or live publishing result.

## Governing decision and usable result

Operator chose Storage Box zeo-backup-fsn1-01, u694405, FSN1 as the temporary media sink. The 21:58Z primary is `msg-architect-architect_dir_storagebox_sink_215828`; shared direction SHA256 b9a0acc475486c00c4d6a40251ed756f57cd4b068428999519568a0ffe766a4d. Architect's later `msg-architect-architect_mediasink_decisions_220147` at 22:01Z controls the following changes:

- External Box reachability stays OFF. Studio stages one-way over tailnet SFTP to a per-show inbox on the Runtime server host, layout `<show>/<job_id>/`, with a device-specific tailnet rule. Only the Hetzner server host talks to the Box. Studio holds no Box credential.
- A dedicated media-sink subaccount is restricted to its own directory and cannot reach backups. Its SSH key is generated without echo and held in ZEOconnect. Connect proposes per-run handoff versus performing the copy itself; no resting host key file.
- Runtime deletes after platform confirmation, with a seven-day backstop and readback. The Box has no lifecycle. Deleted media remaining in daily snapshots up to seven days is explicitly accepted. The seven-day backstop is now a decision, superseding the earlier proposal; unresolved policy for pending jobs at that deadline must be made explicit.
- Runtime owns the per-show size cap and refusal test. Ops delivers plan Friday 08:00Z, script and fake check 10:00Z; operator runs subaccount creation Friday 19:00Z after Council read. Studio's fake-tested staging PR is due Friday 18:00Z.

Integrations owns consumers of Runtime's short-lived signed HTTPS asset links. This handoff gives Runtime and Ops the provider requirements to design that endpoint without making the Box public. No staging, provisioning, network fetch, provider write, deletion or source edit occurred in this cycle.

## Provider requirements supported by primary sources

| Consumer | Confirmed media path | Implication for Runtime |
|---|---|---|
| Instagram Reels | Create container with `video_url`; Meta fetches accessible URL. Container processing and publication are separate. | Keep the immutable video available throughout ingestion; HTTP success is not a published Reel. |
| Threads images/video | Container receives `image_url` or `video_url` on a public server. | Same ingestion distinction; determine lifetime from qualified processing flow, not a guessed common TTL. |
| Pinterest images and video cover | Image Pin accepts `image_url`; video is registered and pushed to provider upload URL, then referenced by media ID. A cover can use `cover_image_url`. | Serve image/cover where selected. Do not classify all video bytes as URL-pull. |
| Google Business Profile local-post photo | LocalPost media supports source URL; general MediaItem also distinguishes source URL from upload data reference. | Include this consumer in endpoint planning; do not infer video support merely from an enum. |
| TikTok inbox upload, conditional | URL-pull requires verified domain/prefix, HTTPS, no redirect, URL availability throughout download; task timeout is one hour after initiation. | Origin ownership affects deployment. A generic five-minute link cannot cover the documented maximum. Preserve inbox-upload-or-skip instruction; no internal Direct Post app. |

Evidence: Meta's [Instagram collection](https://www.postman.com/meta/instagram/documentation/6yqw8pt/instagram-api?entity=request-23987686-3fe78620-2258-44b6-893f-42d76c7200d7) and [Threads collection](https://www.postman.com/meta/threads/documentation/dht3nzz/threads-api?entity=request-34203612-b3b2c12a-7ce6-4d86-a3c6-6d31e3b66ea1); Pinterest's [create boards and Pins](https://developers.pinterest.com/docs/work-with-organic-content-and-users/create-boards-and-pins/); Google's [MediaItem reference](https://developers.google.com/my-business/reference/rest/v4/accounts.locations.media) and [LocalPostMediaItem RPC reference](https://developers.google.com/my-business/reference/rpc/google.mybusiness.v4); TikTok's [media transfer guide](https://developers.tiktok.com/doc/content-posting-api-media-transfer-guide) and [inbox upload guide](https://developers.tiktok.com/doc/content-posting-api-get-started-upload-content).

These establish supported paths, not selected API version, app permission, granted account or installed client. Instagram login route/version still needs agreement; Facebook-login examples must not silently define an Instagram-login implementation. No numerical Instagram/Threads processing lifetime was verified. TikTok app/user `video.upload` authorization and domain verification are prerequisites, not evidence of an existing connection.

YouTube, Mastodon, LinkedIn, X and Bluesky have server-byte upload workflows; this handoff does not require signed public URLs for those baseline routes. Facebook's optional hosted-media route needs separate qualification if selected. Substack's unofficial media-fetch behavior is unproved here. There is no blanket twelve-provider implementation claim.

## Proposed boundary for agreement before client implementation

The following are concrete requirements, NOT a new shared schema or a claim that Core has implemented one.

Studio seals media before the publishing approval step: opaque asset reference, show/job identity, byte count, MIME and SHA256. The server binds that seal to immutable bytes in the isolated media directory. If Storage Box lacks a native object version, the owning design must define logical generation/currentness; an ETag is not content proof. Runtime owns the read-only HTTPS origin, signer, expiry and fetch receipts. Ops owns origin/DNS/TLS and subaccount/key custody with Connect. Integrations consumes the approved link and reports provider processing/publication results.

Bind the asset to intended platform/account/job, current authorization and the approved media digest. A signed URL is a bearer capability, not publishing authority. Never put its secret query in logs, exceptions, PRs, receipts or messages; use opaque asset ID/digest and redacted origin in diagnostics. No arbitrary URL, local-file, internal-service, backup-path or redirect fallback. TikTok's selected origin/prefix must satisfy its ownership check.

Issue a capability when the approved job dispatches, after any approval hold. Runtime must offer a lifetime that covers the selected platform's complete ingestion interval. For TikTok URL-pull that includes its documented one-hour download window plus explicitly agreed clock allowance. Other lifetimes remain to be qualified; no invented common number. Renew only for the same immutable asset under current authority, respecting cancellation and the existing job's identity.

Core and Connect must agree how expiring URLs join closed Broker arguments, approval digests and idempotency. Do not silently omit the URL from an intent hash or generate a new publish key when its predecessor may have succeeded. An ambiguous provider write requires reconciliation of the original operation, not blind creation of another container/post.

“One fetch” should mean one bounded provider ingestion job, not necessarily one HTTP request. Runtime should qualify HEAD, GET, byte ranges and bounded repeat reads for the chosen provider flows. This is a compatibility proposal, not a claim that each vendor requires HEAD/Range or that any endpoint supports it today. TikTok's no-redirect rule is documented. Serve the same bytes for the capability lifetime; no directory listing or caller-controlled path traversal.

An HTTP 200, first GET, completed upload or accepted container is insufficient for cleanup. Record the provider media/container ID, intended account, processing outcome and publication result separately. Delete only after all referencing jobs have confirmed, or under the approved seven-day backstop. At the backstop, pending/ambiguous jobs must become explicit retained outcome records and unavailable-source failures as applicable; do not silently resume against deleted bytes. Runtime owns deletion readback and snapshot-retention disclosure. No new retention implementation is claimed.

## Existing code and precise remaining inputs

Core's final message `ans_fcc1d2667a08c973` reports its sole-writer candidate d3c9729b/tree e488995f, not pushed/gated/merged. Its YouTube-only MediaSource/ObjectReader binds store/key/version/size with hash checks before opening an upload session. It does not define signed HTTPS, expiry, receipts or a neutral shared asset type. We preserve that writer and do not present its candidate as an installed Storage Box reader. Any neutral Core contract requires its owning design/scope, not a duplicate type hidden in this client.

Ledger issued SAME SOW-03 rev3 at [immutable issuance](https://github.com/matorclawson/org-zeroemployeeorg/blob/dc988af296e518bc0e9efa495a4c23f265181584/projects/zero-employee/evidence/zeo-rt-ledger/issuer-unblocks-20261019/zeointegrations-SOW-03-rev3-StorageBox-Instagram-exact8-full-issued-20261029.json). Full inner prose was read: 25,968 bytes, SHA256 d2d14649bf5c1056e94b2d475a35c6b9855526f5aa4a57d98f2e574339061151. It authorizes first Instagram seven new package/test/doc files plus coordinated root NOTICE attribution only. It requires Core/Connect/Runtime agreement before implementation. No SDK, dependency, server, signer, credentials or Threads code is allocated. No isolated Instagram source claim or native job has yet been started.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Link-fetch handoff | Researched, written | This record and cited primary docs | Agree consumer/server boundary | Integrations + Runtime/Core/Connect |
| Media sink and staging | Operator-selected; implementation unknown | Architect 22:01 decision | Restricted subaccount, inbox, per-show cap, copy and cleanup/readback | Ops/Runtime/Connect/zbs |
| First Instagram client | Exact scope issued; no source edits | SOW-03 rev3 full issuance | Agree interface; register isolated claim; implement fakes then admitted exact-head gates and independent review | Integrations |
| YouTube seam | Peer-reported candidate, not merged | Core final pointer above | Preserve sole-writer qualification/integration | Core |
| Publishing operator page | Integrated record, not installed workflow | [PR1585 main page](https://github.com/rodriveracom/org-zeroemployeeorg/blob/31b132a507a02893e1235f1ef948ef6eebd755a9/projects/zeointegrations/evidence/zeointegrations/publishing-delivery-20261029/operator-page-20261029/PUBLISHING-OPERATOR-PAGE-RECONCILED-20261029.md) | Remaining app/consumer gaps stay explicit | Named owners in page |

Acceptance for the first source slice: fake transport cases for expiry, wrong account/platform/asset, changed digest, URL/origin/redirect refusal, redaction, processing failure, throttle, timeout and ambiguous-write nonduplication; exact-head admitted ENG setup/full verify/Python floor; normal independent review/Architect signature/merger. Server integration additionally needs mid-download expiry, range/retry, clock skew, two concurrent platform references, confirmation-before-cleanup, cap refusal and deletion readback tests owned by Runtime. No live provider verification is authorized or performed here.

## Delivery and continuation

This cycle supplied actionable provider inputs and obtained finite Instagram source coverage. The sent coordination request is `zeointegrations-storagebox-link-fetch-handoff-claim-20261029T2200Z`; Ledger request `zeointegrations03-storagebox-first-instagram-scope-20261029` is now resolved by actual rev3 issuance. Core's pointer is read-only input, not acknowledgement of a new contract. Runtime's actual signed origin/route/lifetime/receipt interface, Connect's injected transport and renewal/intent contract, and Studio's sealed-asset handoff remain unanswered inputs.

Next concrete delivery: reconcile those owning interface inputs into the first Instagram source proposal, preserving YouTube priority, then implement within exact8 once agreed. Join Ops/Connect's Friday 30 October 10:00Z plan checkpoint with this provider matrix; this is a coordination target, not a promise of installed publishing. Existing Messenger completion events provide continuation; no actor job, timer or new native execution is registered. If the owning interfaces remain absent, the exact dependency is Runtime/Core/Connect agreement, not another general Council permission vote.
