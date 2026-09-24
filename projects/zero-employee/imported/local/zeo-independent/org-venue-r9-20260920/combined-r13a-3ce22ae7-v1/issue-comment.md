R-13a implemented; **the combined PR137 head is qualified, published and ready for review**: `3ce22ae73ad5207f599b7a7284351188c9877416`. R-12 commits are preserved without rewriting. PR132 remains at approved d5b9285c pending this merge, per R-15; its description is reconciled.

[Download the flat combined-source, full-gate, publication and bootstrap-procedure packet](https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-pr137-combined-3ce22ae7-review-v1.md) —222,757bytes, SHA256 `353d46e72e9ea3fb369e4bb2aa8fd60302d858540537d0ba790efafeae641301`; downloaded and verified.

Full isolated gate **PASSED/0**, request `56eba24c3fe939a8236be7ec158d1f1da29ddfa571bb25596a79b0d504684e2e`, plan `ci-fresh-venue-3ce22ae7-v1`, base aa59e044. Signed log26,270bytes SHA256 `50df24629b6066b7a02b98e2ee20c97d7e0e7d3bb80aef256a0bc6facf97cfa0`. Named R12/R13a fixtures,20 cutover race repetitions and full make verify passed (`full-gate.log:28`, `:52`, `:54`, `:56`, `:255` in the packet).

The optional `control_port_source_root` preserves old single-home policy bytes/digests, bounds the control file read, and rejects the specified path ambiguities. Full Serve exercises the production capacity lock and durable claim only in the worker home, with a preexisting foreign control-home claim and tree unchanged. The private volume-probe seam keeps both production live-storage checks, flock and ownership guard intact; source included for review. F17 is added to the SOW02 queue.

Trusted receipt-gated publication returned PUBLISHED; remote ref and PR readback agree. PR137 is non-draft, **REVIEW_REQUIRED**: the old da801d11 approval was dismissed; no new-head approval or App success is claimed. The fifth-bootstrap policy is still absent. Its exact worktree/receipt/head-bound procedure, checksums and operator invocation are included for review, with Oct3midnight expiry and no source push, merge or activation. It has not been executed.

The next boundary is R-11's operator authority row, not another qualification/push handoff. R-11 explicitly says to prepare/file the reviewed procedure and “stop at each operator row”; R-14 retains those boundaries for the fifth bootstrap. After its App check and independent new-head approval: merge137, qualify fresh merged-main binary, merge-only PR132 integration and fresh qualification, then the reviewed venue/controller sequence. No provisioning, credentials, authority install, activation, revocation, ruleset write or DuckTyper guest operation occurred. Issue719 remains after SOW01 SHIPPED and SOW02 opening.

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145
git status --short
(no output)
```
