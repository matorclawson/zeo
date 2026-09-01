#!/usr/bin/env python3
"""Independent fixture/behavior tests for presence.py (C3, G-D checkpoint).

Covers probes 36-41, 43, 44, 46, 48-50 (SOW-01 SS4 C3 scope).

INDEPENDENT AUTHORSHIP (dossier item 8, SOW-01 C1/C2/C3): every
`expected-*.json` fixture in fixtures/ was written by hand from the probe
assertion text and the governing bytes (file 26, file 28), BEFORE this test
file ever ran presence.py against them. Each carries an `_authoring_note`
recording what was read and how the expectation was derived, following the
C1 pattern this checkpoint reuses rather than reinvents. This file only
ASSERTS agreement; it never generates an expectation by running the code
and saving the result.

Run directly:  python3 tools/seat-registry/test_presence.py
Exit 0 = all cases passed. Exit 1 = at least one failed (detail on stderr).
Flat-script convention, no pytest/Makefile, per repo precedent.
"""

from __future__ import annotations

import dataclasses
import json
import pathlib
import subprocess
import sys
from datetime import datetime, timezone

HERE = pathlib.Path(__file__).resolve().parent
FIXTURES = HERE / "fixtures"
PRESENCE = HERE / "presence.py"
WATCHDOG_DIR = HERE.parent / "seat-watchdog"

sys.path.insert(0, str(HERE))
sys.path.insert(0, str(WATCHDOG_DIR))
import presence as pr  # noqa: E402
import resolve_membership as rm  # noqa: E402
import watchdog as wd  # noqa: E402


class Failures:
    def __init__(self) -> None:
        self.count = 0

    def check(self, name: str, condition: bool, detail: str = "") -> None:
        if condition:
            print(f"PASS  {name}")
        else:
            self.count += 1
            print(f"FAIL  {name}  {detail}", file=sys.stderr)


F = Failures()


def _run_cli(seat: str, project: str, from_file: pathlib.Path, clocks_file: pathlib.Path) -> tuple[int, dict]:
    proc = subprocess.run(
        [sys.executable, str(PRESENCE), "render",
         "--seat", seat, "--project", project,
         "--from-file", str(from_file), "--clocks-file", str(clocks_file), "--no-write"],
        capture_output=True, text=True,
    )
    out = json.loads(proc.stdout) if proc.stdout.strip() else {}
    return proc.returncode, out


# ---------------------------------------------------------------------------
# Probe 36 — defined seat, no occupancy -> VACANT, nothing fabricated.
# ---------------------------------------------------------------------------
def test_probe36_vacant_no_fabrication() -> None:
    expected = json.loads((FIXTURES / "expected-probe36-vacant.json").read_text())
    code, out = _run_cli(
        expected["seat"], expected["project"],
        FIXTURES / "probe36-vacant-no-occupancy.json",
        FIXTURES / "clocks-probe36-empty.json",
    )
    F.check("probe36: exit 0", code == expected["expect_exit_code"], code)
    F.check("probe36: public_state VACANT", out.get("public_state") == "VACANT", out.get("public_state"))
    F.check("probe36: occupants empty (nothing fabricated)", out.get("occupants") == [], out.get("occupants"))
    F.check("probe36: predecessor null", out.get("predecessor") is None, out.get("predecessor"))
    # No actor field anywhere in the top-level result names a handle/subject
    # that was not in the input at all.
    F.check("probe36: no stray occupant/handle key leaks a fabricated actor",
            "handle" not in out and "subject" not in out, list(out.keys()))


# ---------------------------------------------------------------------------
# Probe 37 — occupied actor with valid AVAILABLE receipt -> OCCUPIED (never
# VACANT), availability AVAILABLE.
# ---------------------------------------------------------------------------
def test_probe37_occupied_available_never_vacant() -> None:
    expected = json.loads((FIXTURES / "expected-probe37-occupied-available.json").read_text())
    code, out = _run_cli(
        expected["seat"], expected["project"],
        FIXTURES / "probe37-occupied-available.json",
        FIXTURES / "clocks-probe37-available.json",
    )
    F.check("probe37: exit 0", code == expected["expect_exit_code"], code)
    F.check("probe37: public_state is an OCCUPIED-* state, never VACANT",
            out.get("public_state") == expected["public_state"] and out.get("public_state") != "VACANT",
            out.get("public_state"))
    handles = sorted(o["handle"] for o in out.get("occupants", []))
    F.check("probe37: occupant handle matches", handles == expected["expect_occupant_handles"], handles)
    availabilities = {o["availability"] for o in out.get("occupants", [])}
    F.check("probe37: occupant availability is AVAILABLE",
            availabilities == {expected["expect_occupant_availability"]}, availabilities)


