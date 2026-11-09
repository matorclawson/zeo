Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: voice runtimes 8952 (travel) and 8953 (factory). Static read of the runtime overlays, ADEQUATE for today with 4 conditions. Recorded 2026-10-22T14:21:48Z.
Inputs: voice_patch.py sha256 330be7dccd75 (snapshot in the scratchpad); voice_config.py 7b9de5f57c58; travel receipt cf5b653d8e56; factory receipt 5746954b74a9; overlay diff against main 1f34c691 (launcher, server, integrations).

**What I read.** Both voice runtimes load `voice_patch.py` (108 lines). It makes three fixes in memory and edits nothing under site-packages:
- a fallback that uses the EndOfTurn frame's own transcript;
- a bounded reconnect after a remote close: at most 5 tries, each logged at WARNING;
- 80 ms of silence after 4 s idle.

**Key handling (factory overlay).**
- DEEPGRAM_API_KEY is read from the env file into the Inspector child only; the MCP and entry children do not get it.
- `voice_config` never copies the key.
- Both receipt folders were scanned: no `sk-` tokens and no `Token` headers.

**Factory overlay changes.**
- Ports move to 8953, 5013 and 8954.
- The closed request set gains one entry, the digit form of the good request.
- The overlay hardcodes a /Volumes/ZeoWork path in `launcher.py` PYTHON.
- It reverts #155's SCRIPTED interpreter fix.

**Conditions**
1. The source PR drops the hardcoded path, keeps #155's interpreter fix, and makes the ports options rather than edits.
2. `voice_patch` comes with regression tests:
   - a turn that arrives only as EndOfTurn;
   - a remote close followed by a reconnect;
   - idle silence.

   The PR must also say it patches private engine names, pinned to Core 0.36.3 and 0.35.6.
3. The Chrome insecure-origin flag covers only the four exact origins and is removed after the class.
4. The label stays honest: the Deepgram file tests PASS, but the physical microphone is unqualified.
