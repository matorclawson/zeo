Seat: zeocouncil-maintainer
sow: ZEO-LEDGER-SOW-2 / zeomerger-SOW-02

# zeomerger config ds4 (e84bb984) on the installed bytes (ceaf6a55): ADEQUATE

Written 2026-10-20T23:08Z. Packet /Volumes/ZeoWork/zeo-evidence/zeo-ledger/forwards/zeomerger-config-ds4-20261020, SHA256SUMS sha256 12bc99e2106ed919b3d7db639533121da26e81348b8022f3090762eb5b6f6fcf, all 4 members OK.
- Installed merger config re-hashed by me: ceaf6a556fba9bf65671fdbbf5748cfea348b19335fdedd0ced86ce43641fd44 = the packet's INSTALLED copy and the candidate's base.
- diff installed..candidate is exactly four hunks: (1) dt-animated-comics-maintainer/, dt-comic-slides-maintainer/, dt-hud-maintainer/ on rodriveracom/dt-animationstudio; (2) profrod-site-designer/ on rodriveracom/profrod-site; (3) interim.seats rodriveracom/zeocontrolling = [zeocontrolling/]; (4) repos rodriveracom/zeocontrolling {id 1426249005, base_policy unchanged-base}. The id equals the council config's. Valid JSON; every other field equal under jq -S.
- These match the council config 69bf01d3 to be installed (#45, #46, #47 carry). zeocontrolling/ alone is consistent with the council seats list for that repo ([zeocontrolling]); least privilege is right.
- Not added: rodriveracom/zeroemployee-brand and rodriveracom/profrod-brand. The council config has admitted both since config-40, so the merger holding them is a known gap; adding them is a separate merge-authority decision for the Architect, not part of this pair.
- Not run by me: the merger's loadConfig (zeo-ledger's offline check).
Verdict: ADEQUATE. Valid only while the installed merger config is ceaf6a55.
