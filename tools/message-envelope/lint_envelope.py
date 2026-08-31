#!/usr/bin/env python3
"""Message-envelope linter and generator for the fleet protocol.

Canonical protocol: Operator DECISION msg_01a053b0-1d8c-78a6-a2f0-55c97ef27b14,
preserved verbatim in ruling/SPARRING-ACK-OPERATOR-MESSAGE-ENVELOPE-PROTOCOL-2026-08-30.md.
Teaching doc: authoring/message-envelope-SKILL.md.

Every check below encodes a defect this fleet actually paid for on 2026-08-31.
Where this linter and the protocol bytes disagree, the protocol bytes win.

Usage:
  lint_envelope.py lint <file>...        # lint one or more message files (or - for stdin)
  lint_envelope.py new --type VERDICT --from "Sparring (zero-employee)" \
      --to "Principal, Master" [--cc Operator] [--correlation corr_x] \
      [--causation msg_...] [--bound "..."] [--subject "..."]
  lint_envelope.py --self-test           # run the embedded regression cases

Exit codes: 0 clean · 1 internal failure · 2 lint findings (refusal exit class,
matching the governance/organization CLI convention).

Stdlib only. No network. No repository mutation.
"""

from __future__ import annotations

import re
import sys
import uuid
from datetime import datetime, timezone

CONTROLLED_TYPES = {
    "DECISION", "REQUEST", "EVIDENCE", "VERDICT", "OCCUPANCY",
    "HEARTBEAT", "INCIDENT", "CORRECTION", "ACKNOWLEDGMENT",
}
# Types seen in the wild that are NOT canonical, with the canonical mapping.
# (Ladder steps are enforcement conclusions -> VERDICT; pointers to durable
# receipts are EVIDENCE; "STATUS"/"RECEIPT" were both rejected by Principal
# decisions on 2026-08-31.)
KNOWN_BAD_TYPES = {
    "STATUS": "EVIDENCE or VERDICT",
    "RECEIPT": "EVIDENCE (the receipt object lives in BOUND TO)",
    "WAKE_UP": "VERDICT (enforcement conclusion)",
    "AT_RISK": "VERDICT (enforcement conclusion)",
    "STALLED": "VERDICT (enforcement conclusion)",
    "DECLARATION": "OCCUPANCY or EVIDENCE",
    "RESUME_RECEIPT": "EVIDENCE",
}

MSG_ID = re.compile(r"^msg_[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$")
CORR_ID = re.compile(r"^corr_[A-Za-z0-9][A-Za-z0-9._-]*$")
RFC3339 = re.compile(r"^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?(?:Z|[+-]\d{2}:\d{2})$")
# A hex token with at least one a-f letter, 7..39 chars: an abbreviated SHA.
ABBREV_SHA = re.compile(r"\b(?=[0-9a-f]*[a-f])[0-9a-f]{7,39}\b")
FULL_SHA = re.compile(r"\b[0-9a-f]{40}\b")

REQUIRED_FIELDS = ["FROM", "TO", "AUTHORITY", "MESSAGE TYPE", "MESSAGE ID",
                   "CREATED AT", "SUBJECT"]
ALL_FIELDS = REQUIRED_FIELDS + ["CC", "CORRELATION ID", "CAUSATION ID",
                                "SUPERSEDES ID", "BOUND TO", "EFFECTIVE"]


