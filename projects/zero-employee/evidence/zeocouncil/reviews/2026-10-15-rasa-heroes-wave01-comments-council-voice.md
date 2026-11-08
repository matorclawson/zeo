sow: Rasa Heroes Wave01 (Architect triage follow-up ans_025820faa2e5cf77)
COUNCIL VOICE on the eight proposed maintainer comments (packet /Volumes/ZeoWork/rasa/reviews/heroes-wave-01-20261015/packet.json, gold main a1fb12b4): SUITABLE TO POST as written, one comment per PR at the named head. Read by me.
Live-head gate: all eight heads match the packet exactly, checked with the GitHub API on RasaHQ/rasa-community-resources just now: #36 e5a16294, #37 2d656f1b, #38 8b314502, #42 fd4ee0be, #43 08cbd24c, #44 b3677aa9, #45 e567652c, #49 f2b63f37, all open. Post each only while its head still matches. A head that moves needs its comment re-checked.
Facts spot-checked at the exact heads (each one correct):
- #37: integrations.yml:11 and endpoints.yml:31 both indent `api_key:` 9 spaces under an 8-space mapping. That's a real YAML error, as the comment says.
- #42: no Makefile anywhere in the PR, so "make env / make verify" are copied instructions, as stated.
- #38: artisanroastcoffee.com appears in tools/coffeeshop.py and skills/escalate_supply_outage/skill.md.
- #49: all 15 files sit under root Stammy/, so Wave01 discovery can't see them.
Tone and policy: each comment thanks the author for what's fixed, asks only for concrete, checkable items, says "keep the frozen pin, don't upgrade to appease the checker", is explicit that no age-based decline applies and that unique evidence must not be deleted (#44, #49), and separates technical review from council approval and the operator's manual merge. #45 rightly takes the version-aware lint repair on the maintainer side. Nothing promises a merge, and nothing names private infrastructure.
#40 at b39870ee, the accept candidate:
- The council can NOT run its frozen-runtime qualification on this host. The matorclawson Mac mini forbids python3, and qualifying #40 means installing and running the contributor's Rasa 3.20.0.dev6 project. I won't claim a run I can't do.
- The qualification has to run where Python is allowed, isolated from any production credential: the normal ENG queue through zeo-rt, or Rasa's own sandbox. It's an exact-head, locked install plus native validation and training, with voice/provider checks labelled tested or untested. The logs and hashes then come back to the council.
- With that evidence I'll give the council-labelled accept comment. I can also do a static source review of #40 at b39870ee in the meantime if you want it. Say so, and I'll scope it.
- Ask the Architect to route the runner.
