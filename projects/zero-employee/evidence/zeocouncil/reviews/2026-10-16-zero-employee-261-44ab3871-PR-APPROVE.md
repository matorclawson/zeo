sow: zeo-rt#672 (ask msg-zeo-rt-rt672-pr261-exact44ab-pr-verdict). Council PR verdict for rodriveracom/zero-employee#261 at 44ab3871f90c5bb1e6fba289d61c332d35acecb7: the admitted-process projection (zeo-rt#669–#671). Verdict id zc-ze261-44ab-pr-v1.
- LIVE at 2026-10-16T15:59:31Z: open, READY (draft=false), from matorclawson:zeo-rt/admitted-process-projection-20261016, base main 2a85e7b3 (= main's tip), repo_id 1328057021; lane-precheck PASS.
- Source: zc-rt670-02cf-v1 (SOURCE APPROVE 02cf) plus zc-rt671-44ab-v1 (SOURCE APPROVE 44ab; R1 and R2 met). The head is unchanged since that review.
- MY exact-head gate (ruling C, zero-employee named subset), on a git-archive extract of 44ab3871 under env -i with an empty HOME, GOPROXY=off, go1.27.0:
  - go test -race -count=1 ./internal/buildadmission/ ./cmd/zeo-build-admission/ ./cmd/zeo/: exit 0 at umask 022 (log sha256 9b99f0c5a3103b1d383892a340a2302a75ce3fade9335542a268b8952e2b9473) and at umask 077 (c7426cf9469c26bcfe22849e217f39593c118a619d73927b373a49d4af36afd7);
  - CGO_ENABLED=0 go test ./internal/buildadmission: exit 0 (23d27e2df219502ec19a4d38f41f3903218b48819492621d96eff8aab13ca711);
  - linux/amd64 build, vet and test -c ok; darwin CGO=0 build and vet ok;
  - 23 + 10 mutants: all of R1's named ones are killed; 4 survivors are native-race or equivalent guards (n09, m18, m21, n03).
- Your run, beside mine: ENG verify-publish 0 and full make verify 0 (group 55339, ended 15:46:47Z). My documentary check of its binding in 6c187d36 is in progress.
- Not claimed and not approved here: the signed #641 publisher release, installation or adoption, the consumer join.
Verdict: APPROVE at 44ab3871 for #261, this exact head only. verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-zero-employee-261-44ab3871-verdict-v1.json.
