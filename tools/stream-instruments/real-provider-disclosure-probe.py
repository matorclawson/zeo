#!/usr/bin/env python3
"""
PROVES: that a REAL, live provider credential object does not escape through any of
        the 11 ruled accidental disclosure paths -- measured on the actual object
        (google.oauth2.Credentials, a real Bluesky session), not a synthetic fake.
PAID-FAILURE: AuthResult leaked a live OAuth token on 13/13 field x path cells for
        the life of four Sparring seats. The repair (AuthResult.token REMOVED) was
        verified with SYNTHETIC canaries only. A synthetic fake has attributes a real
        provider object does not: real `google.oauth2.Credentials` carries `.token`,
        `.refresh_token`, `._id_token` and a `__dict__` a fake never reproduces.
        Synthetic-clean does NOT imply real-clean, and this probe exists to close
        exactly that gap BEFORE a real credential is trusted to the code.
proven-at: PENDING -- run me at the operator credential checkpoint and stamp the sha.

RULING-423: every negative below is accompanied by a POSITIVE CONTROL in the same
run. If the control does not leak, this probe is blind and its all-clear is void --
it exits 2 and reports nothing.

SAFETY:
  * Reads credentials the operator has ALREADY enrolled. Enrolls nothing.
  * Prints only PASS/LEAK verdicts and, on leak, the CHANNEL NAME -- never the
    material, never a prefix of it.
  * Makes no network call. Nothing is posted.
  * Exit 0 = clean, 1 = leak found, 2 = probe invalid (control failed).

USAGE:  ZEO_PROBE_GOOGLE_CLIENT_SECRETS=<path> uv run python real-provider-disclosure-probe.py
        (Bluesky needs no env var -- it reads the enrolled credentials file.)
"""

from __future__ import annotations

import copy
import io
import json
import logging
import pickle
import sys
import traceback

# The 11 ruled accidental paths. dict() and pickle are EXCLUDED BY RULING:
# the ruled-redacted SecretRef control leaks on both because they bypass
# field_serializer structurally (dict() iterates raw __dict__; pickle must
# round-trip losslessly or custody persistence breaks). A 13/13 gate would be
# unpassable by construction and would be deleted; 11/11 is honest and passable.
RULED_EXCLUSIONS = ("dict", "pickle")


def channels(obj: object) -> dict[str, str]:
    buf = io.StringIO()
    log = logging.getLogger("probe")
    log.handlers = [logging.StreamHandler(buf)]
    log.propagate = False
    log.setLevel(logging.DEBUG)
    log.debug("%s", obj)

    out = {
        "repr": repr(obj),
        "str": str(obj),
        "f-string": f"{obj}",
        "format()": format(obj),
        "%-s": "%s" % obj,
        "logging %s": buf.getvalue(),
        "deepcopy repr": repr(copy.deepcopy(obj)),
    }
    for name, fn in (
        ("model_dump", lambda o: str(o.model_dump())),
        ("model_dump_json", lambda o: o.model_dump_json()),
        ("model_dump(json)", lambda o: json.dumps(o.model_dump(mode="json"), default=str)),
    ):
        try:
            out[name] = fn(obj)
        except Exception:  # not a pydantic model; that path does not apply
            out[name] = ""
    try:
        raise ValueError(f"context {obj}")
    except ValueError:
        out["traceback"] = traceback.format_exc()
    return out


def leaked_on(obj: object, secret: str) -> list[str]:
    return [k for k, v in channels(obj).items() if secret and secret in v]


def reachable_attrs(obj: object, secret: str) -> list[str]:
    """
    Attribute paths on `obj` whose value CONTAINS the secret.

    This is NOT one of the 11 ruled accidental paths and is NOT a leak by
    itself -- a credential object is SUPPOSED to hold its own credential
    (that is the deliberate channel, exactly as SecretRef.handle is). It is
    reported because a "clean on all 11" verdict on a credential object can be
    misread as "this object is safe to hand around", which it is not: anything
    that reads `.token` or `vars(obj)` still gets the material.

    Real `google.oauth2.Credentials` is precisely this shape -- clean repr,
    token in `__dict__`. Found by adversarially testing THIS probe before
    trusting it (zcs4, 2026-09-04).
    """
    found = []
    for name, value in list(vars(obj).items()) if hasattr(obj, "__dict__") else []:
        try:
            if secret and secret in str(value):
                found.append(name)
        except Exception:  # noqa: BLE001, S112
            continue
    return found