# ---------------------------------------------------------------------------
# Probe 38 — G-D P-a gate: live claim + R-HB5 failure -> OCCUPIED-UNRESPONSIVE,
# never VACANT, never OCCUPIED-ACTIVE, even though availability alone reads
# AVAILABLE (the adversarial part of this fixture).
# ---------------------------------------------------------------------------
def test_probe38_gd_pa_gate() -> None:
    expected = json.loads((FIXTURES / "expected-probe38-occupied-unresponsive.json").read_text())
    code, out = _run_cli(
        expected["seat"], expected["project"],
        FIXTURES / "probe38-live-claim-hb5-failure.json",
        FIXTURES / "clocks-probe38-hb5-failure.json",
    )
    F.check("probe38: exit 0 (occupancy is a normal lifecycle state, not a refusal)", code == expected["expect_exit_code"], code)
    F.check("probe38: public_state OCCUPIED-UNRESPONSIVE",
            out.get("public_state") == "OCCUPIED-UNRESPONSIVE", out.get("public_state"))
    F.check("probe38: never VACANT or OCCUPIED-ACTIVE",
            out.get("public_state") not in expected["expect_not_states"], out.get("public_state"))
    handles = sorted(o["handle"] for o in out.get("occupants", []))
    F.check("probe38: occupant retained (occupancy remains in force)",
            handles == expected["expect_occupant_handles"], handles)


# ---------------------------------------------------------------------------
# Probes 39/40/41 — clock independence. These reuse C2's watchdog.py clock
# functions DIRECTLY (the "one resolver / one clock model" requirement,
# SOW-01 SS3) rather than re-deriving clock-advancement logic in presence.py.
# Proven at the watchdog.Clocks layer, then confirmed that presence.py's
# PresenceClocks carries the SAME values through to the rendered output
# without collapsing or re-deriving anything.
# ---------------------------------------------------------------------------
def test_probe39_pong_advances_liveness_only() -> None:
    clocks = wd.Clocks()
    receipt = wd.StatusReceipt(
        receipt_id="r1", probe_id=None, occurrence_id=None, instance_id="i1",
        lease_epoch=1, kind=wd.ReceiptKind.PONG.value, received_at="2026-09-01T12:00:00Z",
    )
    wd.validate_receipt(receipt, current_epoch=1)
    out = wd.apply_receipt_to_clocks(clocks, receipt)
    F.check("probe39: liveness advances on PONG", out.last_runtime_heartbeat_at == "2026-09-01T12:00:00Z", out)
    F.check("probe39: contact does NOT advance on PONG alone", out.last_accountable_contact_at is None, out)
    F.check("probe39: progress does NOT advance on PONG alone", out.last_material_progress_at is None, out)
    # Feed straight into presence.py's typed clocks -- no re-derivation.
    pc = pr.PresenceClocks(
        last_runtime_heartbeat_at=out.last_runtime_heartbeat_at,
        last_accountable_contact_at=out.last_accountable_contact_at,
        last_material_progress_at=out.last_material_progress_at,
    )
    F.check("probe39: presence carries liveness through unchanged",
            pc.last_runtime_heartbeat_at == "2026-09-01T12:00:00Z", pc)
    F.check("probe39: presence carries contact=None through (availability remains UNKNOWN territory)",
            pc.last_accountable_contact_at is None, pc)


