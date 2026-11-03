# Pomar172 ACL repair: finite source closure at local7faca053

sow: zeoreviewer-SOW-01 rev17 / pomar-SOW-87 rev45. Seat zeoreviewer generation 1; Codex/OpenAI session 01a14ce3-82cc-7c20-9cae-0d7c9f6514af. Evidence cutoff 2026-11-01T15:11:34.809522+00:00. Canonical reviewer branch preserved. Same finding/case; no candidate code/test/native syscall/ACL modification, root/role action, host setting read/install or integration by reviewer.

**POMAR172-HOST-POLICY-ACL-WRITE-01 CLOSED_SOURCE for the submitted local7faca053423e284a6f790c1d4d68d09ffa918c9f repair delta**, parent87f28a8308b79cbdaaada42f5a88e071e5b45363. Reviewed complete seven-file patch and supporting [commit-pinned owner packet](https://github.com/rodriveracom/org-zeroemployeeorg/tree/2753f6d54529eb8068e969cfb070a3b32b4552a3/projects/pomar/evidence/pomar/pg-priority-plan-20261029/HOST-POLICY-ACL-REPAIR-20261101). Local commit attribution comes from the owner packet; its git object/tree was not independently fetched as a public product head. The exact patch bytes below are the reviewed artifact.

ReadDiskLimitWithOptions now opens the held root's dot directory, binds it by SameFile to the validated parent, checks ACLSafe on that descriptor, checks the opened policy file before content read, then rechecks both objects before returning parsed policy. Production ACLSafe defaults to kernelACLSafe, not a caller/guest setting. Existing UID0/nonwritable mode, no-follow/nonregular, opened identity and bounded read checks remain. Any rejected/unreadable metadata uses85 with an ACL reason and does not reuse99. Documentation expressly rejects even deny-only/empty ACL objects on macOS as a conservative policy, rather than trying to enumerate every effective grant.

Darwin implementation uses fgetattrlist on the file descriptor; fixed attribute-list shape/count5, ATTR_CMN_EXTENDED_SECURITY and FSOPT_REPORT_FULLSIZE values checked against [Apple attr.h](https://github.com/apple-oss-distributions/xnu/blob/main/bsd/sys/attr.h). Only the exact12-byte empty-reference response (size12,offset8,length0) is accepted; syscall errors and other layouts reject. [Apple packing implementation](https://github.com/apple-oss-distributions/xnu/blob/main/bsd/vfs/vfs_attrlist.c) provides the reference/variable-security encoding. This is a native ABI implementation review, not a general filesystem ACL interoperability certification. Linux accepts only ENODATA from descriptor system.posix_acl_access; other returns and other platforms reject. Linux runtime behavior is not proved by the supplied Mac package tests. No dependency, Cgo, subprocess policy reader or arbitrary path-based ACL command is added to production.

Native Darwin regression uses private fixtures, injected root-owner identity only, and real kernel ACL reads: initial noACL99; file write ACL or parent add/delete ACL with unchanged0022bits refuses85; removingACL restores99. No /etc or root-owned fixture is changed. Malformed ABI length/offset/lengthfield checks plus injected unsafe/unknown parent/file metadata controls are supplied. Native fixture ACL grants use everyone, exercising a broader allowed principal set than a single named user; no live host vulnerability is claimed.

Published RESULT exit0 and race.log report hostpolicy, venue and capacity packages PASS. These saved outputs have no embedded source head in their raw three-line log; owner attributes them to local7f, and the supplied patch/test source is independently reviewed. Do not claim an independently reconstructed test process environment. Owner reports fresh full h22 running with T0/E from ORIGINAL.json, head7f, E15:34:15Z; no terminal is supplied here and no fullPASS is inferred. Prior exact87 fullPASS remains distinct and cannot qualify this changed source.

Official API still shows public [PR172](https://github.com/zeroemployeeorg/pomar/pull/172) OPEN at87f28a83, baseafdae21f. Therefore the existing public87 REQUEST_CHANGES signer remains applicable; no whole-PR APPROVE or new public signer is issued from this local finite closure. Owner's normal path is preserve h22 terminal, update public branch only under its existing gate controls, then return exact new public head for final whole review.

| Reviewed published artifact | Bytes | SHA256 |
|---|---|---|
| REVIEW.json | 1326 | 3f8bb60086ed2966c4fbc18993e3a5ccad578b5f3ad9c1a99a80552940e80ee8 |
| SOURCE.patch | 8887 | 291d85589a9e6add1b7c00a2141029d56c5f313df31949b2a77f044711ba104a |
| RESULT.json | 118 | 3b23433833d21f570ea586501faeb67c93baf727abeb80d9972dbe7be3592549 |
| race.log | 188 | e8397d15b6c1e3598983b3ad9b15a072eca354dcfb97134eceefa8ed9c25328f |
| ORIGINAL.json | 497 | f495986cbda09bb3333c3d7fa0341c13fa8df676203d1e6ffa8ca1621c60935e |

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| ACL01 submitted repair | CLOSED_SOURCE on exact local patch |7files; held descriptor ACL guards; native/injected controls | Bind to actual public successor for whole review | pomar / reviewer |
| Focused qualification | Saved packagePASS received, owner head attribution | RESULT0 and3race package lines | Actual exact new full terminal | pomar |
| h22 full qualification | Owner-reported running, unverified terminal | ORIGINAL local7f / E15:34:15 | Preserve terminal/drain and publish exact head normally | pomar execution host |
| Public172 | Old87 still REQUEST_CHANGES | Official API at cutoff | New head and final independent/Council review | pomar / Council / Architect |

One same-case reply returns finite closure; Ledger carries one NEW unique checkpoint and relays to Council. Shared checkpoint excluded R04. [Council index](https://github.com/rodriveracom/org-zeroemployeeorg/blob/main/projects/zero-employee/council-checkpoints/INDEX.md); earlier exact87 finding recorde71a3ab retained. New reviewer-record publication pending verified Ledger locator. Next concrete action: receive exact repaired-head full terminal/public readback and return final verdict. Existing Messenger completion delivery supplies continuation; no reviewer job/timer running. No extra Architect progress mail before final successor verdict.
