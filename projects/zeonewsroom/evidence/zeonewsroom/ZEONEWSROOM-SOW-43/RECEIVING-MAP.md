# Receiving map: four zeoapp snapshots received as inert text

The four files below are exact copies of zeoapp's acknowledgement-packet snapshots (App-SOW-258, 259, 260 and 263). As `.md` files they carry zeoapp's own SOW identity (stream, n, rev) in their front matter and collided with the same files already held in `projects/zero-employee/handover/` (zeoreviewer interim finding 2). They are received here as `.md.txt`: the bytes are unchanged (the sha256 is identical before and after), the App YAML is not edited or renumbered, and the corpus gate is untouched.

| path as first pushed (PR #883 at 8fa2f9f7) | path received here | sha256 (unchanged) |
|---|---|---|
| `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/zeoapp-ack-packet/App-SOW-258.md` | `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/zeoapp-ack-packet/App-SOW-258.md.txt` | `9daa5be4e46c43f59f2420ba3ebc06fb723c3fa4a94b3821260b95ec6d0704fa` |
| `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/zeoapp-ack-packet/App-SOW-259.md` | `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/zeoapp-ack-packet/App-SOW-259.md.txt` | `50b1126f49c98612324dabe0f0bd1521b8ee43960ecb66c300b581d66ba2d4ff` |
| `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/zeoapp-ack-packet/App-SOW-260.md` | `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/zeoapp-ack-packet/App-SOW-260.md.txt` | `41e8522b8347a0319094ec40dc21143adb19665d3ecfd66232cc2526edee1711` |
| `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/zeoapp-ack-packet-v8/App-SOW-263.md` | `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-43/zeoapp-ack-packet-v8/App-SOW-263.md.txt` | `671381e5ebad2062f06d09f5a0b2c0c0cf43f2d00354c723f055789662d4c799` |

The `SHA256SUMS` files of this directory (`SHA256SUMS`, `zeoapp-ack-packet/SHA256SUMS`, `zeoapp-ack-packet-v8/SHA256SUMS`) name the four files by their new `.txt` paths; the hashes are the same. Those three manifests are the only existing blobs of this receiving PR that differ from #883.
