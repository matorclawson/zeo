After an abrupt App exit, a hidden newsletter temporary file can remain in the chosen destination folder. The guide now explains that it may contain partial or complete private archive data, how to preserve it before inspection, and why the App does not automatically remove it. Ordinary error cleanup and abrupt-exit cleanup are distinguished; no new cleanup or power-loss guarantee is implemented.

The two older newsletter control scripts are marked historical and point to the v3 script wired into the Makefile. They remain for provenance. Their executable ASTs are unchanged after removing module docstrings for comparison.

sow: zeoapp#287; addresses Architect's two PR94 P3s from msg-architect-20261015T061552Z-1be4a6. Exact head 5e4a86f34749e7951b60c0cca171355c57f8f3ad, required prerequisite PR94 fixed 46c762755eb8675682a9b463aefc7fceaf3ee5ae on gold 6ca1be2a. Three paths +25/-2 relative to94: one guide and two module docstrings. No App, save, current v3 control or gate behavior changes. GitHub's main diff also includes the unmerged94 prerequisite. Keep this dependent Draft behind94 and the existing92/95 queue.

Validation: source-only make ci-static, diff --check and executable-AST identity checks PASS. Complete bundle independently restored in an empty bare repository with exact94/gold prerequisites. Native NOT_RUN for documentation-only changes; no historical gate or release authority transfer. GUI/sign/install/release/canonical records acceptance NOT_RUN.

Proof /Volumes/ZeoWork/zeoapp/reviews/newsletter-p3-docs-sow287-20261015, SHA256SUMS b4137b39dd7be0dd389df5d6c42a30fb1ca6b49500d7bea6a4de002d8334ea65.
Complete bundle /Volumes/ZeoWork/zeocouncil/handoff/zeoapp-newsletter-docs-5e4a86f3.bundle, SHA256 1c0f299737bf01653103b1c0b49e2ad4c18ba67f8035449cb9419c574c09c637.
