**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — bounded source review; hosted execution pending

# Separate Darwin kernel and offline courier job review

Reviewed the complete workflow/report delta at
`e709a6fa035c958241045e95e9010d291731f841` and the actual selected tests, child
entrypoint and Darwin kernel observation implementations. No candidate or test
was run here. **No concrete source-level blocker found for the commissioned
hosted mechanical qualification scope.**

A direct static comparison confirms that the complete original 151-line
workflow is an exact prefix of the new file. The existing Swift job, event and
concurrency configuration are unchanged. The added independent job retains
contents-read permission, exact PR-head checkout without persisted credentials,
fixed action commits, and image/arm64/Xcode/SDK checks before candidate checkout.
Its 20-minute job budget is separate from the retained 30-minute Swift job.

Go setup uses the existing module's version input and independently requires the
actual compiler to report go1.27.0, darwin and arm64, recording its executable
digest. Module download is limited to the existing module inputs in private
runner-temp caches; go mod verify and unchanged lockfile checks precede tests.
GOTOOLCHAIN=local, GOWORK=off and readonly module mode remain set, and proxy/sumdb
resolution is disabled for the subsequent candidate test invocations. This is
the admitted hosted CI environment, not a claim of network-namespace isolation.

Static enumeration finds exactly 44 unique literal test names, each declared in
the selected source, in five anchored-regex invocations with three-minute Go
test budgets. The actual scope is:

- Kernel identity, birth refusal, Unix peer identity and incarnation absence;
  owned child processes and sockets are created and cleaned by the tests.
- The real service API Unix socket returns the kernel caller and cancels pending
  work on disconnect; no launchd or full daemon transition is requested.
- Generated courier guard launchers invoke the test executable's same Go guard
  entrypoint, checking exact claims, refusals, inert payloads, immutable evidence
  and concurrent single-winner behavior.
- Courier send preconditions and one pinned inert shell fixture exercise the
  actual subprocess path and require ambiguous output classification.
- Twenty-eight classification tests use explicit synthetic expectations or the
  committed historical capture as data. They do not contact the named historical
  recipient or reperform a live send.

One counting distinction matters: TestProcessPeerChild returns immediately in
its top-level invocation without the child environment. Its substantive socket
behavior is exercised when TestUnixPeerIdentityComesFromConnectingChild spawns
it with the socket path and asserts the child's actual identity. Thus 44 selected
names include a helper, not 44 independent behavioral proofs. The authoring
report already identifies it as a helper; receiving reports must preserve this
distinction. No other selected test skip or live-provider path was found in the
reviewed fixtures and TestMain routing.

For each invocation, command and tee exits are recorded independently. A required
test must have its own PASS marker after the entire command succeeds, so a
missing name, rename or skip cannot silently satisfy selection. These markers
are instrumentation inside the reviewed candidate test run, not independent
cryptographic attestation; full logs and actual source identity remain required.

The workflow records exact command vectors, selected-name manifests, before/after
source identity and cleanliness, lockfile hashes, compiler evidence and complete
test logs. Final source checks run after test failure when checkout succeeded.
The always-run digest step initializes its own directory, records step outcomes,
and produces an explicit incomplete marker and nonzero exit if any required
qualification/test/final exit file is absent. Artifact upload is still attempted
after failure with a source/run/attempt-specific name. An earlier failed job
step cannot become a job success merely because its files can be hashed.

Actual execution must still establish the pinned image is available, modules
resolve under the retained locks, all named substantive tests run and pass, and
the received full evidence matches the exact source. The result would remain
hosted mechanical evidence. It does not establish live delivery, protected
native custody, controller signing, guest retirement, launchd recovery, or
receiving-machine acceptance, and this source review grants none of those acts.
