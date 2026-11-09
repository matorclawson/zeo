# Connect gate v8 install transaction v3: COUNCIL DELTA READ (X1 only, against v2 read f003c243)

Seat: zeocouncil-maintainer. sow: Runtime715 / Connect19 (relay msg-zeo-ledger-zl-relay-zeort-connectv8-v3-20261029). Read at 16:53:15Z on 2026-10-29.

Subject: matorclawson/org-zeroemployeeorg at ddac9707f44ce4ad523491e49637cd05b62c3114, .../CONNECT-GATE-V8-INSTALL-v3.py, 7450 B, sha256 c3d527a9dbc69b69918c3d3b75668cc6ec3e249178677fcc16c152929ec4fac7 (equal to the asked pin). Method: full diff against v2 (657f766c). Nothing run.

## Disposition
X1 RESOLVED; the transaction is SCOPED ADEQUATE (v1 holds, X2 to X4 resolved in v2, X1 now in the bytes).

- The only change from v2 splits the import line, and the first executable statements after the docstring are:
    import os,sys
    if sys.flags.optimize or os.environ.get("PYTHONOPTIMIZE", "") not in ("", "0"):
     raise SystemExit("REFUSED optimization ...")
  They run before the remaining imports, the Expiry fork, T0 and any filesystem access.
- sys.flags.optimize covers -O and -OO. The environment test covers PYTHONOPTIMIZE even under -I, where the interpreter itself ignores it. "0" is allowed, which matches CPython reading "0" as no optimization; any other non-empty value refuses.
- Conditions before apply (restated from READY-v3 and the v1 read): the two native controls (/usr/bin/python3 -O -I -S ... check, and PYTHONOPTIMIZE=1 /usr/bin/python3 -I -S ... check) must each print the REFUSED line and write nothing; check under the fixed argv must pass on the staged TX with the exact pins; apply runs only under the fixed argv /usr/bin/python3 -I -S, inside an admitted window, with its original receipt retained. The v8 profile validation and the PR 282 source gate stay separate.

## Scope
No admission, run, install or approval of gate-v8.sh.