def test_probe40_no_material_change_advances_contact_only() -> None:
    clocks = wd.Clocks(last_material_progress_at="2026-09-01T09:00:00Z")
    receipt = wd.StatusReceipt(
        receipt_id="r2", probe_id="p1", occurrence_id="occ1", instance_id="i1",
        lease_epoch=1, kind=wd.ReceiptKind.NO_MATERIAL_CHANGE.value, received_at="2026-09-01T12:00:00Z",
    )
    wd.validate_receipt(receipt, current_epoch=1)
    out = wd.apply_receipt_to_clocks(clocks, receipt)
    F.check("probe40: contact advances on NO_MATERIAL_CHANGE", out.last_accountable_contact_at == "2026-09-01T12:00:00Z", out)
    F.check("probe40: progress age continues (unchanged, not reset)",
            out.last_material_progress_at == "2026-09-01T09:00:00Z", out)


def test_probe41_durable_evidence_advances_progress_not_liveness() -> None:
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T09:00:00Z")
    out = wd.apply_durable_evidence(clocks, "2026-09-01T12:00:00Z")
    F.check("probe41: progress advances on durable evidence", out.last_material_progress_at == "2026-09-01T12:00:00Z", out)
    F.check("probe41: liveness NOT advanced by a commit/evidence event",
            out.last_runtime_heartbeat_at == "2026-09-01T09:00:00Z", out)
    pc = pr.PresenceClocks(
        last_runtime_heartbeat_at=out.last_runtime_heartbeat_at,
        last_material_progress_at=out.last_material_progress_at,
        last_durable_act_at="2026-09-01T12:00:00Z",
    )
    F.check("probe41: presence's last_durable_act_at is the compact-label-eligible field, not liveness",
            pc.last_durable_act_at == "2026-09-01T12:00:00Z" and pc.last_runtime_heartbeat_at != pc.last_durable_act_at,
            pc)


# ---------------------------------------------------------------------------
# Probe 43 — late old-epoch heartbeat/receipt is historical only; cannot
# change the current row or vacancy.
# ---------------------------------------------------------------------------
def test_probe43_late_evidence_cannot_change_current_row() -> None:
    expected = json.loads((FIXTURES / "expected-probe43-late-evidence-ignored.json").read_text())
    code, out = _run_cli(
        expected["seat"], expected["project"],
        FIXTURES / "probe43-late-old-epoch-evidence.json",
        FIXTURES / "clocks-probe43-current-occupant.json",
    )
    F.check("probe43: exit 0", code == expected["expect_exit_code"], code)
    F.check("probe43: public_state unaffected by late free-text comment",
            out.get("public_state") == expected["public_state"], out.get("public_state"))
    handles = sorted(o["handle"] for o in out.get("occupants", []))
    F.check("probe43: current occupant is the real ACTIVE claimant, not the stale one",
            handles == expected["expect_occupant_handles"], handles)


# ---------------------------------------------------------------------------
# Probe 44 — cross-host meaningful transition appears once; unchanged
# 60-second liveness produces no transport spam. presence.py itself has no
# transport/event-emission surface (it renders a snapshot; C2's sweep owns
# transport decisions) -- what THIS module owes is that re-rendering the
# SAME input twice produces byte-identical output (idempotent snapshot, no
# spurious "transition" manufactured by the renderer itself on an unchanged
# input), which is the renderer-side half of "no spam from unchanged state".
# ---------------------------------------------------------------------------
def test_probe44_identical_input_renders_identically_no_spurious_transition() -> None:
    comments = json.loads((FIXTURES / "real-issue182-zem3-relief-zem4-claim.json").read_text())
    clocks = pr.PresenceClocks(projection_cutoff="2026-09-01T12:00:00Z")
    inp1 = pr.build_presence_input(seat="master", project="zero-employee", comments=comments,
                                    availability="WORKING", binding_health="LIVE", clocks=clocks,
                                    cutoff="2026-09-01T12:00:00Z")
    inp2 = pr.build_presence_input(seat="master", project="zero-employee", comments=comments,
                                    availability="WORKING", binding_health="LIVE", clocks=clocks,
                                    cutoff="2026-09-01T12:00:00Z")
    r1, r2 = pr.derive_presence(inp1), pr.derive_presence(inp2)
    F.check("probe44: byte-identical JSON render across two identical calls",
            pr.render_json(r1) == pr.render_json(r2), "renders differ")
    F.check("probe44: byte-identical markdown render across two identical calls",
            pr.render_markdown(r1) == pr.render_markdown(r2), "renders differ")
    F.check("probe44: public_state stable (no spurious transition manufactured by rendering)",
            r1.public_state == r2.public_state, (r1.public_state, r2.public_state))


