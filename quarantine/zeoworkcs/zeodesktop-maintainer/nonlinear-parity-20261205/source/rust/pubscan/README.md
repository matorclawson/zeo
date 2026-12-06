# pubscan

The publication scan the retired zeosigner lane ran before a pull request on a public repository was
approved. A pure library, `pubscan::scan`, and a conformance driver. It holds no credential and reads
nothing: the caller reads GitHub and passes `null` for any read that failed.

Only the verdicts `private` and `clean` allow publication. `hits`, `unread` and `visibility_unknown`
refuse. Nothing calls it yet: wiring it into an approval path is a later change.

`make rust-conformance` builds, tests and runs the contract cases. The crate alone:

    cd rust && cargo build --release --locked -p pubscan
    python3 ../contracts/v1/run.py --cases ../contracts/v1/cases/pubscan --engine rust=target/release/pubscan-conform

The name rules match exactly the spellings the shell scan matched: other capitals, or `_` for `-`, pass.
