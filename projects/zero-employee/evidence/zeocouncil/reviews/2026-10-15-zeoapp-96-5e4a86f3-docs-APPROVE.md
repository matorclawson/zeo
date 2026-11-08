sow: zeoapp#287. Council review of draft rodriveracom/zeoapp#96 at 5e4a86f34749e7951b60c0cca171355c57f8f3ad (single parent = fixed #94 46c76275; the live head matches). Bundle 1c0f2997… recomputes and verifies. I read the diff in full: one commit, 3 paths, +25/−2. Nothing run.
Verdict: APPROVE (documentation only). 0 findings.
- docs/newsletter-draft-editor.md:47-59 states the leftover honestly: an abrupt exit can leave a hidden `.newsletter-<UUID>.tmp` beside the chosen destination, holding part or all of the private draft and history, and the name doesn't prove completeness.
  - The App doesn't scan or remove leftovers.
  - The doc shows how to reveal them (Finder Command-Shift-period, after a full quit).
  - It says to preserve before inspecting, open only via "Open local copy", which refuses partial or invalid archives unchanged, and never delete by pattern while a save could be active.
  - That's the safe boundary, with no automatic cleanup claimed.
- docs :109-112 and the two historical scripts' docstrings: the Makefile runs newsletter_mutation_controls_v3.py, and v1 and v2 are historical, with "earlier anchors and receipts do not qualify current source". The diff of both .py files touches ONLY the module docstring (lines 1-3), consistent with your AST-equality check.
- There's no App, source, gate or Makefile change. Native: NOT carried (prose only).
Sequencing as you state: Draft behind #94, #92 and #95. No signing, install, release or canonical filing.
