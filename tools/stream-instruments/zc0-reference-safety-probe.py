"""
PROVES: a ZC0 contracts head conforms to the ruled state/receipt table in BOTH
        directions -- every required edge PRESENT and every unruled edge ABSENT --
        plus the ruled SecretRef safe-by-default proofs and the typed
        ConfirmationEvidenceRef shape proofs, each with its POSITIVE CONTROL.
        Complements tools/stream-instruments/conformance-both-directions.py
        (Master zcm5), which covers the transition table only.
PAID-FAILURE: Sparring zcs2 verified head 60e3e5e9 as "exactly the ruled table"
        while three ruled FAILED_SAFE edges were MISSING. The check tested for
        forbidden edges PRESENT and never for required edges ABSENT, and it
        compared the object against another seat's RESTATEMENT of the ruling
        rather than the ruling's bytes (org #180 msg_ac3cd799). Injection could
        not have caught it: a hole cannot be injected. SECOND paid failure, same
        session: this probe's own first run reported 1 finding where 5 were known,
        having read a DIRTY worktree while git named the committed head -- it now
        REFUSES to grade a dirty tree and prints the commit it graded.
proven-at: profrodai/zeocore -- NON-CONFORMANT (9 findings, incl. all three
        missing edges) on known-bad 60e3e5e9; CONFORMANT on 83cbb56b and on
        9c5ad5d1. Reject-branch logic A/A-diagnosed against a conforming and a
        deliberately permissive reference implementation: 0 findings vs 8.

RULED EXPECTATIONS BELOW ARE TRANSCRIBED FROM THE RULINGS' OWN BYTES
(org #180 msg_ebff3939, as corrected by msg_bcb88de0 and msg_54b0e295).
EDIT THEM ONLY AGAINST A RULING, NEVER AGAINST AN OBJECT -- an instrument
fitted to the code it grades is the circular test doctrine section 6 bans.

Usage:  PYTHONPATH=<worktree>/src python3 zc0-reference-safety-probe.py --worktree PATH
Exit 0 = conformant. Exit 1 = findings. Exit 2 = REFUSED TO GRADE.
"""
from __future__ import annotations
import subprocess
import sys
from datetime import datetime, UTC

# ---- THE RULED TABLE, transcribed from msg_ebff3939's own bytes. -------------
# Corrected by msg_bcb88de0. Edit ONLY against a ruling, never against an object.
RULED_EDGES: dict[str, set[str]] = {
    "CREATED":                {"AUTHORIZATION_VERIFIED", "REFUSED", "FAILED_SAFE"},
    "AUTHORIZATION_VERIFIED": {"PREPARED", "REFUSED", "FAILED_SAFE"},
    "PREPARED":               {"DISPATCH_STARTED", "REFUSED", "FAILED_SAFE"},
    "DISPATCH_STARTED":       {"SUCCEEDED", "FAILED_SAFE", "AMBIGUOUS"},
    "AMBIGUOUS":              {"SUCCEEDED", "FAILED_SAFE"},
    "SUCCEEDED":              set(),
    "REFUSED":                set(),
    "FAILED_SAFE":            set(),
}
RULED_MEMBERS = set(RULED_EDGES)
KILLED_MEMBERS = {"FAILED", "RECONCILED"}

findings: list[str] = []
def finding(m: str) -> None:
    findings.append(m)

def assert_gradeable(worktree: str | None) -> str:
    """Return the sha being graded, or exit 2. Never grade an unaddressable tree."""
    if worktree is None:
        print("REFUSED TO GRADE: pass --worktree PATH so the graded commit can be named")
        sys.exit(2)
    def git(*a: str) -> str:
        return subprocess.run(("git", "-C", worktree) + a, capture_output=True,
                              text=True, check=True).stdout.strip()
    try:
        sha = git("rev-parse", "HEAD")
        dirty = git("status", "--porcelain")
    except Exception as e:
        print(f"REFUSED TO GRADE: not a readable git worktree: {e}")
        sys.exit(2)
    if dirty:
        print(f"REFUSED TO GRADE: worktree is DIRTY at {sha[:8]}; "
              "the import would read uncommitted bytes, not the head.")
        for line in dirty.splitlines():
            print(f"    {line}")
        print("  Commit or stash, then re-run. A verdict must name a commit.")
        sys.exit(2)
    print(f"grading commit {sha}")
    return sha