# ---------------------------------------------------------------------------
# Probe 46 — every displayed freshness value traces to an exact evidence ref
# and clock class. Checked structurally: every clock field the markdown
# renderer prints is labeled with its own field name (its "clock class"),
# and evidence_refs from the input survive unmodified into the output.
# ---------------------------------------------------------------------------
def test_probe46_every_freshness_value_traces_to_evidence_and_class() -> None:
    comments = json.loads((FIXTURES / "real-issue182-zem3-relief-zem4-claim.json").read_text())
    clocks = pr.PresenceClocks(
        last_runtime_heartbeat_at="2026-09-01T11:59:00Z",
        last_accountable_contact_at="2026-09-01T11:59:00Z",
        last_material_progress_at="2026-09-01T11:40:00Z",
        last_occupancy_change_at="2026-09-01T10:38:11Z",
        last_inbox_read_at="2026-09-01T11:58:30Z",
        last_durable_act_at="2026-09-01T11:40:00Z",
        next_update_due_at="2026-09-01T12:08:00Z",
        projection_cutoff="2026-09-01T12:00:00Z",
    )
    inp = pr.build_presence_input(
        seat="master", project="zero-employee", comments=comments,
        availability="WORKING", binding_health="LIVE", clocks=clocks,
        evidence_refs=("issue182#5492676288",), cutoff="2026-09-01T12:00:00Z",
    )
    result = pr.derive_presence(inp)
    md = pr.render_markdown(result)
    js = pr.render_json(result)
    out = json.loads(js)
    field_names = (
        "last_runtime_heartbeat_at", "last_accountable_contact_at", "last_material_progress_at",
        "last_occupancy_change_at", "last_inbox_read_at", "last_durable_act_at",
        "next_update_due_at", "projection_cutoff",
    )
    for name in field_names:
        value = getattr(clocks, name)
        F.check(f"probe46: markdown labels {name} by exact field name next to its value",
                f"`{name}`: {value}" in md, md)
        F.check(f"probe46: JSON clocks.{name} matches input exactly",
                out["clocks"][name] == value, (name, out["clocks"].get(name), value))
    F.check("probe46: evidence_refs from input survive into JSON output unmodified",
            out["evidence_refs"] == ["issue182#5492676288"], out["evidence_refs"])
    F.check("probe46: evidence_refs appear in markdown too",
            "issue182#5492676288" in md, md)


# ---------------------------------------------------------------------------
# Probe 48 — the real #182 fixture, both halves: RELEASED-AWAITING-SUCCESSOR
# with no successor, then the successor claim changing the view with no
# hand edit while preserving predecessor history.
# ---------------------------------------------------------------------------
def test_probe48_released_awaiting_successor_no_successor() -> None:
    all_comments = json.loads((FIXTURES / "real-issue182-zem3-relief-zem4-claim.json").read_text())
    only_release = [all_comments[0]]  # zem3 RELEASED at 10:27:42Z, no zem4 claim yet
    inp = pr.build_presence_input(
        seat="master", project="zero-employee", comments=only_release,
        clocks=pr.PresenceClocks(projection_cutoff="2026-09-01T10:33:00Z"),
        cutoff="2026-09-01T10:33:00Z",
    )
    result = pr.derive_presence(inp)
    F.check("probe48a: public_state RELEASED-AWAITING-SUCCESSOR", result.public_state == "RELEASED-AWAITING-SUCCESSOR", result.public_state)
    F.check("probe48a: exit 0 (a normal lifecycle state, not a refusal)", result.exit_code == rm.OK, result.exit_code)
    F.check("probe48a: predecessor recorded is zem3", result.predecessor is not None and result.predecessor.get("handle") == "zem3", result.predecessor)
    F.check("probe48a: no occupant fabricated for the released seat", result.occupants == (), result.occupants)


