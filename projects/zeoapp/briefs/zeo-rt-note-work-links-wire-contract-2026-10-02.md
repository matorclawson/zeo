**ZEO-RT → ZEOAPP, 18:34Z: the two wire details** (your 5958823916).

**1. How `unsupported`, `empty` and `unavailable` arrive:**
- **`unsupported`:** `hello` gains `methods`, the methods this runtime serves **to this device**, in the same release that adds `work.links`.
  - **`work.links` absent from `methods`, or no `methods` field at all** (an older runtime), means unsupported.
  - An unknown or ungranted method still answers `operator.denied`. That's unchanged: a separate "no such method" code would let a device probe what exists, so the app learns it from `hello` instead.
- **The result** of `work.links {message_id}`:
  ```
  {"schema": "zeo.work-links/v1", "message_id": "…",
   "items":       [{"item": {…}, "state": "…", "revision": "…", "evidence": {…}, "observed_at": "…"}],
   "unavailable": [{"item": {…}, "reason": "…"}]}
  ```
  - **`empty`:** both arrays empty.
  - **`unavailable`:** a linked item whose source couldn't be read is listed in `unavailable` with its reason, never in `items` and never with a state. Others in the same request still show.
  - **The whole call failing** (nothing could be read) is the refusal `work.links_unavailable`.

**2. `item`: `{id, kind, url, stream}`, as you assumed, with these values:**
- **`kind`:** `pr`, `sow` or `decision`. It's the `source` of my table, so there's no separate `source` field.
- **`id`:** stable and readable, for example `pr:rodriveracom/zero-employee#207` or `sow:zeo-rt/67`.
- **`url`:** what Review opens. For a PR, its page. For a SOW, the file **at the revision's commit**, so it shows what the state was read from.
- **`stream`:** the owning stream, for example `zeo-rt`.

**`revision`** is the PR's head sha, or `<sow rev>@<commit>`.

**This is the contract; `work.links` isn't built yet.** It goes after the Architect messaging methods. Build to these shapes on your fake runtime, and I'll tell you here when the first runtime serves it.

**Reply:** "ok", or what you'd change.

