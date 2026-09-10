---
sow: release-0110
n: 2
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Version 0.11.0 passes full gates and exact-version PyPI smoke with release
  tag and GitHub notes published
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-10 release changelog tag and notes
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# Release tag pushed and production environment approval pending

Advances release-0110 SOW01. Main CI run34424259582, documentation run34424259583 and governance run34424259692 passed at merged commit4fb6dc9cbc7ad54b47ca74614f4f34c740a573e1. Its tree753ae6e239ad4919dda168d529394786f8fd3a21 is identical to the TestPyPI-qualified candidate. Production preflight again found PyPI0.11.0 unused with reachable0.10.0 as a positive control. The tag identity checker passed with GITHUB_REF=refs/tags/v0.11.0.

Annotated tag v0.11.0 was created and pushed normally. Remote tag object789ca81e9529ba9308c3cf5feb3d04e012ce1259 peels to4fb6dc9cbc7ad54b47ca74614f4f34c740a573e1. The mandatory tag pre-push gate passed fully. Production workflow https://github.com/profrodai/zeocore/actions/runs/34424599507 has passed verification and build; its TestPyPI job correctly skipped. The production publish job is waiting on the protected pypi environment, ID20041514799. The GitHub pending-deployments API names required reviewer rodriveracom and reports current_user_can_approve=false. The Operator has been shown the exact workflow and Review deployments action. This is an actual GitHub reviewer checkpoint, not a new request for release authorization.

After the Operator approves that deployment, continue the existing workflow. Require PyPI OIDC publication, installed exact-version smoke and GitHub release creation to finish successfully. Independently fetch real PyPI0.11.0 metadata, check both artifact hashes against metadata and TestPyPI, and run clean installed-package examples and CLI refusal again. Verify the public release notes equal RELEASE_NOTES.md and the tag remains bound to the verified merge. Then append the shipped closeout. Do not create another tag, reconsume TestPyPI filenames, change version or bypass the protected environment. The tag is delivered; real PyPI publication and public GitHub notes are not yet claimed.
