#!/usr/bin/env python3
"""Local-model receipt parsing — the ONLY place a model appears in the
watchdog (C2, watchdog probe 22).

CONTEXT: a seat's reply to a probe may arrive as free prose rather than a
structured receipt. Turning that prose into a typed StatusReceipt requires
*some* parse step. This module is that step, and it is scoped as narrowly
as the SOW allows: a LOCAL model only (Ollama — no frontier-model call, no
token-meter cost — probes 21/33), used ONLY to extract candidate values for
StatusReceipt's typed fields from prose, and it NEVER decides. Every
candidate value this module produces still passes through
`watchdog.validate_receipt`, which is pure Python and fails closed exactly
as it would for a machine-typed receipt.

THE PROBE 22 CONTRACT, restated precisely because it is easy to weaken by
accident: "An Ollama parse that cannot produce every typed field REFUSES
the receipt; it never guesses a state or a next-update time." This means:

  - If the prose is ambiguous about `state`, this module does not default
    to AVAILABLE, does not default to BUSY, and does not pick the
    "more likely" reading. It refuses.
  - If `state == BLOCKED` and the prose does not clearly name a blocker
    owner, evidence, and next wake time, this module refuses (this mirrors
    probe 13's structural requirement, but the failure mode here is
    upstream of validate_receipt: a *guessed* owner/evidence would pass
    validate_receipt's presence check while still being fabricated, which
    is worse than a rejected receipt).
  - There is no fallback heuristic, no keyword-scoring "best guess" mode,
    and no retry-with-a-different-prompt-until-something-parses loop. One
    parse attempt; either every required field is present and
    unambiguous, or the function returns a ParseRefused result.

This module contains NO actual network/subprocess call to a real `ollama`
binary in this checkpoint — C2 is dry-run evaluation only (SOW-01 "Dry-run
evaluation first; no runtime injection in this checkpoint"). `OllamaClient`
is a Protocol so tests can inject a fake without ever invoking a real local
model process, and the real implementation (a thin subprocess wrapper
around `ollama run <model> <prompt>`) is intentionally deferred to a later
checkpoint's runtime-injection work — wiring it up now would mean this
checkpoint ships live model invocation, which SOW-01 explicitly forbids
before the dry-run path is proven.
"""

from __future__ import annotations

import dataclasses
import json
from typing import Optional, Protocol

from watchdog import ReceiptKind, ReceiptState, StatusReceipt

REQUIRED_STATUS_FIELDS = ("state",)
REQUIRED_BLOCKED_FIELDS = ("blocker_owner", "blocker_evidence", "next_wake_at")


class OllamaClient(Protocol):
    """Minimal surface this module needs from a local-model client. The
    real implementation (deferred, not built in C2) would shell out to
    `ollama run <model>`; tests inject a fake conforming to this Protocol
    so no process is ever spawned by the test suite."""

    def complete(self, prompt: str) -> str:
        ...


@dataclasses.dataclass(frozen=True)
class ParseRefused:
    reason: str
    raw_prose: str = ""


def _extract_candidate_fields(model_output: str) -> Optional[dict]:
    """Attempts to read the model's output as a JSON object of candidate
    field values. Any failure to parse strict JSON is treated as "the
    model did not produce every typed field" -- refuse, do not attempt a
    looser regex/keyword salvage. A salvage heuristic is exactly the kind
    of guess probe 22 forbids."""
    try:
        obj = json.loads(model_output)
    except (json.JSONDecodeError, TypeError):
        return None
    if not isinstance(obj, dict):
        return None
    return obj


def parse_receipt_prose(
    *,
    prose: str,
    probe_id: Optional[str],
    occurrence_id: Optional[str],
    instance_id: str,
    lease_epoch: int,
    received_at: str,
    client: OllamaClient,
) -> "StatusReceipt | ParseRefused":
    """Single parse attempt. Returns a fully-typed StatusReceipt on total
    success, or ParseRefused. Never returns a partially-guessed receipt."""
    prompt = (
        "Extract ONLY fields explicitly and unambiguously stated in the "
        "text below as a strict JSON object with keys chosen from: "
        "state (AVAILABLE|BUSY|BLOCKED), blocker_owner, blocker_evidence, "
        "next_wake_at, material (true/false). Omit any key you are not "
        "certain of. Output JSON only.\n\nTEXT:\n" + prose
    )
    model_output = client.complete(prompt)
    candidate = _extract_candidate_fields(model_output)
    if candidate is None:
        return ParseRefused(reason="model output was not a parseable JSON object", raw_prose=prose)

    state = candidate.get("state")
    if state not in (ReceiptState.AVAILABLE.value, ReceiptState.BUSY.value, ReceiptState.BLOCKED.value):
        # Missing OR ambiguous/unknown state -> refuse. Never default.
        return ParseRefused(reason="model did not produce an unambiguous typed 'state' field", raw_prose=prose)

    blocker_owner = candidate.get("blocker_owner")
    blocker_evidence = candidate.get("blocker_evidence")
    next_wake_at = candidate.get("next_wake_at")

    if state == ReceiptState.BLOCKED.value:
        missing = [f for f in REQUIRED_BLOCKED_FIELDS if not candidate.get(f)]
        if missing:
            return ParseRefused(
                reason=f"BLOCKED state parsed but required field(s) missing/unclear: {', '.join(missing)}",
                raw_prose=prose,
            )

    material = candidate.get("material")
    if material is not None and not isinstance(material, bool):
        return ParseRefused(reason="'material' was present but not an unambiguous boolean", raw_prose=prose)

    return StatusReceipt(
        receipt_id=f"receipt-ollama-{instance_id}-{lease_epoch}-{received_at}",
        probe_id=probe_id,
        occurrence_id=occurrence_id,
        instance_id=instance_id,
        lease_epoch=lease_epoch,
        kind=ReceiptKind.STATUS.value,
        state=state,
        blocker_owner=blocker_owner,
        blocker_evidence=blocker_evidence,
        next_wake_at=next_wake_at,
        material=bool(material) if material is not None else False,
        received_at=received_at,
    )
