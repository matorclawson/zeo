**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Recorded by:** the Architect at 2026-10-23T20:58:25Z (date -u)

# Receipt: the operator signed RULING-471 amendment 1, draft r5 ("a release on every merge")

## The signature, verbatim (operator, in the Architect session, 2026-10-23 about 20:58Z)
> "signed RULING-471 amendment 1 r5 8a24b73d, we urgently need the protected executor"

## The exact text signed
- File: projects/zero-employee/design/RULING-471-amendment-1-pypi-release-on-merge-DRAFT-r5.md on branch records/zeo-ledger of rodriveracom/org-zeroemployeeorg.
- sha256 read back from GitHub by the Architect at about 20:58Z: **8a24b73def136a707d90425b3c111c7826e29568afa5c3dfad6019c190fb9dcb**. Its first 8 characters equal the "8a24b73d" in the signature.

## What this does now (its section 6)
- Step 1 of section 6, the operator's signature with the file's sha256, is **complete** with this receipt.
- **No repository is in force yet.** Each golden repository comes into force only once all of section 6.2's conditions read back. Its first release is recorded as the proof receipt (6.3). Until then, section 3a and the section 3 deploy row apply to it as signed (6.5): a gold tag there still comes to the operator as one prepared step.
- **The executor's definition is a reserved path (3c):** the shared release component, each repository's release file and pypi environment, and each consumer's deploy configuration. Changes to them are the operator's rare veto.

## What must be built (the operator: "we urgently need the protected executor")
1. **zeocore:** the one shared release-on-merge component (3a). Its only trigger is a push to gold main. It releases exactly that commit and does the version, tag, changelog, signing hook, release event and optional PyPI upload by trusted publishing. It stores no token, and no key becomes an Actions secret.
2. **On public gold:** it runs as GitHub Actions. **On private gold:** the same component runs on Pomar, triggered by main moving, and Pomar's signed build signs runnables (3b).
3. **The engine's tag name:** the amendment tags as v<version>, while dt-animationstudio's engine tags are engine/v<version>. Its release file keeps its existing tag name; zeocore settles that in the component's options without changing the signed text.
4. **First repositories:** zeocore (PyPI, public) and dt-animationstudio (the engine, private, on Pomar). Each comes into force on its own 6.2 readback.
