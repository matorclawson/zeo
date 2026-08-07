---
intake: 2026-08-07-zeo-release
project: zeo
genre: intake
created: 2026-08-07
status: CHARTERED
---
WHAT: publish `zero-employee` to PyPI, command `zeo`.
WHY: the tool is the product. Outside eyes are the next real check on it, and the name is already
reserved (404 on PyPI, verified 2026-08-06).
DONE WHEN: `uv tool install zero-employee` on a clean machine yields a working `zeo --board`.
NOT THIS: the docs site, the marketing, the rename of the `sow_lint` import path. LEAK SCAN FIRST -
the docstrings carry internal paths, stream names and ruling numbers, and what ships is a
deliberate decision, not a side effect.
