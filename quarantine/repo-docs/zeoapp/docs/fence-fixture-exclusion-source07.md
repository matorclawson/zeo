# Exclude the deterministic lock-name fixture from ordinary compilation

sow: zeoapp#294. Architect ans_01a143048ace5eef approves this source/test scope
after actual105 merge e739eaa7b141aa5f5130d88e2337429ffda337a5. Proposal4717bytes,
SHA256086cd7bc809362f3e612dea0abf80dcee2f821de0e7467c38f898fc8776d5679.

Ordinary OperatorConnectFileFence exposes init(directory:) only. The two-argument
beforeNamedIdentity initializer, closure storage and callback invocation exist
only with ZEO_CONNECT_FENCE_FIXTURE_TESTING. The dedicated connect-file-fence-test
runtime recipe supplies it; the compiler probe explicitly uses it for its
fixture-positive typecheck only. App/Screens and other runtime build recipes
remain unchanged.
The real directory/lock/inode checks stay in both compilation modes.

The required native connect-fence-api-test uses the existing pinned Swift compiler:
ordinary one-argument input must typecheck; ordinary two-argument input must refuse
with the specific extra-argument diagnostic; dedicated fixture two-argument input
must typecheck. The actual replacement test runs in the dedicated fixture suite.
No code in the compiler probes executes. Successful tiny text fixtures are removed;
failed probe inputs/logs remain under the explicit owned TMPDIR.

Negative controls make the fixture hook unconditional or remove the actual inode
comparison. The first must expose the forbidden API to the ordinary compiler and
fail the probe's intended assertion; the second must compile then fail the actual
replacement assertion. Arbitrary compiler failure is not a detected guard.
The full existing gate is retained, including all earlier recovery checks.

This is source/API exclusion, not a same-user security boundary, signed runtime
provenance or proof that an arbitrary external build omitted the condition. Actual
production artifact/build input identity remains a receiving obligation. No new
production composer, singleton, writer, Keychain/identity call, GUI, release,
signing/install or live receiving is added. Earlier physical/action/restart,
every-v1-writer, one-coordinator-per-process, namespace/fence/lifecycle, named
presentation-point policy, signed-Mac C/D, roots and App admission conditions
remain independent. The actual authenticated App handshake is still unmet.
