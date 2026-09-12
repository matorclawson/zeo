# Sparring independent review: org PR659 final candidate ef1b52a1 (delta f1172fca..ef1b52a1)

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING
**Reviewer:** Sparring seat, generation-3, GitHub profrod-sparring (id 210677307), identity verified via guarded `gh api user` this session series.
**Commission:** Principal, 2026-09-09 (operator-authorized independent approval workflow). Execution model: AGENT.
**Attestation scope:** consistency with doctrine and the SOW chain, verified at the bytes in the assigned org workspace. This document is the committed review body for a head-bound GitHub approval of ORG PR659 ONLY. It makes no claim about runtime PR105, whose review proceeds separately.

## Ground reviewed

- Delta: `f1172fca..ef1b52a19b740987dcebfa1f478c6ddecb6aec76` — exactly TWO commits (36f8f940, ef1b52a1), two files, +188/−0, read whole from the assigned org workspace. Reverse range `ef1b52a1..f1172fca` is EMPTY: f1172fca is fully contained, nothing was dropped or rewritten.
- Base of this delta, `f1172fca`, was byte-reviewed by this seat on 2026-09-09 (review v1, org commit e1fece7f): org CI consolidation verified to reduce cost without reducing validation. That verdict stands and is incorporated.
- PR659 live head read via this seat's own granted `gh pr view 659 --json ...`: number 659, state OPEN, base `main`, head exactly `ef1b52a19b740987dcebfa1f478c6ddecb6aec76`.

## File 1: SOW-08 (`operator-runtime-restoration-SOW-08-managed-review-findings-and-completion-repairs.md`, +91)

Byte-verified IDENTICAL (`diff` of the PR-head blob against the workspace copy) to the SOW-08 this seat read in full and worked from across this session series. Content independently corroborated where it intersects this seat's own verification: the Master findings it embeds were re-verified resolved at the bytes in this seat's runtime reviews v2/v3; the "Sparring will issue a new independent revision after repairs" commitment it records has been discharged (v2, v3 filed and committed); the provider-permission section's claims (grants pre-existing, no bypass, guarded wrapper enforcing committed body and exact head) were verified against `terminal_provider_arguments.go` and `seatprofile/workflow.go` in review v2. Honest scoping is preserved throughout: pre-repair CI results are explicitly not certification of pending code; external dependencies (administrative CI cutover, SSH enrollment) are named, not claimed.

## File 2: `tools/stream-instruments/issue602-restoration-packet-build-v8.py` (+97)

Read whole, plus diffed against committed v7 to isolate what v8 actually changes:

1. **Wider source coverage** — adds `src/tests/scripts/docs/.github/.release` roots and `pyproject.toml`/`uv.lock` to the packed sources: the commissioned "full runtime/Python/workflow sources."
2. **Explicit evidence index** — the hardcoded evidence list becomes `evidence-index-v1.json`, validated at read: list-of-strings, unique, bare filenames only (`Path(name).name == name`, `.`/`..` refused — no path traversal).
3. **New output name**, and — notably correct — **`proven-at` honestly downgraded** from v7's proven SHA to `pending exact-byte offline verification`: a changed instrument refuses to wear its predecessor's proof, exactly the instrument-provenance rule. The proof is to be earned when the final packet is exercised; no approval claims are embedded (the verifier docstring says so explicitly).

Doctrine and must-NOT checks, all clear:
- **Append-only naming honored:** v8 is a NEW file; v1–v7 preserved in the same directory.
- **Exact-byte provenance:** asserts a clean tree and exact requested HEAD before packing; all content is read from Git objects (`git show REV:path`), never the working tree.
- **Refuse-or-idempot:** outputs open with `x`/`xb` — a re-run refuses rather than overwrites.
- **No secrets, no network:** subprocess calls are local `git` against the given repository and `sys.executable -I` for the verifier; no environment, credential, or network access anywhere.
- **Self-verifying:** the built packet embeds the committed offline verifier (`issue602-restoration-packet-verify-v1.py`, pre-existing at this head with its own proven-at) and is verified in isolated mode before the digest receipt is emitted. The verifier's integrity method is manifest-marker + real Git-object based: it recomputes SHA-1 object ids over embedded commit/tree objects and walks the trees to bind every source path — not markdown parsing.

Non-blocking notes (ordinary follow-up, none blocks):
- The dynamic code-fence sizing counts only whitespace-delimited all-backtick tokens; a backtick run adjacent to other characters could exceed the fence and cosmetically break RENDERING of one section. Verification is unaffected (offset/sha256/git-object based).
- The builder's gates are `assert` statements, disabled under `python -O`; invocation-controlled, worth a hardening pass to explicit raises.
- `review-guide-v1.md` and `evidence-index-v1.json` are build-time inputs beside the script, not committed in this delta; acceptable for an instrument whose output packet is self-evidencing and digest-receipted, noting it here so the final packet run states what index it used.

## Verdict

**NO BLOCKERS FOUND** in `f1172fca..ef1b52a1`. The delta is a truthful record of the findings-and-repairs cycle (independently corroborated at the runtime bytes by this seat) plus a conservatively built, honestly labeled packet instrument that will earn its proof when exercised. Together with this seat's standing v1 verdict on everything up to `f1172fca`, the full PR659 content is consistent with doctrine and the SOW chain.

**Approval basis.** This review justifies a GitHub approval of ORG PR659 bound to exactly `ef1b52a19b740987dcebfa1f478c6ddecb6aec76`; any other head voids it. Submitted through the guarded review workflow (exact-head `--commit` compiled to the provider's `commit_id`; committed body — this file). Runtime PR105 is explicitly NOT approved by this document and awaits its own final delta review and Master disposition.
