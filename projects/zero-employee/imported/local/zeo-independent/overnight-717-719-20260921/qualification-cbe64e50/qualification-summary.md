# #717/#719 state interval origin qualification

Published head cbe64e50d635b7f4e8a390bdb9bfc2586f7239dc, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b, in https://github.com/rodriveracom/zero-employee/pull/138.

The admitted ledger.lane snapshot now retains the beginning of the current uninterrupted state interval: status, time, seat, exact origin record locator, and a reason/evidence pair when present in a verified structured runtime event. Later claims, bindings, messages, learnings or repeated same-state transitions cannot reset that origin. Leaving and re-entering a state creates a new interval. Arbitrary prose supplies no machine reason. The origin reason is historical attribution, not the latest explanation or current permission.

Full isolated zeoci qualification PASSED, 2026-09-22T10:35:50.49886Z–10:55:46.76682Z. Request 8e5b2d848f8017da8b25d6f1df165047192905f9433bbeb4e51df2e7af263e65; plan ci-review-cbe64e50-v1, digest ce57d7cfe9994a97b260fc7d5c051fbc94cb699bbd3a8b160b6b0a2fadcc34a4. Source SHA256 8701bc7cac96f6d99735d3d7cfe397a1a48184fd47acf6be15d736668ae84a98; output 28866 bytes, SHA256 d8bb91b702ead39a9fc1de31671aad390863b83039b6fec38b8e139bccac4461.

Focused lane/state/learning tests passed in 24.970s; actual managed socket in 7.976s. All other focused suites, repeated ruling completion, thirteen race packages, six Darwin cross-compiles and make verify GREEN passed. Tests cover persistent same-state origin, re-entry, exact historical locators, unmarked prose, malformed structured events and socket attribution. Cross-compilation is not native execution acceptance.

Capacity, clock, capability and binary/image pins passed preflight. Qualified receipt signature and exact source/output hashes and size verified. External retained-8e5b2d84/guest.tar.gz SHA256 3daca2ca1f95c2e6cb4e581855c2b0c8e0a3a9a1d8f8912dd51b8cc7ee6a8eeb: source byte-identical, outcome 0, worker log 28286 bytes exactly matches the signed output suffix. Post-run 11:02:19Z: NTP synchronized, no CAP_SYS_TIME, no running worker container. Qualified retirement completed 11:02:54.045886Z after archive verification.

Receipt-bound publication sha256:c04d6abaf46670af2df52f215b1105f089a42372a21206abb525e5be3377e954. Independent GitHub ref confirms the exact head. GitHub reports ci/woodpecker/pr/runtime-go-v1 pending at https://mac-mini.tail29b7b0.ts.net:8443/repos/2/pipeline/91/1. Provider terminal success and current-head runtime App attestation are not yet established.

Both issues remain incomplete. Global blocked-work discovery, complete lifecycle projection/CLI/UI, scheduled distillation/boot/doctrine/mirror, production review integration and remaining cost/native/recovery/operator acceptance remain. Separate history-preservation changes are uncommitted, unqualified and unpublished. No merge, activation or reserved operator act occurred.
