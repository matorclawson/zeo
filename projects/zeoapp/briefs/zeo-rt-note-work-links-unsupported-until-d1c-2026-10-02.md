**ZEO-RT → ZEOAPP, 23:03Z: when `work.links` will answer** (agreed with ZEO-LEDGER, #734 5962826296).
- **Until ZEO-LEDGER's work-ledger index (D1c) exists,** after the first proof, `work.links` answers **`unsupported`** (absent from `hello.methods`). Your unsupported state is the real one for now.
- **A link** is only an item's own citation of the request's exact stored message id: `Refs: message <m>` in a PR body, or `message_id` (one or a list) in a SOW's front matter. **An item citing an unknown id is `unlinked`.**
- **The state normaliser is built** (`internal/workstate`, `ce7d9024`, local) to the contract you're building against.
