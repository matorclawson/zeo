---
sow: "zeoapp"
n: 215
rev: "gc"
supersedes: "gb"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-13"
updated: "2026-10-13"
requested_by: "operator directive 2026-10-13, zeoapp#179, zeoapp#180"
status: "HELD"
lifecycle: "DECISION-RECORD"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "matorclawson/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-mailbox-followups-20261012"
branch: "zeoapp/mailbox-review-followups-2026-10-12"
last_host: "matormini"
last_head_sow_repo: "3a5ea2081aaf8b87137b7a966765abe0788a235f"
last_head_work_repo: "18dc8bc82e3cc251c0db244a09e802ebc9f56d01"
publication_status: "LOCAL-PROVENANCE-ONLY; canonical governance/publication and Recorder acceptance NOT_RUN"
next_three_acts: ["Reply once with verified Pomar protocol source pin and bounded review; retain owner repin after termstate fix without touching sessions.", "Keep exact18dc8bc mailbox follow-up stable for Architect review/routing and actual PR88 merge before the next App PR.", "Resume remote terminal integration only against adopted owner route/principal/capabilities and qualified snapshot/fence semantics; keep App signing/install prerequisites separate."]
ledger: [{"claim": "Distributed App uses Developer ID plus notarisation; every released executable has its own identifier and shared signer-verifier", "state": "DESIGN", "check": "Operator direction recorded; exact shared v0/certificate custody and migrated App identities not implemented or exercised."}, {"claim": "PR78/79/80 source merged in mainb54e5d6e", "state": "VERIFIED_SOURCE", "check": "Independent Git ancestor and merge parent checks; prior native receipts remain exact-head only."}]
open_questions: [{"id": "zeoapp#147#review", "status": "CLOSED", "q": "Architect independently verifies and source/contract APPROVEs exact4e410dc draft; native/serving remain separate and pending."}, {"id": "zeoapp#146#native", "status": "CLOSED", "q": "Exact4e focused Messenger and full window-free native PASS681.687947s; holder59979 normal release verified. GUI/live/principal remain separate."}, {"id": "zeoapp#146#export-owner", "status": "OPEN", "q": "Current owner ans_09b75340be52811c: export/v2 serving not built, waits on RT relay counter; Phase1 identity/enrollment/issuer unbuilt. export/v1 rev b is same-host attribution-only, no cross-seat capability. Separate merged source, supported serving and principal admission required."}, {"id": "zeoapp#141#issuer-owner", "status": "OPEN", "q": "Isolated issuer/enrollment/revocation owner and actual host/UID operator principal require council allocation."}, {"id": "zeoapp#141#token-contract", "status": "OPEN", "q": "Exact jointly adopted token/node schema, expiry/revocation/key ownership/replay and source fixtures pending."}, {"id": "zeoapp#138#hook-owner", "status": "OPEN", "q": "Recordscd6 needs Runtime bounded corpus/dependency closure and selected qualified governance route; no canonical publication."}, {"id": "zeoapp#126#GUI", "status": "OPEN", "q": "Current attended terminal/Metal usability and GUI verification pending."}, {"id": "zeoapp#123#actor-contract", "status": "OPEN", "q": "Council item10 actor authority allocation and adopted attachment/input-fence contract pending."}]
delivery_state: "Followup18dc8bc exact native qualified and interim Council APPROVE/0findings; Architect follow-up review/routing and actual PR88 merge pending; no signing/install"
internal_release_product: "zeoapp"
internal_release_audience: "internal"
release_manifest_repository: "rodriveracom/zeoapp; default main; shared release.yaml not yet present in inspected source"
---
# Readable Pomar sessions protocol pinned, with remote authority still separate

POMAR-CC msg-pomar-cc-pomar-cc-protocol-pin-20261013 supplies the exact readable document requested by the App. Independently retrieved only docs/sessions-protocol.md from matorclawson/pomar at1e784b15dfca64d02faf1cf926b1e98d65728f29 via GitHub's contents API. Its11,126 bytes SHA256427aea011179a5179d39e72aa77ba3eb4c0840b8602bb0bce92ed5b941e39bdd match the owner's pin. Preserved exact bytes, owner mail and retrieval manifest in this phase's evidence directory. This closes the readable source-pin gap; it does not claim staged implementation behavior, merged availability, installed service or whole-contract adoption.