class _Leaky:
    """Positive control: an object that MUST leak on every channel."""

    def __init__(self, secret: str) -> None:
        self.secret = secret

    def __repr__(self) -> str:
        return f"<Leaky {self.secret}>"

    __str__ = __repr__


def main() -> int:
    findings: list[tuple[str, list[str]]] = []
    checked = 0

    control_secret = "PROBE-CONTROL-CANARY-must-leak"
    control_leaks = leaked_on(_Leaky(control_secret), control_secret)
    if len(control_leaks) < 5:
        print(f"PROBE INVALID: positive control leaked on only {len(control_leaks)} "
              f"channels ({control_leaks}); this probe cannot see disclosure. "
              f"Discard any all-clear. Per RULING-423 a negative from an "
              f"uncontrolled instrument is inadmissible.")
        return 2
    print(f"positive control OK: leaks on {len(control_leaks)} channels "
          f"(probe can see disclosure)\n")

    # --- Google -------------------------------------------------------------
    try:
        import os

        from zeo_core.integrations.google.auth import GoogleAuthProvider

        secrets = os.environ.get("ZEO_PROBE_GOOGLE_CLIENT_SECRETS")
        if not secrets:
            raise RuntimeError(
                "set ZEO_PROBE_GOOGLE_CLIENT_SECRETS to the enrolled client-secrets "
                "path (the probe reads it; it never prints or copies it)"
            )
        provider = GoogleAuthProvider(client_secrets_file=secrets)
        result = provider.authenticate()
        creds = provider.get_credentials()
        secret = getattr(creds, "token", None)
        if not secret:
            print("google: no live token on the credential object -- SKIPPED "
                  "(enroll first; this is not a pass)")
        else:
            checked += 1
            for label, obj in (("AuthResult", result), ("Credentials", creds)):
                hits = leaked_on(obj, secret)
                hits = [h for h in hits if h not in RULED_EXCLUSIONS]
                print(f"google {label:12}: {'LEAK ' + str(hits) if hits else 'clean on all 11 accidental paths'}")
                if hits:
                    findings.append((f"google {label}", hits))
                held = reachable_attrs(obj, secret)
                if held:
                    print(f"       {'':12}  (deliberate: material reachable via "
                          f"attrs {held} -- expected on a credential object, NOT a "
                          f"leak, but it means this object must not be logged or "
                          f"passed to untrusted code)")
    except Exception as exc:  # noqa: BLE001
        print(f"google: not exercisable ({type(exc).__name__}) -- SKIPPED, not passed")

    # --- Bluesky ------------------------------------------------------------
    try:
        from zeo_core.integrations.social.bluesky.auth import BlueskyAuthProvider

        provider = BlueskyAuthProvider()
        result = provider.authenticate()
        secret = getattr(provider, "_access_jwt", None) or getattr(provider, "app_password", None)
        if not secret:
            print("bluesky: no live session secret -- SKIPPED (enroll first; not a pass)")
        else:
            checked += 1
            hits = [h for h in leaked_on(result, secret) if h not in RULED_EXCLUSIONS]
            print(f"bluesky AuthResult : {'LEAK ' + str(hits) if hits else 'clean on all 11'}")
            if hits:
                findings.append(("bluesky AuthResult", hits))
    except Exception as exc:  # noqa: BLE001
        print(f"bluesky: not exercisable ({type(exc).__name__}) -- SKIPPED, not passed")

    print()
    if not checked:
        print("NOTHING MEASURED: no live credential was reachable. This is NOT a "
              "pass -- enroll, then re-run.")
        return 2
    if findings:
        print(f"FINDING: real credential material escaped on {len(findings)} object(s):")
        for where, hits in findings:
            print(f"  {where}: {hits}")
        return 1
    print(f"CLEAN: {checked} live credential object(s) leaked on 0 of the 11 ruled "
          f"paths, with the positive control proving detection in this same run.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
