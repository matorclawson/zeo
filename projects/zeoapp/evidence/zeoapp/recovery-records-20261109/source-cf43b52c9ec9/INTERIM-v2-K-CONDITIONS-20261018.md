sow: zeoapp-SOW-32

# v2 agreement: advisory export and trusted checkpoint

Architect ans_4052ab9c562da800 confirms the two-host contract matches his ruling.
Council zc-zapp32-interim-v2-4d87-v1, ans_e194feb553f7bdb6, agrees v2 sha
4d8766a9ddc5c821813251a21ca6d1fd005f090673433f7e3fb749feb26f2ce4,
accepts A1/A3/A4 and reconciles A2 as existing-SSH PUSH, not PULL.

Binding additions, superseding any stronger export implication in older drafts:

- K1: export is ADVISORY to the shared rodbot host account. ZBS never publishes,
  releases, cuts or marks approved from it. Architect durable episode-SHA record
  remains required for publication until a separately reviewed verifiable proof
  exists. A guard or negative test must demonstrate no publish path consumes
  this export as approval. App labels and payload flags alone do not prove the
  producer guard; producer receiving evidence is required before integration.
- K2: snapshot includes authoritative iMac checkpoint identifier and SHA256.
  Disputes reconcile against the iMac store, never mutable consumer files.
- K3: existing owner-admitted SSH route only; fixed export directory only.
  No new key is introduced. If a dedicated key is ever separately authorized,
  Council requires restrict, forced command and from= restrictions.

The accompanying draft envelope schema makes advisory=true and checkpoint
mandatory, rejects unknown top-level and checkpoint fields, and rejects a
false advisory value. Item schema remains separately pending and is deliberately
not relaxed to arbitrary JSON. This envelope is a design artifact, not shipped
validation or proof of byte limits/transport/producer safety. Full schema must
close every nested item field before implementation. No validator, store, native
candidate, live transfer or Studio action ran for this note.

Next source revision must incorporate all agreed authority boundaries and fresh
review; PR111 remains at frozen3079 while boards disposition is pending. ZBS
fit/fixtures remain deferred21Oct12Z; no request to preempt Mon/Tue classes.
