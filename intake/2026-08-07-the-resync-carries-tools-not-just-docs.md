---
intake: 2026-08-07-the-resync-carries-tools-not-just-docs
project: zero-employee
genre: intake
created: 2026-08-07
status: CHARTERED
chartered_by: GOV-MASTER-SOW-19
---
WHAT: a tool built in one corpus reaches the other without a human copying it.
WHY: FOUR instances today. intake/ (a whole genre), roles/TOOL-RUNBOOK.md (imported by a seat
definition that pointed at a file which did not exist), tools/hooks/zeo-digest.sh, and
tools/hooks/cc-stop.sh - which meant profrodai logged four null-cost sessions tonight while
sovereignagents logged real dollars. Each time --resync-check reported the corpus CURRENT,
because the resync derives a FIXED FILE LIST BY NAME and knows nothing about anything added
after that list was written. I hand-copied all four rather than fixing the mechanism, which is
how a fifth arrives.
DONE WHEN: a tool or genre added to the upstream corpus appears in the inherited one on the next
resync, demonstrated by adding one and running it - not by extending the list again.
NOT THIS: not a wholesale directory mirror. tools/stream-instruments/ holds proof-instruments
with proven-at headers naming a specific work-repo SHA, and copying those between corpora would
be the unproven-reimplementation-wearing-a-proven-name failure the home ruling exists to prevent.
And NOT a rename or move of anything landed - RULING-016 section 5. The distinction the fix needs
is which trees are SHARED MACHINERY (tools/hooks, tools/doctrine, the genre dirs) and which are
LOCAL EVIDENCE (stream-instruments, learnings, ruling, projects) - and that boundary is a ruling,
not a glob.