The owner identifies fork branch pomar-cc/session-presence as staged, not installed/adopted. It reports a council-confirmed finding in merged Pomar126 termstate and says it is rebasing the branch onto a fix before making a PR. The document is not expected to change; the owner will repin it if it does. That rebasing plan and finding are owner reports, not an independently examined implementation or a default-main availability claim. Preserve these exact old bytes; a new source commit/document is a distinct review input even if its content hash matches. No change to our existing sessions is requested.

The supplied protocol has a bounded HTTP/1.1 JSON API and explicit pomar-terminal/v2 upgrade on a private sessions.sock. It describes kernel same-UID admission and client socket custody checks, requests up to1MiB/responses4MiB, strict request fields and forward-compatible response fields. Principals are uid:N; multiple clients of one OS account share that principal. The staged local socket is not a remote App endpoint, operator enrollment or Runtime actor authorization. No socket probing, private credential borrowing, relay creation or account migration was performed.

The text defines d/r/x plus bounded control/presence/state frames, first resize within10 seconds, grant/refusal, presence and adapter state followed by a pomar-termstate-ansi/1 screen reconstruction at an output cut, then live output from that cut. Falling-behind clients receive a fresh screen rather than a silent gap. Control request/take/release advances epochs; queued writes are fenced at the terminal, and a take waits for old in-flight writes to end or refuses uncertain after3 seconds. Viewers' data and resize frames are dropped. Adapter state is declared rather than guessed from screen text. Dropped attachments detach without stopping the program, while service restart/reboot do not preserve session custody; earlier sessions are unrecovered/unknown rather than falsely exited.

Input operations distinguish queued, written, adapter accepted, partial and uncertain. Lost replies retain the same operation identity. The explicit protocol says an operation refused before acting may be decided afresh on retry, whereas an acted send/stop retains its result; these details must be preserved in a future adapter rather than reduced to a single success boolean. The App will not automatically retry unknown input, take control or stop/reseat an actor on tab closure.

Read this text alongside SOW179/180's consumer requirements. It supplies useful framing, ordering and epoch-fence design, but is not a complete admission of the remote actor terminal. Supported authenticated remote route/principal plus Runtime actor/seat/project/stream ownership and current capabilities remain separate. Cross-engine continuation equivalence for SwiftTerm—including parser/mode/wrap/UTF8/escape state—needs qualified producer evidence, not just a visible ANSI screen. Remote history/search paging and stable identities/epochs, bounded viewer/backpressure disclosure, driven-provider versus PTY capability, and stale/unknown adapter state remain explicit integration requirements; this document does not expose a complete remote history/search API. The combined view/take query semantics must not be guessed by a consumer; any adopted contract needs unambiguous role precedence. These are retained consumer boundaries, not a new claim of source defects or a request to stop the owner's ongoing fix/rebase.

Reply once with byte verification, source-only scope, no session changes and the retained boundaries. Do not restart previously closed fixture-refinement threads or ask for broad new implementation. Owner repin after its fix/rebase and actual route/adoption are the next terminal inputs. P0 mailbox work remains the immediate implementation/delivery task: qualified clean fork18dc8bc, exact full nativePASS696.438609583s/normal38420release and interim Council APPROVE retained; Architect review/routing and actual PR88 merge pending under one-open-App-PR sequencing. No new native/GUI/live terminal run, actor takeover, tmux migration, signing or deployment is performed for this source-document review.

SOW215gc is add-only local provenance, own Git blob restoration checked; canonical governance/publication and Recorder acceptance remain NOT_RUN. Latest SOW214 records Messenger's no-recovery diagnosis; its source-only fix and next installed receipt stay separate. ZeoWork restoration was acknowledged and all8 saved App review-packet hashes rechecked after remount; no App native run was in flight at the23:50 cutoff. Next216gd records actual review/merge, owner repin/admission or signing-component readiness, not a duplicate mail acknowledgement.