def lint(text: str, name: str = "<message>") -> list[str]:
    """Return a list of findings. Empty list means canonical."""
    findings: list[str] = []
    lines = text.splitlines()
    stripped = [ln for ln in (l.strip() for l in lines) if ln]
    if not stripped:
        return [f"{name}: empty message"]

    # --- header block: fields before the first blank-line-separated body ---
    fields: dict[str, list[str]] = {}
    field_re = re.compile(r"^([A-Z][A-Z ]+):\s?(.*)$")
    for ln in lines:
        m = field_re.match(ln)
        if not m:
            continue
        key, value = m.group(1).strip(), m.group(2).strip()
        if key in ALL_FIELDS or key == "ECHO":
            fields.setdefault(key, []).append(value)

    for req in REQUIRED_FIELDS:
        if req not in fields:
            findings.append(f"{name}: missing required field {req}:")

    for key, values in fields.items():
        if key != "ECHO" and len(values) > 1:
            findings.append(f"{name}: field {key}: appears {len(values)} times; "
                            f"exactly one is allowed")

    def one(key: str) -> str | None:
        v = fields.get(key)
        return v[0] if v else None

    # --- MESSAGE ID ---
    mid = one("MESSAGE ID")
    if mid is not None:
        if not MSG_ID.match(mid):
            findings.append(f"{name}: MESSAGE ID {mid!r} is not msg_<lowercase-uuid> "
                            f"(mint with: printf 'msg_%s' \"$(uuidgen | tr '[:upper:]' '[:lower:]')\")")
        if mid and re.search(r"[A-Z]", mid):
            findings.append(f"{name}: MESSAGE ID contains uppercase; identifiers are lowercase")

    # --- ECHO: last non-empty line, exact match ---
    last = stripped[-1]
    if not last.startswith("ECHO: "):
        findings.append(f"{name}: last line must be 'ECHO: <exact MESSAGE ID>', got {last!r}")
    else:
        echo = last[len("ECHO: "):].strip()
        if mid is not None and echo != mid:
            findings.append(f"{name}: ECHO {echo!r} does not match MESSAGE ID {mid!r} "
                            f"(the truncated-ECHO defect, paid 2026-08-31)")

    # --- MESSAGE TYPE ---
    mtype = one("MESSAGE TYPE")
    if mtype is not None and mtype not in CONTROLLED_TYPES:
        hint = KNOWN_BAD_TYPES.get(mtype)
        if hint:
            findings.append(f"{name}: MESSAGE TYPE {mtype!r} is not controlled; use {hint}")
        else:
            findings.append(f"{name}: MESSAGE TYPE {mtype!r} is not one of: "
                            + ", ".join(sorted(CONTROLLED_TYPES)))

    # --- CREATED AT: exactly one RFC3339 timestamp, no commentary ---
    created = one("CREATED AT")
    if created is not None and not RFC3339.match(created):
        findings.append(f"{name}: CREATED AT must be exactly one RFC3339 timestamp "
                        f"(no commentary in the field; caveats belong in the body), got {created!r}")

    # --- FROM: stable seat only, never a runtime binding or invented succession ---
    sender = one("FROM") or ""
    if re.search(r"\bbinding\b|\bruntime\b", sender, re.IGNORECASE):
        findings.append(f"{name}: FROM must carry the stable seat only; the runtime "
                        f"binding belongs in BOUND TO or the body")
    if re.search(r"\bsuccessor\b", sender, re.IGNORECASE):
        findings.append(f"{name}: FROM contains 'Successor' - the seat persists across "
                        f"re-seating; there is no successor seat")

    # --- identifier-valued fields: exactly one identifier each ---
    for key in ("CAUSATION ID", "SUPERSEDES ID"):
        v = one(key)
        if v is not None and not MSG_ID.match(v):
            findings.append(f"{name}: {key} must contain exactly one msg_<uuid>, got {v!r}")
    corr = one("CORRELATION ID")
    if corr is not None and not CORR_ID.match(corr):
        findings.append(f"{name}: CORRELATION ID must be one corr_<slug>, got {corr!r}")

    # --- SUPERSEDES only on CORRECTION ---
    if one("SUPERSEDES ID") is not None and mtype not in (None, "CORRECTION"):
        findings.append(f"{name}: SUPERSEDES ID present on MESSAGE TYPE {mtype}; "
                        f"only a CORRECTION supersedes")
    if mtype == "CORRECTION" and one("SUPERSEDES ID") is None:
        findings.append(f"{name}: a CORRECTION must name exactly one SUPERSEDES ID")

    # --- BOUND TO: no abbreviated or truncated SHAs in a binding field ---
    bound = one("BOUND TO")
    if bound is not None:
        if "…" in bound or "..." in bound:
            findings.append(f"{name}: BOUND TO contains an ellipsis; binding fields "
                            f"carry the complete immutable identifier")
        scrub = FULL_SHA.sub("", bound)
        for tok in ABBREV_SHA.findall(scrub):
            findings.append(f"{name}: BOUND TO contains abbreviated SHA {tok!r}; "
                            f"binding fields require the full 40-hex SHA "
                            f"(the phantom/abbreviated-SHA defects, paid 2026-08-31)")

    # --- body basics ---
    body = text
    if "OUTCOME:" not in body:
        findings.append(f"{name}: body must lead with OUTCOME:")
    cc = one("CC") or ""
    to = one("TO") or ""
    if "operator" in (cc + " " + to).lower() and "OPERATOR ACTION:" not in body:
        findings.append(f"{name}: message reaches the Operator but has no "
                        f"OPERATOR ACTION: line")
    return findings