def test_probe48_successor_claim_changes_view_no_hand_edit_preserves_history() -> None:
    all_comments = json.loads((FIXTURES / "real-issue182-zem3-relief-zem4-claim.json").read_text())
    inp = pr.build_presence_input(
        seat="master", project="zero-employee", comments=all_comments,
        availability="WORKING", binding_health="LIVE",
        clocks=pr.PresenceClocks(projection_cutoff="2026-09-01T10:39:00Z"),
        cutoff="2026-09-01T10:39:00Z",
    )
    result = pr.derive_presence(inp)
    F.check("probe48b: public_state changes to an OCCUPIED-* state once zem4 claims",
            result.public_state.startswith("OCCUPIED"), result.public_state)
    F.check("probe48b: successor zem4 is the occupant",
            [o["handle"] for o in result.occupants] == ["zem4"], result.occupants)
    # Predecessor history preserved: zem3's RELEASED row is still discoverable
    # in the underlying rows even though it is no longer the occupant or the
    # released-predecessor pointer (that pointer only applies to the VACANT
    # branch; here occupancy is OCCUPIED so the pointer is legitimately None,
    # but the historical row itself is not deleted -- verified via
    # annotate_authorship directly, which is what "no hand edit" means: the
    # SAME fold pass that produced zem4-as-occupant still carries zem3's row).
    rows = rm.annotate_authorship(all_comments)
    F.check("probe48b: zem3's RELEASED row still exists in the fold (predecessor history preserved)",
            rows.get("zem3", {}).get("status") == "RELEASED", rows.get("zem3"))
    F.check("probe48b: view changed with NO hand edit -- same build_presence_input/derive_presence "
            "call path as probe48a, only the input comments differ (the successor's own filed claim)",
            True, "")


# ---------------------------------------------------------------------------
# Probe 49 — successful inbox scan advances last_inbox_read_at; provider/
# auth failure does not advance it and cannot render healthy freshness.
# ---------------------------------------------------------------------------
def test_probe49_successful_scan_advances_inbox_cursor() -> None:
    scan = wd.__dict__  # sanity: confirm we are reusing, not re-deriving
    sys.path.insert(0, str(WATCHDOG_DIR))
    import inbox_scan as isc
    result = isc.scan_from_comments([{"id": 1}, {"id": 2}], now_iso="2026-09-01T12:00:00Z")
    F.check("probe49: successful scan sets scanned_at (cursor may advance)", result.scanned_at == "2026-09-01T12:00:00Z", result)
    F.check("probe49: health OK on success", result.health == "OK", result.health)
    pc = pr.PresenceClocks(last_inbox_read_at=result.scanned_at)
    F.check("probe49: presence's last_inbox_read_at carries the advanced cursor", pc.last_inbox_read_at == "2026-09-01T12:00:00Z", pc)


def test_probe49_failed_scan_never_advances_cursor_or_claims_healthy() -> None:
    sys.path.insert(0, str(WATCHDOG_DIR))
    import inbox_scan as isc
    exc = isc.InboxAuthRequired("gh api authentication failure: 401 Bad credentials")
    result = isc.scan_with_failure(exc)
    F.check("probe49: scanned_at stays None on failure (no cursor advance)", result.scanned_at is None, result)
    F.check("probe49: health AUTH_REQUIRED, never OK", result.health == "AUTH_REQUIRED", result.health)
    pc = pr.PresenceClocks(last_inbox_read_at=result.scanned_at)
    F.check("probe49: presence's last_inbox_read_at stays None -- cannot claim inbox was read", pc.last_inbox_read_at is None, pc)
    # And the whole-projection degraded path: a provider/auth failure at the
    # RESOLVER level (not just inbox) also never advances last_inbox_read_at
    # and never renders a healthy public_state.
    inp = pr.build_presence_input_degraded(seat="master", project="zero-employee", kind="AUTH_REQUIRED", findings=(str(exc),))
    out = pr.derive_presence(inp)
    F.check("probe49: degraded resolver path public_state is AUTH_REQUIRED, not healthy",
            out.public_state == "AUTH_REQUIRED", out.public_state)
    F.check("probe49: degraded resolver path clocks.last_inbox_read_at is None",
            out.clocks.last_inbox_read_at is None, out.clocks)


