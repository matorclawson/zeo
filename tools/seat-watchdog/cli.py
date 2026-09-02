#!/usr/bin/env python3
"""Seat watchdog CLI — standalone script matching the `zeo watch` command
surface (SOW-01 §5.5), NOT yet wired into the real `zeo` binary (confirmed
this checkpoint: the installed `zeo` CLI has no `watch` subcommand). This
script is the concrete implementation the SOW's command-name floor
describes; a later checkpoint may fold it into `zeo` proper without
changing this module's behavior.

    cli.py ensure  --seat S --handle H --instance I --lease-epoch E --repo O/N [--dry-run]
    cli.py status  --seat S --instance I [--json]
    cli.py doctor  [--json] [--observation-file PATH]
    cli.py retire  --instance I --lease-epoch E
    cli.py sweep   --dry-run --state-file PATH [--now ISO8601]
    cli.py plist   --dry-run [--out PATH]

`--dry-run` is the ONLY supported mode for `sweep` and `plist` in this
checkpoint (SOW-01: "Dry-run evaluation first; no runtime injection in
this checkpoint"). Omitting `--dry-run` on those two subcommands is a
refusal (exit 1, stdout empty), not a fallback to a live path that does
not exist yet — this is deliberate: a future checkpoint adds the live path
as new code under an explicit flag, rather than this script silently
growing one.

Exit classes mirror the resolver's convention (tools/seat-registry/
resolve_membership.py): 0 clean, 1 internal failure (stdout empty), 2
governed refusal (stdout carries typed JSON).
"""

from __future__ import annotations

import dataclasses
import json
import pathlib
import sys
from datetime import datetime, timezone

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import service_doctor as sd  # noqa: E402
import watchdog as wd  # noqa: E402

OK = 0
INTERNAL_FAILURE = 1
REFUSAL = 2


class CliRefusal(Exception):
    pass


def _asdict(obj) -> dict:
    if dataclasses.is_dataclass(obj):
        d = dataclasses.asdict(obj)
        return d
    return obj


def _parse_flags(argv: list[str], *, flags_with_values: set[str], bool_flags: set[str]) -> dict:
    out: dict = {f: False for f in bool_flags}
    it = iter(argv)
    for tok in it:
        if tok in bool_flags:
            out[tok] = True
        elif tok in flags_with_values:
            try:
                out[tok] = next(it)
            except StopIteration as exc:
                raise CliRefusal(f"{tok} requires a value") from exc
        else:
            raise CliRefusal(f"unrecognized argument: {tok}")
    return out


def cmd_ensure(argv: list[str]) -> int:
    flags = _parse_flags(
        argv,
        flags_with_values={"--seat", "--handle", "--instance", "--lease-epoch", "--repo", "--observation-file"},
        bool_flags={"--dry-run"},
    )
    for req in ("--seat", "--handle", "--instance", "--lease-epoch", "--repo"):
        if req not in flags:
            raise CliRefusal(f"ensure requires {req}")
    obs = sd.SystemObservation(
        plist_exists=False, service_loaded=False, process_running=False,
        desired_state_exists=False, last_inbox_scan_ok=False, last_heartbeat_recent=False,
    )
    if flags.get("--observation-file"):
        obs = sd.SystemObservation(**json.loads(pathlib.Path(flags["--observation-file"]).read_text()))
    receipt = sd.ensure(
        seat=flags["--seat"], handle=flags["--handle"], instance_id=flags["--instance"],
        lease_epoch=int(flags["--lease-epoch"]), repo=flags["--repo"], observation=obs,
    )
    print(json.dumps(_asdict(receipt), indent=2, sort_keys=True))
    return OK


def cmd_status(argv: list[str]) -> int:
    flags = _parse_flags(argv, flags_with_values={"--seat", "--instance", "--observation-file"}, bool_flags={"--json"})
    obs = sd.SystemObservation(
        plist_exists=False, service_loaded=False, process_running=False,
        desired_state_exists=False, last_inbox_scan_ok=False, last_heartbeat_recent=False,
    )
    if flags.get("--observation-file"):
        obs = sd.SystemObservation(**json.loads(pathlib.Path(flags["--observation-file"]).read_text()))
    report = sd.doctor(obs, allow_repair=False)
    print(json.dumps(_asdict(report), indent=2, sort_keys=True))
    return REFUSAL if report.degraded else OK


def cmd_doctor(argv: list[str]) -> int:
    flags = _parse_flags(argv, flags_with_values={"--observation-file"}, bool_flags={"--json", "--repair"})
    if not flags.get("--observation-file"):
        raise CliRefusal("doctor requires --observation-file in this checkpoint (no live launchd introspection wired yet)")
    obs = sd.SystemObservation(**json.loads(pathlib.Path(flags["--observation-file"]).read_text()))
    report = sd.doctor(obs, allow_repair=bool(flags.get("--repair")))
    print(json.dumps(_asdict(report), indent=2, sort_keys=True))
    return REFUSAL if report.degraded else OK


