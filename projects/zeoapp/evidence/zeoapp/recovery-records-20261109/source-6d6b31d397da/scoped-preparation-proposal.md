# Proposed contribution: scoped App records preparation

sow: zeoapp#270. This is a proposal, not an adopted contract or a gate exception.

Problem: the ordinary installed Go governance preflight rejects the App records root because fifteen deliberately excluded foreign paths retain skip-worktree flags; ten referenced foreign objects are absent. Restoring unrelated keychain/certificate/review payloads is not an admitted App operation. Removing flags would turn absence into hidden deletion risk, and a replacement Git/API transport would skip the gate.

Proposed shape: extend only the gate-owner-agreed preparation/loader seam to accept an exact committed App prose candidate plus explicit metadata/dependency closure. Authenticate the candidate repo/base/head, exact allowed paths and expected blob hashes; retain range/append-only/SOW-chain checks on the complete affected closure. Preserve a hard refusal for omitted required metadata/prose, path escape, incomplete affected closure, tampered base/head, protected payload dependency or changed source. Do not treat optional foreign evidence bodies as required merely to prove App-only prose. The ordinary full-root preflight remains strict for its current mode.

Owner must agree the scope, source/entrypoint pin and dependency-closure rules before any code change or execution. App will implement an agreed contribution on its own fork rather than ask Runtime to build it. Gate admission and installed selection are owner decisions; no App-installed wrapper or alternate push bypass. This builds on the already retained cd6d51f6/SOW143-144 scoped-preparation inputs rather than claiming that old promise was shipped.

Validation proposal: owner-defined native/isolated venue; a valid scoped fixture and refusal fixtures for missing required body/metadata, wrong hash/head/base, out-of-scope path, unknown dependency, omission of changed record, protected payload demand and append-only violation. A scoped source/test PASS is not a supported selected-hook route until owner-reviewed installation/admission exists.

Review inputs supplied now: exact current candidate SHA, unchanged wrapper/helper pins, terminal ordinary push refusal and path/object-only skip inventory. No foreign payload bodies are included. Required historical App chain variants still need Ledger resolution; do not invent predecessor bytes or substitute an unfiled record as canonical.