def new_message(args: dict[str, str]) -> str:
    mid = f"msg_{uuid.uuid4()}"
    now = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    out = [
        f"FROM: {args.get('from', 'SEAT (project)')}",
        f"TO: {args.get('to', 'RECIPIENTS')}",
    ]
    if args.get("cc"):
        out.append(f"CC: {args['cc']}")
    out += [
        f"AUTHORITY: {args.get('authority', 'SEAT - state the ground')}",
        f"MESSAGE TYPE: {args.get('type', 'EVIDENCE')}",
        f"MESSAGE ID: {mid}",
        f"CREATED AT: {now}",
    ]
    if args.get("correlation"):
        out.append(f"CORRELATION ID: {args['correlation']}")
    if args.get("causation"):
        out.append(f"CAUSATION ID: {args['causation']}")
    if args.get("supersedes"):
        out.append(f"SUPERSEDES ID: {args['supersedes']}")
    if args.get("bound"):
        out.append(f"BOUND TO: {args['bound']}")
    out += [
        f"SUBJECT: {args.get('subject', 'SUBJECT')}",
        "",
        "OUTCOME: ",
        "",
        "OPERATOR ACTION: None.",
        "",
        f"ECHO: {mid}",
    ]
    return "\n".join(out)


def self_test() -> int:
    good = new_message({"type": "EVIDENCE", "from": "Sparring (zero-employee)",
                        "to": "Principal", "cc": "Operator",
                        "authority": "Sparring - self-test",
                        "correlation": "corr_selftest",
                        "bound": "zeroemployeeorg/zero-employee PR #36 head "
                                 + "f" * 40,
                        "subject": "self-test"})
    cases: list[tuple[str, str, bool]] = [
        ("generated-template", good, True),
        ("truncated-echo", good.replace(f"ECHO: msg_", "ECHO: msg_x"), False),
        ("bad-type", good.replace("MESSAGE TYPE: EVIDENCE", "MESSAGE TYPE: STATUS"), False),
        ("abbrev-sha", good.replace("f" * 40, "fd8c16c"), False),
        ("commentary-created-at", good.replace(
            "Z\nCORRELATION", "Z (sender-claimed; server controls)\nCORRELATION"), False),
        ("binding-in-from", good.replace(
            "FROM: Sparring (zero-employee)",
            "FROM: Sparring (zero-employee), runtime binding sparring-2"), False),
        ("supersedes-on-evidence", good.replace(
            "CORRELATION ID:", "SUPERSEDES ID: msg_" + str(uuid.uuid4()) + "\nCORRELATION ID:"), False),
    ]
    failures = 0
    for label, text, want_clean in cases:
        got = lint(text, label)
        ok = (not got) == want_clean
        print(f"{'PASS' if ok else 'FAIL'} {label}"
              + ("" if ok else f" -> {got or 'unexpectedly clean'}"))
        failures += 0 if ok else 1
    return 0 if failures == 0 else 2


def main(argv: list[str]) -> int:
    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__)
        return 0
    if argv[0] == "--self-test":
        return self_test()
    if argv[0] == "new":
        args: dict[str, str] = {}
        it = iter(argv[1:])
        for flag in it:
            if not flag.startswith("--"):
                print(f"unexpected argument {flag!r}", file=sys.stderr)
                return 1
            try:
                args[flag[2:]] = next(it)
            except StopIteration:
                print(f"flag {flag} needs a value", file=sys.stderr)
                return 1
        text = new_message(args)
        print(text)
        residual = lint(text, "<generated>")
        if residual:
            for f in residual:
                print(f, file=sys.stderr)
            return 1  # generator emitting non-canonical output is an internal failure
        return 0
    if argv[0] == "lint":
        findings: list[str] = []
        for path in argv[1:] or ["-"]:
            text = sys.stdin.read() if path == "-" else open(path, encoding="utf-8").read()
            findings += lint(text, path)
        for f in findings:
            print(f)
        if not findings:
            print("canonical: 0 findings")
        return 2 if findings else 0
    print(f"unknown command {argv[0]!r}; try --help", file=sys.stderr)
    return 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
