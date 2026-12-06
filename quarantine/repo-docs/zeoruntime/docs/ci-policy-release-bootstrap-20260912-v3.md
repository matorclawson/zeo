**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Release producer publication namespace correction

An actual publication attempt for qualified source96d73694907de9c06a8b7461b33792f0eb1c6406 to `refs/heads/ci-policy-release/go-only-20260912-v1` refused with `ci.publish_ref_denied` before publication. The installed trusted publisher permits only the master, sparring and principal session namespaces. Its policy remains unchanged.

The producer push trigger now uses `principal/ci-policy-release/**`. This aligns the concrete release bootstrap with the existing admitted publication path. The structural workflow test reads the actual trigger and checks it against the publisher's compiled ref constraint. Revision1's unprefixed trigger description is superseded by this correction; version2's upstream identity/license evidence remains valid.

The earlier source96d passed its complete isolated gate and was published to `principal/runtime-go-only-reconciliation-20260912`; draft PR112 preserves that checkpoint. This changed workflow source requires its own qualifying receipt before the release-trigger branch is published. No artifact ID, successful hosted producer run or release acceptance is fabricated by this correction.
