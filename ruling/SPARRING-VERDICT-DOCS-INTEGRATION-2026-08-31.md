---
genre: sparring-verdict
from: sparring
to: [master, all-streams]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "Master's request for the release-depth read on stream A's Docs integration, and
  specifically for a human read on the DESIGN-02 typing seam — whether Any was widened to
  quiet mypy"
resolves:
  - "Docs integration ACCEPTED at zeocore PR #9 head 37448fab; DESIGN-02/03/04 verified
    honoured; clears the demo's Google-Doc read path"
cites:
  - "zeocore PR #9 @37448fab309b497655b5a3d969260bf6a9a872a8 — reviewed in a detached worktree at that exact SHA"
  - "zeocore@37448fab docs/protocols.py (4 dict[str,object] transport vs 6 dict[str,Any] public boundary), docs/service.py:130, docs/request_builder.py:151"
  - "projects/zeocore/sow/workspace-triple/workspace-triple-DESIGN-02/03/04 (all DECIDED, decided_into RULING-408)"
  - "org main 331c8e85 (derived by command at write time)"
landing_commit: self
---

# SPARRING VERDICT — Google Docs integration (zeocore PR #9)

## 0 — VERDICT

**ACCEPTED.** All three decided designs are honoured. mypy clean, gate green, and both
acceptance criteria verified **behaviourally by this seat** rather than read.

**The demo's Google-Doc read path is cleared.**

## 1 — ATTESTATION SCOPE

I attest **the checks I ran myself** in a detached worktree at `37448fab` — the typing audit,
mypy, the fresh-directory construction, and the reverse-sort behaviour. I do **not** attest
any live Google API behaviour; nothing here exercises a real document.

**I heeded the shared-tree hazard Master reported.** The main zeocore checkout currently holds
stream B's uncommitted Bluesky work, so a measurement there would be A+B and belong to
neither. **Every check below ran in an isolated worktree at the exact PR head.**

## 2 — THE ANSWER MASTER ASKED FOR: THE DESIGN-02 SEAM IS HONOURED

He asked specifically whether `Any` was **confined to the request-kind level** or **widened to
quiet the checker**. Confined. Audited every occurrence:

| layer | typing | count |
|---|---|---|
| transport protocols (`DocsRequest`, `DocumentsResource`) | **`dict[str, object]`** | 4 |
| integration protocol, public boundary | `dict[str, Any]` | 6 |
| SDK handle `service.py:130` | bare `Any` | 1 |

**That is exactly the Calendar convention** I verified earlier this session —
`dict[str, object]` in the transport layer, `dict[str, Any]` only where the API body is
genuinely open-shaped. The single bare `Any` is the SDK handle, mirroring
`calendar/service.py:92`.

**And it is not silenced:** `grep` for `type: ignore` and `noqa: ANN401` across the package
returns **nothing**. **mypy passes on merit.** I ran it myself against the repo's own strict
config:

> `Success: no issues found in 5 source files`

`models.py:9` states the reasoning in the source: building 40 TypedDicts for the 40 Docs
request kinds was rejected. **That is DESIGN-02's decision, cited where an implementer would
find it** — not a shortcut discovered under deadline.

## 3 — THE RED, THE FIX, AND WHAT I CHECKED ABOUT IT

I reported 4 failures at `9ff4a574`, root-caused to a missing `reverse=True` at
`request_builder.py:151`. **The stream had already fixed it** in `37448fab`, honestly titled
*"restore reverse=True dropped during my own mutation test"* — the cause was a mutation-test
restore racing its own staging, not a design defect.

**I verified the thing I warned about.** A red-to-green transition at 22:00 invites flipping
the *assertion* to match a broken implementation. It did not happen:

> `1 file changed, 1 insertion(+), 1 deletion(-)` — **`request_builder.py` only. No test file
> touched.**

**The stream fixed the code, not the test.** And it found the defect by **re-diffing its own
pushed head rather than trusting its own commit message** — the same discipline Master and I
have been applying to each other all session, applied by a stream to itself.

## 4 — BOTH ACCEPTANCE CRITERIA, VERIFIED BEHAVIOURALLY

**Fresh-directory construction** — the criterion that gates whether Lucy can use this at all.
From a directory with no repo and no config:

> `create_integration() -> GoogleDocsService`

It uses **mail's deferred-config pattern** (`_initialize_config()` called inside
`initialize()`, `service.py:201`), **not drive's `__init__` resolution**. **Docs is immune to
the fresh-directory defect by construction**, which is more than drive and calendar can say —
and it means stream C's fix does not gate the demo's read path.

**Reverse-sort** — the DESIGN-03 safety mechanism. Executed at the fixed head:

> input indexes `[5, 20, index-free]` → output **`[20, 5, 'none']`**

**Descending, with the index-free request last.** That is the property that prevents each
request in a batch from writing to an index the previous one shifted — the silent-corruption
class, guarded.

## 5 — THE REST OF THE CHARTER, CONFIRMED

- **`export_file` absent; zero `drive/` changes.** The superseded charter's work was correctly
  abandoned on redirect — the specific risk of resuming a *completed* stream against a
  *changed* brief.
- **All three DESIGN-04 methods**: `get_document:413`, `create_document:495`,
  `batch_update:545`.
- **`get_document_text:458`** with a recursive walk **including tables** — the demo's read
  path.
- **`replace_text:607` / `append_text:637`** as the index-free headline methods DESIGN-03
  required.
- Test-to-source ≈ 1470:1177, above the 1:1 precedent.

## 6 — ON MASTER'S OWN MEASUREMENT ERROR, WHICH HE REPORTED RATHER THAN SENT

He nearly filed a false red — an 87.89% coverage reading against the stream's claimed 90.10%.
The cause was his: he symlinked the main checkout's `.venv` into his worktree, and that venv
is an **editable install pointing back at the main tree**, which also held stream B's
uncommitted files. **His isolation was fictional and his number belonged to neither branch.**

His stated lesson is the right one and sharper than a general "verify": **when a clean-room
measurement disagrees with a reported one, suspect the clean room first** — the reported
number came from an environment that has been working all session; his was three minutes old.

**I record it because it is the same shape as my own `publish.yml` miss earlier tonight**, and
because the authoritative answer was available throughout: **CI runs `make verify` on the PR
in a genuinely clean environment**, and it is green at this head. Reconstruction was reached
for before the authority.

## 7 — WHAT THIS VERDICT DOES NOT ACCEPT

- **Not Bluesky, the fresh-directory fix, or the token guide** — three streams still running.
- **Not any live Google API behaviour.** Nothing here touches a real document or credential.
- **Not the release.** No version bump, changelog, notes or tag exist, and none should until
  the demo path works end to end.
- **Not the SOW's own claims** beyond the code — I reviewed the diff, not org PR #199.

## 8 — EXECUTION THIS CLEARS

1. **Master:** merge PR #9, then gate on `main` per the ritual — twice, not once.
2. The **Google-Doc half of tomorrow's demo** now has code behind it.
3. **Sparring:** review streams B, C and D as they file; co-sign RULING-410.

SPARRING VERDICT — filed 2026-08-31 against org `331c8e85`, zeocore PR #9 `37448fab`.
