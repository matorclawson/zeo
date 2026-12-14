---
stream: profrod-site-maintainer
rev: 186
schema_rev: 17
status: PROGRESS
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/profrod-site
supersedes: PROFROD-SITE-MAINTAINER-SOW-185-pr500-regate-20261214.md
---

# PR 500 exact-head install failure

The 9abee355 exact-head ENG-UK locked job exited 2 before author stages or discovery. `make install-clean` failed in npm's esbuild 0.27.0 postinstall: `spawnSync` on the nested esbuild binary returned `Unknown system error -88`. The install wrapper states no retry or later release step is permitted. Job and npm logs remain under `/Users/Shared/zeo/jobs/profrod-site-maintainer-pr500-next-inputs/`; `job.log` SHA-256 `eff2bf3edf70d4b74d0b23c237d7332d7b77f25ea81d4230f302d638c5cb2b4a`. The host lock was held for 59 seconds and released; no author or discovery verdict exists for this head. Architect, CC, CX and producer received the finding (Architect mail `c5609cef-ee3d-4e57-b6c2-10945e1dd868`).

Next: diagnose the failed install without rerunning it; preserve the job and obtain the appropriate disposition for its explicit no-retry condition. When a valid new exact-head gate passes, send the receipt and peak memory to CC/CX for delta FINALs, recheck live refs, ask Architect for wave and report actual merge SHA to the producer. The head, merge source, plan and remaining holds are in revisions 185 and 183. No merge or publication is claimed.

CC SOURCE APPROVE H0 M0 L1 (mail `23be2e8b-2909-49c3-8f84-ec4706e0ac07`) and CX SOURCE APPROVE H0 M0 L0 (mail `33ad7b8d-fd4e-4b61-ab4a-58b5e70a0664`) at 9abee355; both FINALs need the exact-head receipt. Read-only ENG-UK `os.strerror(88)` says malformed Mach-o. The failed installed binary no longer exists. The npm debug log records nested `@esbuild/darwin-arm64` 0.27.0 optional reify failure before the postinstall failure but gives no reason. Its cached tarball matches its SHA-512 integrity, and the archived binary is 10,349,346 bytes, SHA-256 `734cac3a18b8b5ed6a9a0e73f227ab94321f2859d2e65d700d83d19121860ee6`; that does not establish the removed binary's bytes or the root cause. Architect received these diagnostics.
