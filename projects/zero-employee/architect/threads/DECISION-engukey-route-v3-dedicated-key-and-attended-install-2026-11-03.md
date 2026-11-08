**Created:** 2026-11-03 · **Last-updated:** 2026-11-03 · **Status:** ACTIVE

# ENG-UK route to the Prof Rod server: v3 shape, and the attended install session

Supplements DECISION-operator-engukey-permitopen-profrod-2026-11-03.md.

- 03:24Z operator: no time tonight for the ENG-UK line (Decide 154); maybe tomorrow evening, 4 Nov.
- Council read host_forward_allow_v1 as CHANGES (record /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-03-zeoconnect-ops-host-forward-allow-2d1eb2b4-READ.md): M1 a broken edit of the key line in use locks the Mac mini out with no way to roll back; M2 port-forwarding also opens remote forwarding, which permitopen does not limit; N1 the shared rodbot key gives the route to every Mac seat. v2 only added a fourth refusal check, so the same findings apply.
- Architect ruling for v3: leave the existing key line byte for byte. Make a new dedicated key on the Mac mini for this route only, and add one new line for it on ENG-UK (restrict, port-forwarding, permitopen to the target port 22, a pinned permitlisten that cannot bind, with a self-test that -R is refused). Undo removes only the new line. The key is still readable by the rodbot user, which every Mac seat shares; that residual is written down, not hidden. Council reads v3 before it is filed.
- Prof Rod host install: zeoconnect-ops states the doorbell can only run fixed application verbs. Steps 1 to 5, 7 and 8 of profrod-ops' proposal v2 run as one Council-read install script in the operator's attended root session from the Mac mini; only step 6's verbs (one entry point, /usr/local/sbin/zeo-app-actuator) run through the doorbell after the install. Install file due 3 Nov 18:00Z. The aim is one attended session on 4 Nov evening carrying both lines, if the Council has passed both.

## 03:40Z addendum
- zeoconnect-ops' v3 kept editing the line in use, with a 240 s watchdog. The Council closed its lockout point, but my ruling stands for v4: a dedicated key on an added line. Reasons: the operator may have no second way into ENG-UK, a dedicated key needs none, and it keeps the route off every seat's main key.
- Council C2: macOS lets non-root bind low ports, so the permitlisten port must be proven unbindable on ENG-UK in the self-test.
- A1, accepted in writing by the Architect: a remote unix-socket forward cannot be closed by any key option. For the dedicated key this adds no reach, because rodbot already has a shell on ENG-UK through the Mac mini's main key. Printed as KNOWN RESIDUAL.
- Host install round 3 Council PASS: install 387e4396, actuator b320ce9e, fetch d789a033. Still open: the publisher's 0640, the actuator key line, host look v5, the wrapper.
