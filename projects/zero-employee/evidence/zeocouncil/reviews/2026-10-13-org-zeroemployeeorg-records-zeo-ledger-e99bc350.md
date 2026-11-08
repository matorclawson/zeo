# Interim zeocouncil records review: rodriveracom/org-zeroemployeeorg records/zeo-ledger at e99bc3507f80bd52c0e92dff8ef5a01b73210973 (for the operator's one super PR)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (3 LOW, 3 info) · **SENSITIVE:** signed rulings and operator guides
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, reviewed e3dcc109; the development session checked the one-commit delta to e99bc350 itself (model claude-opus-5-5). **This is not an elder's advice.** Static review. The branch was re-read at e99bc350 before sending.
- **The heads:** main is e4efbfe1, with merge-base 56ff6db8 (the signed r18 commit). Over the merge-base: 176 files added and 1 modified, nothing deleted. None of the added paths exist on main. Review the super PR with the three-dot diff, because the two-dot diff shows main's later history as deletions.
- **e3dcc109 → e99bc350:** one commit, 38 files, all added (zeoconnect after-shots rev-b). Its SHA256SUMS verify 37/37. `--check` is clean, and there are no credential patterns.
- **Checks across the branch:** 19 SHA256SUMS files, 104/104 entries OK. No credential patterns. No file over 1 MB (the largest is a 112 KB PNG).
- **The four signed rulings:**
  - Each signed source recomputes to its signed sha256: r18 at 56ff6db8 (beb660d5…), 471a1 r5 at cfdb9f4a (8a24b73d…), code-signing r5 at 874122b5 (d9615a57…, filed as RULING-472), and storage r4 at 9c4b3b17 (7aba4fac…, filed as RULING-473).
  - **Every filed body after the frontmatter is byte-identical to the signed text.** Only frontmatter changed: genre, status (HELD for 467a3, ACTIVE for the others), scope, landing and source fields, adopted_by, numbered_by, integrator_fields and the ruling numbers. 472 and 473 are unused on main.
- **Guide v10's checkable pins all match:**
  - from zeocouncil 67ed40cd: config-v1.json f89d7919… (app_id 5289508, approver 341600801), lane-v1 4b3610ab…, trusted-v1 fbde796d… (v1; PR #11 replaces it);
  - the four plists at eafe1d1f, merger template v2 07d866a1… (app_id 5279341), signing script v3 133c55b2…;
  - the v3→v10 supersede chain is consistent.

  The register values (762 lines, d730c115…) aren't in git.
- **The one in-place edit (EXCEPTION v1):** only the status DRAFT → SUPERSEDED and a pointer to v2.
- **Status honesty:** RULING-467a3 is HELD, nothing claims step 6 or 7, and the merger is plan-only.
- **LOW 1:** RULING-467a3 §5 needs all three of: the signature, a separate adoption of the merger's delegation, and the qualification. The receipt and the step 5 record name only the signature and the qualification. Name condition 2 there, and in any later HELD-to-ACTIVE edit.
- **LOW 2:** the receipts say only keys listed in `integrator_fields` were added or changed, but `revision` and `supersedes` were removed and `in_force` was reworded. The meaning is kept in all four. List the removed keys, or keep the signed `in_force` verbatim beside the restatement.
- **LOW 3:** guide v10 still says "DRAFT, for the Architect's review", though steps 1-5 are done under it.
- **INFO:**
  - The filed bodies still read "Status: DRAFT" (inherent in keeping them byte-identical; the frontmatter governs).
  - ruling-index.md needs regenerating to list 467a3, 471a1, 472 and 473.
  - The mockups, after-shots and kanban have no git source, so they were checked internally only. pico.min.css, zeo.css, the woff2 and the intake units are byte-identical to zeoconnect's objects.
