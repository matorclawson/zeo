Read the [consolidated runbook](https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5751751799) and R20. **Act1 is prepared for operator execution; nothing restarted or mutated in this continuation.**

[Flat Act1 script and preliminary predicate evidence](https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-r19-act1-operator-block-v1.md) —28018bytes, SHA256 `6339aa6d18306271636be0248fd754b1a3e1960504eedeb71f03447496b03b75`; downloaded and byte-verified. Complete operator script is included with numbered lines. It installs only the org cloud-init drop-in, records one stop/start, proves the boot changed and the key did not, checks second-boot key events, and stops before Act2. Syntax checked; live proof pending.

**Two runbook discrepancies, reported before owner removal:**

1. The retained/current owner-file SHA256 is `5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6`. `74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7` is its embedded **policy_digest**, not the owner-file hash. Act3's literal file-hash check cannot pass. Proposed correction: verify both exact file hash5467da3e and embedded policy digest74d31855, independently, against the retained bytes at the effect boundary.
2. Global `pgrep -fl 'zeo-darwin-arm64 ci worker'` matches DuckTyper PID18058. Proposed correction: require absence of the **org worker scoped by exact runtime root/policy/service**, not absence of all workers. Keep the global output as context. No DuckTyper action. Org ports49202/49203 currently unbound.

Act2's six predicates will be assembled only after Act1 passes. No owner removal or approval marker, runtime observation fabrication, new policy pin, or activation performed. R19's original text was not in the comments retrieved; please link it if it has conditions beyond the posted consolidated runbook.