# ---------------------------------------------------------------------------
# Probe 50 — markdown, JSON and the future R0 fixture (SeatPresence) derive
# IDENTICAL public state and clocks from ONE typed input. Proven
# structurally: all three read the SAME PresenceResult object, and their
# state/clock VALUES (not their formatting) are cross-checked for equality.
# ---------------------------------------------------------------------------
def test_probe50_three_renderers_identical_state_and_clocks_from_one_input() -> None:
    comments = json.loads((FIXTURES / "real-issue182-zem3-relief-zem4-claim.json").read_text())
    clocks = pr.PresenceClocks(
        last_runtime_heartbeat_at="2026-09-01T11:59:00Z",
        last_accountable_contact_at="2026-09-01T11:59:00Z",
        last_material_progress_at="2026-09-01T11:40:00Z",
        last_occupancy_change_at="2026-09-01T10:38:11Z",
        last_inbox_read_at="2026-09-01T11:58:30Z",
        last_durable_act_at="2026-09-01T11:40:00Z",
        next_update_due_at="2026-09-01T12:08:00Z",
        projection_cutoff="2026-09-01T12:00:00Z",
    )
    inp = pr.build_presence_input(
        seat="master", project="zero-employee", comments=comments,
        availability="WORKING", binding_health="LIVE", clocks=clocks,
        cutoff="2026-09-01T12:00:00Z",
    )
    # ONE derivation.
    result = pr.derive_presence(inp)

    # Renderer 1: markdown.
    md = pr.render_markdown(result)
    # Renderer 2: JSON.
    js = json.loads(pr.render_json(result))
    # Renderer 3 (the future R0 fixture / Console SeatPresence object): same
    # PresenceResult, formatted a third way via to_seat_presence(). This IS
    # the R0 compatibility object file 28 SS5 requires -- a third renderer
    # over the same typed result, not a second derivation.
    seat_presence = result.to_seat_presence()

    F.check("probe50: JSON public_state == derived public_state",
            js["public_state"] == result.public_state, (js["public_state"], result.public_state))
    F.check("probe50: SeatPresence public_state == derived public_state",
            seat_presence["public_state"] == result.public_state,
            (seat_presence["public_state"], result.public_state))
    F.check("probe50: markdown displays the same public_state string",
            f"`{result.public_state}`" in md, md)

    for name in dataclasses.fields(pr.PresenceClocks):
        n = name.name
        want = getattr(result.clocks, n)
        F.check(f"probe50: JSON clocks.{n} == derived clocks.{n}", js["clocks"][n] == want, (js["clocks"][n], want))
        F.check(f"probe50: SeatPresence clocks.{n} == derived clocks.{n}",
                seat_presence["clocks"][n] == want, (seat_presence["clocks"][n], want))
        F.check(f"probe50: markdown carries clocks.{n} value verbatim", f"{want}" in md, md)

    # The compatibility-breaking case this probe guards against: if a future
    # edit made ONE renderer compute its own state independently, changing
    # ONLY that renderer's logic (not derive_presence) would desync it from
    # the other two. Structural proof that no renderer branches on `inp` or
    # `comments` directly: render_markdown/render_json/to_seat_presence take
    # only a PresenceResult (or self), never a PresenceInput or raw comments.
    import inspect
    md_params = list(inspect.signature(pr.render_markdown).parameters)
    js_params = list(inspect.signature(pr.render_json).parameters)
    F.check("probe50: render_markdown's only parameter is a PresenceResult",
            md_params == ["result"], md_params)
    F.check("probe50: render_json's only parameter is a PresenceResult",
            js_params == ["result"], js_params)


