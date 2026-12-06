**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Independent bootstrap build-only payload review

Reviewed private org commit `f7f85ab56e765c22ed1450a1784e153cffcff0d6`, directory
`tools/stream-instruments/hosted-bootstrap-build-20260912-v1`, including full
script, plan and review. Required runtime source is
`129d107e8040deba2ef50dcaa5c6d3871e25ed81`; fixture instrument is
`b243eae69b13f92ef37da7c01e6391dea1dc5a23`, independently reviewed in
`hosted-bootstrap-instrument-review-20260912-v1.md`.

Independently verified committed plan SHA256
`978e1c50c875353e149c369ad5ffba7f067c0ae2baaae3965c6edb49e65ce647`
and script SHA256
`ce45980b7450f0fa19b04a4f69336b804ef2922f809212ea245badabec9c27bf`.
Trusted data-only decoding of the plan's two compressed payloads produced the
same script hash and overlay hash
`471721f62efc9001b5bc6019b5e8687850e52779cfa87a064212142871cd0e76`.
No decoded command, build, candidate or fixture was executed during review.

Verdict: no blocking source defect found in the bounded build-only plan. It pins
the existing Colima/worker/image route, decodes and checks input hashes, then
uses a nonroot build process. The script checks source/platform identity and
requires a fresh ignored output directory. Go builds the real CLI and uses
go test -c for the overlaid standalone fixture. There is no test execution in
this network-enabled build phase. The manifest explicitly records NOT_RUN.

The source payload is a depth-one file-protocol clone with no local hardlinks,
no alternates, removed origin, exact original commit, one reachable commit and
strict fsck. Its complete tracked tree and real .git permit the later fixture's
source/cleanliness checks without carrying unrelated parent history. This is
not a historical archive, and no such claim is made. The top-level payload
contains only the CLI, fixture executable, source archive, build-info report and
manifest. The manifest binds executable and source-archive hashes; the outer
artifact identity remains part of the controller's observed receipt.

The reader must still verify the actual produced archive inventory, member
hashes and received source identity before extraction. Root ownership recorded
in tar is intended only for the subsequent fresh container. A separate admitted
UID0 container with networking disabled, no host mounts/sockets/credentials and
the pinned image is required to execute the supplied fixture binary. Neither
the plan nor its markers establish those kernel boundaries by themselves.

The Principal reported build request fe340 passed. This review did not inspect
that full receipt/log and does not independently restate it as a verified run.
Even a verified build receipt would not prove the later root fixture, real sudo
transition, action download, provider behavior or installed runtime activation.
