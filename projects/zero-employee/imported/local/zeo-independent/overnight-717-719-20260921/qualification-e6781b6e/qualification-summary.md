# #717/#719 private-history evidence qualification

Published head e6781b6ecc1b4ff48f2e0214059622850438dd51, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, in https://github.com/rodriveracom/zero-employee/pull/138.

The organization store now offers non-mutating private-history evidence readers for ownership and bindings. Ownership evidence verifies canonical private records, contiguous epochs, exact claim identity and predecessor/state transitions across the whole retained chain before returning the head and a digest. Legacy ownership is explicitly marked and cannot invent missing seat or packet attribution; missing or ambiguous predecessors refuse. The reader streams claims in bounded batches.

Binding evidence verifies private canonical event files, exact filename/event identity and same-seat supersession/epoch continuity before returning the existing deterministic binding projection and a digest bound to the project and complete retained event set. Revoked or expired bindings remain visible as data. Binding-history processing retains its existing linear memory/time cost.

Both APIs require the caller's existing locks for a stable view, create no locks and perform no quarantine, repair or projection writes. They prove retained bytes and structural lineage, not external historical authorization, live endpoint/process custody or current permission. Existing mutation paths preserve their compatibility behavior.

The first gate rejected positive fixtures whose roots were not explicitly private. Corrected fixtures use canonical0700 roots and include a0755-root refusal case for both APIs; the production guard remains unchanged. Tests cover corruption outside the returned head, missing predecessors, wrong identity/key/epoch, cross-seat supersession, filename aliases, unsafe file modes, symlinks, hardlinks, public directories, cancellation, empty reads, legacy origin and absence of read-side mutations.

Full isolated zeoci qualification PASSED from 2026-09-22T12:21:20.762909Z to12:38:47.340994Z. Request e35984717f228695e94659c55e714a9da81b29f7e390bd80d899a34b44f509aa; plan ci-review-e6781b6e-v1; plan digest9e87348885d6c4198758f6bb2b2e2287189fe1ecbaa0c168d25fa08c913448a4. Source SHA256fc3cfc0ac3a04a03cc773939dc95dfbeaeb67cc6354f6a3d7c4f5e2497bdad9f. Signed output28967bytes, SHA256b4d0c46ee378a40204134b7a51e120140aef50cb55f9c8570d9bc455f16c4783.

Focused ledger/audit/history suite27.677s, actual managed socket7.830s, organization evidence/inspection/review suite8.472s; all other focused and repeated ruling tests passed. Thirteen race packages, six Darwin cross-compiles and make verify GREEN passed. Cross-compilation does not establish native execution acceptance.

Qualified signed-receipt readback and source/output digest and byte count matched. External retained-e3598471/guest.tar.gz SHA25627858ea9ffbbfcf0855d65deb628446008405c24be551e36c568fbf7db98f4b8: source matches, outcome0, worker28387bytes is exactly the signed output suffix. Preflight capacity, synchronized clock and pinned CLI/worker/image matched. Post12:39:19Z clock synchronized, guest agent lacks CAP_SYS_TIME, no running containers. Qualified retirement completed12:39:37.705769Z.

Receipt-bound PUBLISHED sha256:85307c4367f0e80384259eaf5467cba9d7b130b1a286f9c63e58931b8cb16408. Independent GitHub ref readback matches exact head. Authenticated Woodpecker94 is RUNNING for this head; GitHub reports pending:
https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/94/1
No terminal provider success or current-head runtime App attestation is claimed here. Prior head2f951872 completed provider93 SUCCESS; that separate result and failed ff05b4b6 fixture evidence are retained in v71. No retries or provider administration occurred.

Both issues remain incomplete. Admitted blocked/project queries, current actor/endpoint policy and full lifecycle projection/CLI/UI, scheduled distillation/boot/doctrine/mirror, production review integration, live settlement/correction/time/pricing/panels/retries and native/recovery/operator acceptance remain. The reviewed lifecycle lock order prohibits recursive provider/lifecycle admission inside the existing ledger read callback; the next-actor census must not promote historical bindings into live process authority. No merge, production activation or reserved operator act occurred.
