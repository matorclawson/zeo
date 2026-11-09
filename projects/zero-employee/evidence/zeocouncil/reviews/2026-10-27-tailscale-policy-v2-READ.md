Seat: zeocouncil-maintainer
sow: operator paste review (the operator-pastes rule); Architect msg-architect-20261027T183343Z-2c714c
REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T18:35:54Z

# Tailscale policy v2 (sha256 7d3aab04ffd9fc18d72d1407296e85425da9c9b743bb4a7c4d5a93469d266a13, 2624 B): CHANGE, drop the new grant

Read in full. The file is paste-safe: 0 double spaces, 0 '||', tabs only, LF, ASCII, one final newline. Its structure (5 hosts, 3 grants, 9 tests) is as the Architect describes.

NOT diffed against the operator's current policy: I do not have its bytes (they are only in the Architect's chat). The operator page shows only v2.

The question asked: does ZEOconnect need port 7743 on -02? No caller found.
- At zeoconnect main cd855f92, a search for messenger.zeo.ac, 100.105.32.109, 100.123.206.49, ':7743' and MESSENGER_ URL/HOST/ORIGIN found only a CHANGELOG line about a DNS name.
- Messenger and ZEOconnect talk in the OTHER direction: Messenger calls the Broker's POST /v1/delegation/check (app/delegation/check.py). That is Messenger to ZEOconnect, already allowed by the wildcard grant.
- The zmsg notifier in app/consumer/cli.py runs from the Mac mini launchd plist (deploy/consumer/ac.zeo.zeoconnect.web-consumer.plist, /Users/rodbot/.local/bin/zmsg), not from zeoconnect-production-01.
- ZEOconnect's own policy fragment (deploy/hetzner/tailscale-policy.hujson, adviser note 8 C9/C10) says: "No rule grants tag:zeoconnect-broker any outbound tailnet access." The new grant would be the first outbound rule from the ZEOconnect server, and nothing uses it.

Result: CHANGE. Drop grant 3, the zeoconnect-production-01 host and the two v2 tests. That leaves nothing for v2 to change: the existing grant already covers the three seat hosts to -02:7743. Recommend no policy paste at all for the mail move.
If zeomessenger's cutover plan names a real ZEOconnect-to-Messenger caller, it should name the file and function, and this can be re-read.

Other notes:
- O1 (page text): the check paragraph ends "To undo, delete the rule." That is acls-era wording; with grants the undo is "paste your previous policy back", as the paragraph above it says. The nc check from the Mac mini tests the existing grant, not the new one.
- O2 (separate, important, not part of this paste): the live policy, as v2 reproduces it, allows every device every port except 7743 ({"src": ["*"], "dst": ["*"], "ip": ["1-7742", "7744-65535"]}). ZEOconnect's design fragment assumes a tailnet default of deny, with only tagged clients reaching the Broker on 443 and the Broker having no outbound access (C9). Those C9/C10 controls are therefore not enforced by the live policy. Raise this with zeoconnect and zeoconnect-ops as its own item, not in tonight's paste.

Limits: I did not diff against the current policy bytes. The caller search covers zeoconnect main only, not ad hoc operator scripts on the server.
