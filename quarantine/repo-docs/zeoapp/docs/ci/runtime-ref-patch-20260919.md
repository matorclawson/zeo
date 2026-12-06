# Runtime-owned stack ref correction

Owning repository: `rodriveracom/zero-employee` (current Runtime repository; no
rename performed). Both validators and their preparation call site are Runtime
code, not zeoapp code. Read-only active owner revision:
`eab2b32b1b46989eee514de90f52275e72d21145`.

Prepared in isolated worktree
`/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/zeoapp-native-ref-fix-20260919`,
commit `21d4087d237c6f5328b6a041991a1ed8dc95c82e`. The active Runtime worktree and
installed controller were untouched. Reviewable patch: `runtime-native-stack-ref.patch`.

Original failure points:
- `internal/nativeci/model.go`: baseRefPattern disallows `/`; Request.Validate
  rejects the bound base. `internal/nativeci/store.go`: Prepare uses the same
  pattern and refuses before freezing source.
- `internal/nativecontroller/protocol.go`: refPattern disallows `/` and
  Request.Validate separately rejects `..`.
- `internal/nativecontroller/controller.go`: Workflow interpolates the accepted
  base into a fixed `refs/remotes/origin/` destination.

Patch uses one shared native-controller predicate for host Prepare, host Request
and protected receiver. It adds `/` within the **existing bounded conservative
ASCII policy**, retains the 200-byte bound and excludes shell metacharacters.
It rejects empty components, leading/trailing slash, leading-dot components,
`..`, `.lock` component suffixes, final dot, HEAD and full `refs/` names. The
fixed origin destination is quoted, source SHA remains validated and literal,
and the actual base stays part of signed request identity. This deliberately
retains the prior character restrictions rather than admitting every name Git
can technically store. Repository/remote bindings and policy allowlists are
unchanged. No branch rename, main substitution or admission widening.

Regression tests cover legitimate multi-component stack bases, request identity
changes, both host Prepare and Request rejection, receiver rejection, traversal,
ref expressions, shell injection and exact generated destination/source. Format
and whitespace checks passed; Go tests have NOT executed. Runtime owner should
apply/review in its own checkpoint, then run in its existing authorized Linux gate:

```sh
go test -count=1 ./internal/nativeci ./internal/nativecontroller
make verify
```

This source fix still requires reviewed controller rebuild/pins and custody
qualification before native dispatch. It does not install or authorize anything.

Additional publication-policy finding: `internal/delivery/authority_store.go`
uses generic `authorityName` for DeliveryPolicy.BaseBranch, and
`internal/delivery/fleet_policy.go` uses it for FleetTrigger.BaseBranches. That
helper also rejects `/`. The owner must select/adjust a base-specific validator
for a stack publication policy while preserving exact destination allowlists;
**do not loosen generic authorityName**, which also guards policy IDs and other
identifiers. This separate authority change is not smuggled into the native
request patch. App wrapper already forwards the real base literally and quotes
its arguments; it has no corresponding slash rejection to fix.