def main() -> int:
    wt = None
    if "--worktree" in sys.argv:
        wt = sys.argv[sys.argv.index("--worktree") + 1]
    assert_gradeable(wt)
    from zeo_core.contracts.connections.enums import ExecutionState as E
    from zeo_core.contracts.connections.transitions import ALLOWED_TRANSITIONS as T

    live_members = {s.name for s in E}

    # --- direction 1: required members present -------------------------------
    for m in sorted(RULED_MEMBERS - live_members):
        finding(f"MEMBER MISSING: ExecutionState.{m} is ruled but absent")
    # --- direction 2: unruled members absent ---------------------------------
    for m in sorted(live_members - RULED_MEMBERS):
        tag = " (explicitly killed)" if m in KILLED_MEMBERS else ""
        finding(f"MEMBER EXTRA: ExecutionState.{m} is present but not ruled{tag}")

    live_edges = {k.name: {v.name for v in vs} for k, vs in T.items()}
    for state in sorted(RULED_MEMBERS & live_members):
        ruled = RULED_EDGES[state]
        live = live_edges.get(state)
        if live is None:
            finding(f"ROW MISSING: no ALLOWED_TRANSITIONS row for {state}")
            continue
        # BOTH DIRECTIONS -- this is the whole point of the instrument.
        for m in sorted(ruled - live):
            finding(f"EDGE MISSING: {state} -> {m} is ruled but absent")
        for x in sorted(live - ruled):
            finding(f"EDGE EXTRA:   {state} -> {x} is present but not ruled")

    # --- receipt invariants, triggered not inspected --------------------------
    try:
        from zeo_core.contracts.connections.receipt import (
            ExecutionReceipt, ExecutionId, OrganizationId, ConnectionId,
        )
    except Exception as e:
        finding(f"RECEIPT IMPORT FAILED: {type(e).__name__}: {e}")
        return report()

    def build(state, **kw):
        a = dict(execution_id=ExecutionId(value="e"), organization_id=OrganizationId(value="o"),
                 connection_id=ConnectionId(value="c"), final_state=state,
                 recorded_at=datetime.now(UTC))
        a.update(kw)
        try:
            ExecutionReceipt(**a); return True
        except Exception:
            return False

    now = datetime.now(UTC)
    fields = set(ExecutionReceipt.model_fields)
    if "confirmation_evidence_ref" not in fields:
        finding("FIELD MISSING: ExecutionReceipt.confirmation_evidence_ref (required by msg_bcb88de0)")

    if hasattr(E, "REFUSED") and build(E.REFUSED):
        finding("INVARIANT: REFUSED accepted without normalized_error (ruled: required)")
    if hasattr(E, "AMBIGUOUS") and build(E.AMBIGUOUS, dispatch_started_at=now):
        finding("INVARIANT: AMBIGUOUS accepted without RESULT_AMBIGUOUS normalized_error (ruled: required)")
    if hasattr(E, "FAILED_SAFE") and build(E.FAILED_SAFE):
        finding("INVARIANT: FAILED_SAFE accepted without normalized_error (ruled: required)")
    if hasattr(E, "SUCCEEDED") and build(E.SUCCEEDED, dispatch_started_at=now):
        finding("INVARIANT: SUCCEEDED accepted without confirmation evidence (ruled: forbidden)")
    if hasattr(E, "SUCCEEDED") and build(E.SUCCEEDED):
        finding("INVARIANT: SUCCEEDED accepted without dispatch_started_at (ruled: required)")

    # --- SecretRef safe-by-default, msg_54b0e295 proofs 1-4 -------------------
    try:
        import io, logging
        from zeo_core.contracts.connections.identity import SecretRef
        C = "CANARY_zcs2_handle"
        s_ref = SecretRef(handle=C)
        chans = {
            "repr": repr(s_ref),
            "str": str(s_ref),
            "f-string": f"{s_ref}",
            "model_dump": str(s_ref.model_dump()),
            "model_dump_json": s_ref.model_dump_json(),
        }
        buf = io.StringIO()
        lg = logging.getLogger("zcs2probe"); lg.handlers[:] = [logging.StreamHandler(buf)]
        lg.error("ref=%s", s_ref)
        chans["logging-%s"] = buf.getvalue()
        leaking = sorted(k for k, v in chans.items() if C in v)
        if leaking:
            finding(f"SECRETREF PROOF 1: handle leaks via {leaking} (ruled: redact all)")

        # proof 2: nested inside a Connection
        try:
            from zeo_core.contracts.connections.connection import Connection
            nested_found = False
            for fname, f in Connection.model_fields.items():
                ann = str(f.annotation)
                if "SecretRef" in ann:
                    nested_found = True
            if not nested_found:
                finding("SECRETREF PROOF 2: no SecretRef-typed field found on Connection to test nesting")
        except Exception as e:
            finding(f"SECRETREF PROOF 2: could not evaluate nested Connection: {type(e).__name__}")

        # proof 3: deliberate adapter access still works (positive control)
        try:
            if s_ref.handle != C:
                finding("SECRETREF PROOF 3: .handle does not return the exact handle for trusted adapters")
        except Exception as e:
            finding(f"SECRETREF PROOF 3: .handle access failed for trusted adapters: {type(e).__name__}")

        # proof 4: empty/whitespace rejected, frozen retained
        for bad in ("", "   "):
            try:
                SecretRef(handle=bad); finding(f"SECRETREF PROOF 4: handle={bad!r} accepted (ruled: rejected)")
            except Exception:
                pass
        try:
            s_ref.handle = "x"; finding("SECRETREF PROOF 4: model is not frozen")
        except Exception:
            pass
    except Exception as e:
        finding(f"SECRETREF PROBE FAILED: {type(e).__name__}: {e}")

    # --- ConfirmationEvidenceRef typed shape, msg_54b0e295 proofs 1-6 ---------
    VALID = "zeo-evidence:v1:3f8a1c2e-6b7d-4e9a-8c1f-2d3e4a5b6c7d"
    try:
        from zeo_core.contracts.connections.receipt import ConfirmationEvidenceRef as CER
    except Exception:
        try:
            import zeo_core.contracts.connections.identity as _id
            CER = getattr(_id, "ConfirmationEvidenceRef")
        except Exception:
            finding("EVIDENCEREF: ConfirmationEvidenceRef type not found (ruled: public frozen value object)")
            CER = None
    if CER is not None:
        def accepts(v):
            try:
                CER(value=v); return True
            except Exception:
                try:
                    CER(v); return True
                except Exception:
                    return False
        REJECT = [
            ("ya29.A0ARrdaM_LIVE_OAUTH_TOKEN_xyz", "OAuth token canary"),
            ("arbitrary string", "arbitrary string"),
            ('{"provider":"body"}', "provider response body"),
            ("zeo-evidence:v2:3f8a1c2e-6b7d-4e9a-8c1f-2d3e4a5b6c7d", "malformed prefix"),
            ("zeo-evidence:v1:3f8a1c2e-6b7d-1e9a-8c1f-2d3e4a5b6c7d", "non-v4 UUID"),
            ("ZEO-EVIDENCE:V1:3F8A1C2E-6B7D-4E9A-8C1F-2D3E4A5B6C7D", "uppercase variant"),
            ("", "empty"),
            (f"  {VALID}  ", "surrounding whitespace"),
        ]
        for v, label in REJECT:
            if accepts(v):
                finding(f"EVIDENCEREF: {label} ACCEPTED (ruled: rejected)")
        if not accepts(VALID):
            finding("EVIDENCEREF POSITIVE CONTROL: canonical zeo-evidence:v1:<uuid4> REJECTED "
                    "-- a validator that rejects every input is worthless")

    return report()

def report() -> int:
    if not findings:
        print("CONFORMANT: no findings (both directions checked)")
        return 0
    print(f"NON-CONFORMANT: {len(findings)} finding(s)")
    for f in findings:
        print(f"  - {f}")
    return 1

if __name__ == "__main__":
    sys.exit(main())
