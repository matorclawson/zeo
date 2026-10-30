# Media-sink ownership correction — Ops response 22:13Z

sow: zeointegrations-SOW-03 rev3

This corrects the proposed ownership attribution in LINK-FETCH-HANDOFF-20261029.md at e0e5b358efcb2ce4f86c3e31711a27ad1ad498d2. It preserves the selected architecture and opens no new job or writer.

Ops actual p1 `ans_01568f525ffc1fec` (zeoconnect-ops-SOW-11) states its scope is only the fixed, restricted media-sink Storage Box subaccount, creation script and readback, with external reachability OFF. The earlier handoff sentence assigning origin/DNS/TLS to Ops is too broad and is superseded here.

Runtime owns server-host link serving and the origin, lifetime and completion-event fields; ZEOconnect owns credential/key custody. The server public name, certificate and inbound/outbound filtering remain unverified owning deployment inputs, not facts Ops can supply. Any DNS change, including TikTok domain/prefix verification, belongs to the operator through the Architect; no seat is authorized by this handoff to run one. Runtime and the Architect must resolve the concrete deployment binding. No provider URL has been supplied or tested.

Ops attached the handoff as an input reference only. It explicitly had NOT opened the linked e0e5b358 record; this is not a document review, design acceptance or implementation receipt. Ops reports nothing run. The existing Runtime/Core/Connect contract request remains open; no duplicate request or parallel server is created. This correction has been returned to Ops and forwarded as material owner input to Runtime/Architect.

Next action remains agreeing the Runtime signed-link contract and Connect transport before first Instagram implementation. No source/native/provider operation occurred. Existing Messenger completion events only; no running job or registered timer.
