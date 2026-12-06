**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** IMPLEMENTED — isolated and actual-run qualification pending

# Protected same-repository policy payload mirror revision 1

The org inner caller intentionally uses only its own repository's read-only
token. A private runtime artifact therefore needs a separate trusted transfer
before org candidate jobs can consume it. This generator prepares that finite
bootstrap: it preserves the exact five qualified producer files in a new org
Actions artifact, with new actual run/artifact identities. It does not run the
payload or alter caller admission, rulesets, secrets, refs, or genesis state.

## Inputs and trust boundary

`internal/cipolicymirror.Plan` requires the source repository name and numeric
repository ID, exact clean runtime source commit, successful producer run ID
and attempt, workflow ID/path/Git blob, artifact ID/ZIP digest/byte length,
all five raw payload file digests, destination repository, established
protected environment name and source-reader secret name. The five names are
`SHA256SUMS`, `gh`, `provenance.json`, `zeo`, and `zeo-org-governance`.

These values come from the independently reviewed successful producer run,
downloaded artifact, full build/receiving evidence and exact workflow source.
The source artifact name must be `ci-policy-tools-RUN-ATTEMPT`. Numeric test
fixtures are not real IDs. No deployable instance or qualified IDs are filed
here because the producer has not yet completed that actual run.

The generated workflow contains all input bindings literally and exposes no
dispatch input that can replace them. Its standalone mirror program is
embedded from the exact reviewed `program.go` bytes, changing only the package
and entry-point names. The workflow verifies that source's SHA256, builds it
with the pinned Go toolchain and disabled module fetching, then supplies the
read credential only to the mirror step. There is no candidate checkout, no
payload executable invocation, and no downloaded verifier used to grade its
own transfer. The standalone program uses only Go's standard library.

Before that credentialed step is admitted, Principal must qualify this exact
controller source and rendering in the isolated Linux venue and review the
resulting immutable workflow bytes. The protected environment must already
enforce the admitted workflow/ref route; a name in a plan does not prove that
protection exists. Read back its actual branch restrictions/review policy and
the intended secret's scoped identity without exposing its value. The reader
needs only source repository Actions read and Contents read. This task neither
creates authority nor assumes unavailable credentials exist. It never provides
that secret to the org's candidate inner job or the separate receiving job.

The controller performs bounded GETs to fixed GitHub API endpoints. It checks
the run's exact repository/head repository, attempt, source SHA, workflow,
completed success and admitted event. It fetches the workflow path at that
exact source commit, rejects a non-file, and recomputes the actual Git blob
hash from decoded bytes. It checks the artifact's source run/repositories,
attempt-specific name, ZIP digest, length and expiry. It accepts one HTTPS
artifact redirect to GitHub Actions/Azure artifact storage, without forwarding
the API Authorization header. Secondary redirects fail closed; signed URLs,
tokens and response bodies are not logged. Storage endpoint changes require
a reviewed revision, not a broader credential-bearing redirect fallback.

The ZIP must match the independently pinned length and SHA256, contain exactly
five uniquely named regular non-encrypted files, and satisfy compressed and
expanded bounds. Every file must match its independent raw hash. The original
checksum inventory and provenance must agree, and both Go executables must
embed the correct command path, exact clean source, Linux amd64 and CGO off.
The full source run/workflow/artifact observation is repeated before output.
Files are written as new regular data files at mode 0600, with no executable
mode promotion. Existing output is refused before network requests. Partial
I/O failure fails the job; it never authorizes upload or automatic recovery.
The supported filesystem boundary is an isolated cooperating worker, not an
arbitrary hostile process sharing its UID.

## Qualification and execution sequence

1. Parent runs `go test -count=1 -race ./internal/cipolicymirror` and
   `go vet ./internal/cipolicymirror ./cmd/zeo-ci-policy-mirror` in the admitted
   isolated source checkout. Full tests build the actual `zeo` and governance
   commands as data, drive only an injected HTTP transport, and verify source
   failure, expiry on the final observation, same-byte output, mode 0600,
   repeat refusal and absence of token forwarding. The vendor member in that
   test is explicitly inert fixture data; it does not count as vendor or
   actual GitHub acceptance. `-short` omits that integration build and cannot
   substitute for this qualification.
2. Finish the real producer and its independent receiving job. Read the full
   logs and exact source/artifact bytes. Prepare a canonical `Plan` using Go
   `json.Marshal(plan)` followed by one newline, matching the exported struct
   field order and sorted payload map. The renderer deliberately refuses
   unknown/duplicate keys, alternate encoding and trailing content. Use
   positive actual API IDs, never values copied from unit tests.
3. In the isolated builder, build `./cmd/zeo-ci-policy-mirror` from that exact
   qualified source and invoke it with the reviewed canonical plan file. Its
   stdout is the concrete workflow. Hash and independently inspect the entire
   output, including the decoded embedded program and plan. The generator is
   not a host signing or deployment tool; this step needs no credential.
4. Principal publishes the reviewed generated file to the org under a new
   versioned workflow name on the admitted `ci-policy-mirror/...` bootstrap
   branch. Its protected environment supplies the already established scoped
   reader only after the actual environment/ref admission is satisfied. This
   dedicated push trigger works before default-branch registration; manual
   dispatch is also present for later admitted runs. No publication is
   performed by this implementation task.
5. The protected mirror job verifies and uploads exactly the five files as
   `ci-policy-tools-mirror-RUN-ATTEMPT`, with 30-day retention. The observation
   receipt includes the final checked run/artifact metadata and all original
   plan bindings, but no credentials or signed storage URLs. A separate
   read-only hosted receiving job downloads that actual upload output ID
   using `merge-multiple: true` and checks each file against the original
   literal digests. It has no protected environment or source-reader secret
   and executes none of the payload. Both jobs and evidence uploads must pass.
6. Independently read back the target workflow/run/attempt/source/artifact IDs,
   complete logs, upload digest, target artifact expiration and all received
   bytes. Record the target IDs distinctly from the original producer IDs.
   Supply the target org repository/run/artifact identity and unchanged binary
   digests to the org inner generator. Candidate jobs now need only their
   existing same-repository read capability. No coordinator reader secret is
   added to their environment.
7. Render and review caller/coordinator workflows and then sign their exact
   protected admission using the existing established authority. Resolve the
   exact genesis ref timing before any operational seeding; copying an artifact
   does not authorize a new `GenesisBaseOID`, empty state or policy write.
   Existing source-state and artifact retention requirements remain intact.

The producer precedes mirror rendering; the successful target mirror precedes
org inner rendering; complete immutable caller/workflow identities precede
admission signing. This avoids an artifact/workflow/envelope hash cycle.
Both source and target artifacts can expire independently. Missing, expired,
rerun or mismatched sources fail closed and require reviewed new bindings;
there is no `latest` or local-tool fallback.

GitHub's official [artifact API](https://docs.github.com/en/rest/actions/artifacts)
defines source artifact IDs, digest, expiration, source run identity and the
short-lived download redirect. Its [workflow-run API](https://docs.github.com/en/rest/actions/workflow-runs)
supplies the independently checked run and attempt identity. These API facts
do not replace actual protected-environment admission or a completed mirror.