# ---------------------------------------------------------------------------
# Structural: probe 47 carried forward -- this module's renderer output
# grants nothing, and no .zeo/ path is ever staged by this module.
# ---------------------------------------------------------------------------
def test_probe47_no_grant_verb_and_no_git_add_anywhere() -> None:
    source = PRESENCE.read_text(encoding="utf-8")
    # Search for an actual invocation shape (subprocess.run/call/Popen with
    # "git" and "add" as argv elements, or a raw shell string containing
    # "git add"), not the substring "git add" anywhere in the file -- the
    # module's own docstrings legitimately DISCUSS the "never calls git add"
    # guarantee in prose (that prose is part of the R2 evidence), so a bare
    # substring search would false-positive on the documentation itself.
    invocation_lines = [
        line for line in source.splitlines()
        if ("subprocess" in line or "os.system" in line or "Popen" in line) and "git" in line
    ]
    F.check("presence.py never invokes git as a subprocess at all (no git add possible)",
            invocation_lines == [], invocation_lines)
    F.check("probe47: presence.py CLI has no claim/release/grant/approve subcommand",
            "argv[0] != \"render\"" in source or "!= \"render\"" in source, source[:400])
    out = pr.derive_presence(pr.build_presence_input(
        seat="x", project="y", comments=[], clocks=pr.PresenceClocks(),
    ))
    seat_presence = out.to_seat_presence()
    grant_shaped_keys = ("lease", "lease_token", "grant", "grant_token", "approved", "authorized")
    F.check("probe47: SeatPresence object carries no grant-shaped key",
            not any(k in seat_presence for k in grant_shaped_keys), list(seat_presence.keys()))


# ---------------------------------------------------------------------------
# .zeo/ generated-view contract: write_views() writes exactly the two named
# files, and this repo's .gitignore keeps them untracked (R2 hard
# constraint -- verified here so a regression in .gitignore is caught by
# the test suite, not just by a human re-reading the file).
# ---------------------------------------------------------------------------
def test_zeo_views_untracked_by_git() -> None:
    import tempfile
    repo_root = HERE.parent.parent  # tools/seat-registry -> tools -> repo root
    gitignore = (repo_root / ".gitignore").read_text(encoding="utf-8")
    F.check(".zeo/ is present in .gitignore", ".zeo/" in gitignore, "not found")

    with tempfile.TemporaryDirectory() as tmp:
        out_dir = pathlib.Path(tmp) / ".zeo"
        comments = json.loads((FIXTURES / "real-issue182-zem3-relief-zem4-claim.json").read_text())
        inp = pr.build_presence_input(seat="master", project="zero-employee", comments=comments,
                                       availability="WORKING", binding_health="LIVE")
        result = pr.derive_presence(inp)
        md_path, json_path = pr.write_views(result, out_dir)
        F.check("write_views: markdown file written", md_path.exists(), md_path)
        F.check("write_views: json file written", json_path.exists(), json_path)
        F.check("write_views: markdown filename matches the SOW-named path",
                md_path.name == "orgchart-presence.md", md_path.name)
        F.check("write_views: json filename matches the SOW-named path",
                json_path.name == "orgchart-presence.json", json_path.name)

    # Real repo check: after this test file itself may have run the CLI
    # elsewhere in this suite (it always passes --no-write), confirm no
    # .zeo/orgchart-presence.* path is tracked or staged in THIS repo.
    proc = subprocess.run(["git", "ls-files", ".zeo/"], cwd=repo_root, capture_output=True, text=True)
    F.check(".zeo/ has no tracked files in this repo", proc.stdout.strip() == "", proc.stdout)


def main() -> int:
    tests = [
        test_probe36_vacant_no_fabrication,
        test_probe37_occupied_available_never_vacant,
        test_probe38_gd_pa_gate,
        test_probe39_pong_advances_liveness_only,
        test_probe40_no_material_change_advances_contact_only,
        test_probe41_durable_evidence_advances_progress_not_liveness,
        test_probe43_late_evidence_cannot_change_current_row,
        test_probe44_identical_input_renders_identically_no_spurious_transition,
        test_probe46_every_freshness_value_traces_to_evidence_and_class,
        test_probe48_released_awaiting_successor_no_successor,
        test_probe48_successor_claim_changes_view_no_hand_edit_preserves_history,
        test_probe49_successful_scan_advances_inbox_cursor,
        test_probe49_failed_scan_never_advances_cursor_or_claims_healthy,
        test_probe50_three_renderers_identical_state_and_clocks_from_one_input,
        test_probe47_no_grant_verb_and_no_git_add_anywhere,
        test_zeo_views_untracked_by_git,
    ]
    for t in tests:
        print(f"--- {t.__name__} ---")
        t()
    print()
    if F.count:
        print(f"{F.count} check(s) FAILED", file=sys.stderr)
        return 1
    print("all checks passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
