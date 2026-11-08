**Created:** 2026-11-03 · **Last-updated:** 2026-11-03 · **Status:** ACTIVE

# Operator decision: narrow ENG-UK forwarding to the Prof Rod server (Decide 154)

Operator in chat, 3 Nov 2026 about 03:18Z, answering Decide 154: "ok, do it".

Context: the Prof Rod shared host (profrod-production-01) accepts SSH only from ENG-UK; Do 151 found it not reachable directly from the Mac mini; zeoconnect-ops found that ENG-UK's sshd config allows forwarding but the Mac mini's key line in rodbot's authorized_keys on ENG-UK forbids it (administratively prohibited even to ENG-UK's own loopback).

Decision: one reviewed operator line changes only that key line to permit forwarding to exactly the Prof Rod server's port 22 (permitopen), everything else unchanged, with a dated backup, the old line as the undo, and a self-test that every other destination is still refused. The Architect refused the exec-relay alternative (it would bypass a deliberate restriction). profrod-ops' install proposal v2 does not depend on the read-only look.