def cmd_retire(argv: list[str]) -> int:
    flags = _parse_flags(argv, flags_with_values={"--instance", "--lease-epoch"}, bool_flags=set())
    for req in ("--instance", "--lease-epoch"):
        if req not in flags:
            raise CliRefusal(f"retire requires {req}")
    receipt = sd.retire(instance_id=flags["--instance"], lease_epoch=int(flags["--lease-epoch"]))
    print(json.dumps(receipt, indent=2, sort_keys=True))
    return OK


def cmd_sweep(argv: list[str]) -> int:
    flags = _parse_flags(
        argv,
        flags_with_values={"--state-file", "--now"},
        bool_flags={"--dry-run"},
    )
    if not flags.get("--dry-run"):
        raise CliRefusal("sweep requires --dry-run in this checkpoint (no live runtime injection — SOW-01 C2 scope)")
    if not flags.get("--state-file"):
        raise CliRefusal("sweep --dry-run requires --state-file (typed JSON: cursor, clocks, runtime, mailbox)")
    state = json.loads(pathlib.Path(flags["--state-file"]).read_text())
    now = (
        datetime.strptime(flags["--now"], "%Y-%m-%dT%H:%M:%SZ").replace(tzinfo=timezone.utc)
        if flags.get("--now") else datetime.now(timezone.utc)
    )
    cursor = wd.Cursor(**{k: v for k, v in state["cursor"].items() if k != "pending_probe"})
    if state["cursor"].get("pending_probe"):
        cursor.pending_probe = wd.StatusProbe(**{
            **state["cursor"]["pending_probe"],
            "reasons": tuple(state["cursor"]["pending_probe"].get("reasons", ())),
            "mailbox_refs": tuple(state["cursor"]["pending_probe"].get("mailbox_refs", ())),
        })
    clocks = wd.Clocks(**state["clocks"])
    runtime = wd.RuntimeState(**state["runtime"])
    result = wd.sweep_tick(
        now=now, cursor=cursor, clocks=clocks, runtime=runtime,
        mailbox_refs=tuple(state.get("mailbox_refs", ())),
        mailbox_unread_count=state.get("mailbox_unread_count", 0),
        quiet_hours=state.get("quiet_hours", False),
        material_deadline_override=state.get("material_deadline_override", False),
    )
    out = {
        "now": result.now,
        "binding_health": result.binding_health,
        "probe_to_deliver": _asdict(result.probe_to_deliver) if result.probe_to_deliver else None,
        "incident_raised": result.incident_raised,
        "operator_notification": result.operator_notification,
        "model_calls_made": result.model_calls_made,
    }
    print(json.dumps(out, indent=2, sort_keys=True))
    return OK


def cmd_plist(argv: list[str]) -> int:
    flags = _parse_flags(argv, flags_with_values={"--out"}, bool_flags={"--dry-run"})
    if not flags.get("--dry-run"):
        raise CliRefusal("plist requires --dry-run in this checkpoint (no live launchd load — SOW-01 §6 closure evidence, sequenced by Master)")
    import plist_template as pt
    text = pt.render_plist(
        watchdog_entry_point=str(pathlib.Path(__file__).resolve().parent / "cli.py"),
        python_executable=sys.executable,
        home=pathlib.Path.home(),
    )
    pt.assert_no_secret(text)
    if flags.get("--out"):
        pathlib.Path(flags["--out"]).write_text(text, encoding="utf-8")
    else:
        print(text)
    return OK


SUBCOMMANDS = {
    "ensure": cmd_ensure,
    "status": cmd_status,
    "doctor": cmd_doctor,
    "retire": cmd_retire,
    "sweep": cmd_sweep,
    "plist": cmd_plist,
}


def main(argv: list[str]) -> int:
    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__)
        return OK
    sub = argv[0]
    if sub not in SUBCOMMANDS:
        print(f"seat-watchdog cli: unknown subcommand {sub!r} "
              f"(no grant/approve/merge/re-seat verb exists anywhere — probes 23/35)", file=sys.stderr)
        return INTERNAL_FAILURE
    return SUBCOMMANDS[sub](argv[1:])


if __name__ == "__main__":
    try:
        sys.exit(main(sys.argv[1:]))
    except CliRefusal as exc:
        # F-a (Sparring msg_7e2c5a94, found by EXECUTION not review): a governed
        # refusal is exit 2, NOT 1. Exiting INTERNAL_FAILURE here made every
        # refusal present as a crash, and the exit-class law (2 refusal /
        # 1 internal with empty stdout / 0 ok) is load-bearing for every
        # downstream consumer of this packet's own projections.
        print(f"seat-watchdog cli: refused: {exc}", file=sys.stderr)
        sys.exit(REFUSAL)
    except Exception as exc:  # noqa: BLE001 — last-resort fail-closed catch
        print(f"seat-watchdog cli: unexpected internal failure: {exc}", file=sys.stderr)
        sys.exit(INTERNAL_FAILURE)
