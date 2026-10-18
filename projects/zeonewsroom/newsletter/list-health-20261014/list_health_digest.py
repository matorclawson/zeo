"""The digest of a removal set: the one definition the dry run, the execution and the manual path share.

digest = "sha256:" + hex(SHA-256(each id as UTF-8 bytes followed by one LF byte, in byte-wise sorted order))

- ids are platform contact ids as strings (a Kit subscriber id or a HubSpot contact id), never addresses;
- sorting is on the UTF-8 bytes, so "10" sorts before "9";
- every id, the last one too, is followed by one LF (0x0A);
- an empty id, a duplicate id, or a whitespace or control character inside an id is refused;
- the empty set has the digest of zero bytes.
Run `python3 list_health_digest.py` to check the test vectors beside this file.
"""

from __future__ import annotations

import hashlib
import json
import pathlib
import sys
import unicodedata


def digest(ids) -> str:
    encoded = []
    for value in ids:
        if not isinstance(value, str) or not value:
            raise ValueError("an id is a non-empty string")
        if any(c.isspace() or unicodedata.category(c).startswith("C") for c in value):
            raise ValueError("an id has no whitespace or control character")
        encoded.append(value.encode("utf-8"))
    if len(set(encoded)) != len(encoded):
        raise ValueError("an id appears twice")
    body = b"".join(item + b"\n" for item in sorted(encoded))
    return "sha256:" + hashlib.sha256(body).hexdigest()


def check(path: pathlib.Path) -> int:
    document = json.loads(path.read_text())
    failures = 0
    for case in document["valid"]:
        got = digest(case["ids"])
        ok = got == case["digest"]
        failures += not ok
        print(("ok  " if ok else "FAIL"), case["name"], got)
    for case in document["refused"]:
        try:
            digest(case["ids"])
        except ValueError:
            print("ok   refused:", case["name"])
        else:
            failures += 1
            print("FAIL accepted:", case["name"])
    return failures


if __name__ == "__main__":
    here = pathlib.Path(__file__).with_name("digest-test-vectors.json")
    sys.exit(1 if check(here) else 0)
