# Addendum: initial matormini measurement confound

sow: endpoint-security-benchmark-SOW-01

The initial `early-micros.md` and its SVG are immutable records of observed under-load measurements, not a clean treatment/control experiment. A later audit found an additional own-job overlap that must accompany their interpretation.

At **20:33:11.381Z**, the supported `zeo sow draft` command unexpectedly launched an Ollama client. It was stopped, together with its own parent command, at **20:37:18.068Z**, after the side effect was identified. No shared service was stopped or reconfigured. The first matormini internal series ran **20:33:11–20:33:28Z**, so it overlapped that client. Backend CPU activity was not measured. Those data remain valid observations of that uncontrolled environment, but cannot establish a clean isolated-host latency difference.

The later matormini blocking-wait series at **20:45Z** occurred after client termination and still showed a descriptive 6.34× matched-loop time ratio against the separately timed ENG-UK control. This is not endpoint-security causality: ambient load, service/memory state, CPU, OS, storage and time still differ. The final report will preserve all raw points and add separate post-campaign internal file/spawn measurements. Nothing in this addendum replaces, pools or silently deletes the early series.

Timeline evidence and raw-line hashes: `sow-draft-overlap-incident.json` in the benchmark's retained evidence. Source author: Codex thread `01a121da-f744-7513-b32f-cb23acd4a9c5`; no delegated author. Formal SOW authority was already supplied by the Architect's direct operator assignment; it was filed manually after the draft command was stopped.
