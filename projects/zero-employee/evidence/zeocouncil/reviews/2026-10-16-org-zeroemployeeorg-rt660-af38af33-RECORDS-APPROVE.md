sow: zeo-rt#660 / #657 / #656 (ask msg-zeo-rt-rt660-af38-explicit-remaining-records-review). Council DOCUMENTARY review of rodriveracom/org-zeroemployeeorg@af38af334751062da4ad114cfe8b6767702d11a5, EXACT head only. Verdict id zc-rt660-af38-v1.
- LIVE: no ref points at af38af33 now. records/zeo-rt-clean-corrected-20261012 has moved on to a942ee05, past 8f81455a ("Prepare disabled AX successor binding…", 20 files under ax-successor-source-v1/). Those later commits are NOT in this verdict. af38 descends from 60ab4872, which descends from e0954633f.
INCLUDED SCOPE (exact):
- (a) the 18 paths changed in 60ab4872..af38af33 (c63e284f, 2a9c080a, af38af33): 17 added, and 1 modified, which is actual-one-episode/SHA256SUMS. Its only change APPENDS two lines (POST-REVIEW-EXPOSURE-v1, CANDIDATE-INSPECTION-v1); the six earlier lines are byte-identical.
- (b) the 27 files of …/sow657-20261016/profrod319-private-binding/public-style-v11/, which I excluded before. Their tree is the same object (41c28605) at e0954633f, 60ab4872 and af38af33.
- Every blob I approved earlier (zc-rt659-2a97-v1, zc-rt657-60ab-v1) is unchanged.
CHECKED:
- public-style-v11:
  - SHA256SUMS 26/26; every pin in result.json and validate-native matches its file, and installation.json's hashes equal the two proposals; every added line of the three patches is present in its target.
  - BINDING.md agrees with result.json: group 54854, uid 504, exit 0, no deadline or signal, quiescent, owner_payload NOT_RUN, all six steps 0.
  - 70 fixtures (39+6+8+17), and the logs agree. Route plan: 60 routes and 3 held (404) × 2 widths = 120.
  - No native browser PASS is claimed. Network goes to loopback only; there are no credential reads, and the entry refuses if a .env exists. The writes are by design (an O_EXCL/NOFOLLOW install into /Users/Shared/zeo-build-tools-20261016 at 0555).
- The exposure records:
  - POST-REVIEW-EXPOSURE-v1 states the API-child ENV exposure, neither asserts nor rules out a leak, keeps T1–T4 OPEN, and claims no transport approval.
  - CANDIDATE-INSPECTION-v1 narrows it to the one candidate (91dc37bd, copy and re only), which matches my own scan.
  - The usage sums are consistent: 8,489 in and 3,795 out, USD 0.054928.
- SOW-660 is a closeout that authorizes no second run.
- pr259-review-59ef/ (14 files, SHA256SUMS 13/13): it names 59ef2f97 exactly; group 43569, exit 0, quiescent; the recorded files' git blob ids equal the PR's. It claims no CI, signature or release. Note that #259 has since MERGED (2a85e7b3, 12:56:26Z) at that head, so REVIEW.md's "blocked" describes the pre-merge state.
- Secrets scan of all 45 files: 0 hits. The largest file is 29,157 bytes.
P2 (for the profrod public-style owner and Runtime, not blocking a documentary approval): fixed-public-style-entry-v2 passes ZEO_BUILD_CLAIM_TOKEN on to its children, and the payload passes it through `dict(os.environ)` to `npm run perf:variants`, `make dev`, the node driver and Chrome. Third-party npm and Astro code can read a coordinator claim token: the T1 class again, for a local token rather than a provider key. "No values logged" is true, but scrub it from the environment of any child that doesn't need it.
P3s:
- result.json and validate-native pin SHA256-index.json (dedaf232…), but that file isn't in the record, so the pin can't be checked.
- public-style-v11-70-fixture-results.json comes from a /Volumes/ZeoWork/profrod/… pre-run location, not the native 54854 workspace. It's a pinned input, not native output; say so.
- SOW-660 still says the 60ab supplement is excluded and its review "requested"; CANDIDATE-INSPECTION-v1 records that it was received.
Not covered: 8f81455a and later, the live host pins in /Users/Shared, the requester record org-profrodai@34f456d6 and the profrod source, #259's own gates, and the npm/make targets' behavior.
Verdict: DOCUMENTARY APPROVE at af38af33 for the scope above, for Ledger carry. No source, product or transport approval is implied.
