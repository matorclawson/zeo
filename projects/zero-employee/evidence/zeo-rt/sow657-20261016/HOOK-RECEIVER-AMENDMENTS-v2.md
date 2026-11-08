# SOW657 hook receiver v2: Council amendments accepted

This adds to HOOK-RECEIVER-PROPOSAL.md at d78de7635e9f3f96b0b1f92a85ad3e8d18a8ec8d.
Council zc-rt657-receiver-design-v1 / ans_5451760f5d04e1cf confirmed the design
with these amendments. Architect ans_ae4f1eb7318fc96f confirms author/receiver
scope and directs656 next after this review. No implementation, command,
installed profile, publisher grant or live hook is implied by this note.

1. R1: the receiver persists attempt nonces in a bounded store across proxy
   and receiver restarts. Retain them through the whole accepted request
   window, then expire them. Requests outside that finite window are refused;
   restart or expiry cannot turn an old request into a new accepted invocation.
   Capacity or persistence failure refuses intake. Fixture: accept attempt,
   restart receiver, replay same attempt -> refusal. Never rely only on an
   in-memory set. Source implementation must publish exact storage/window/cap.
2. R2: the receiver independently enforces the same closed input profile as
   the pure adapter. Refuse untracked nonignored paths, `.env`, `.env.*`, local
   npmrc, copied node_modules, dist, .astro, .netlify and generated OG outputs.
   Freshly install under the bound lock digest and regenerate derived assets
   from frozen source. Use distinct empty owned user/global npm configuration
   and a declared environment. Publish exact approved class profile id/digest;
   absent or unapproved profile returns INPUT_PROFILE_NOT_READY. A canonical
   transitive input or public template that conflicts with this rule requires
   an explicit reviewed class-profile decision; there is no implicit exception.
3. R3: name setup egress and actual enforcement. Registry-only installation
   may be claimed only if enforced; a lifecycle script is not fenced by an npm
   registry setting. Current ordinary657 accounting provides no kernel/egress
   isolation. Canonical site hooks that make public link reads are NOT offline.
   A future profile must name its genuine network scope/limit and any required
   receiver boundary; never use environment variables as proof of isolation.
4. R4: the activation record explicitly names that any process under the same
   author OS user can submit for an admitted class. Seat/SOW/digest fields do
   not authenticate independent principals. Record bounded pending/attempt and
   per-job CPU/RAM/scratch caps, the existing transport binding, installed tool
   and profile pins, result/replay refusal and owner native custody procedure.

Rasa owns the agreed pure internal/sitehook request/result validator and tests;
Runtime owns finite execution, transport, activation and review. ProfRod may
contribute its profile/recipe/fixtures against the SAME immutable schema after
Rasa returns its actual source artifact. Planned Runtime paths in the first
proposal are not evidence of an implemented JSON file. No duplicate receiver,
auth, replay database or arbitrary SSH surface is authorized.

Explicit future actual Git commit on ENG503 would preserve canonical Husky
entry/bodies, exact initial HEAD/index/tree and allowlisted staged paths and
public author metadata; unexpected generated content requires owner review
and a new exact-tree gate. Normal Mat push keeps existing owner credentials
and requires a fresh source-bound remote canonical pre-push round-trip. No
current automatic dispatcher or authenticated ENG GitHub route is asserted.

This completes the requested design clarification only. Runtime641 managed
source publication remains held. Implementation/adoption of the real hook
receiver is separate queued work after the operator's656 observer priority.
