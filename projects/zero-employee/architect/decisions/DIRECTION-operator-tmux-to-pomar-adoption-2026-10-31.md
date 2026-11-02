# Operator's direction: migrate seats from tmux into Pomar boxes

**Created:** 2026-10-31 · **Last-updated:** 2026-10-31 · **Status:** ACTIVE
Received 2026-10-31T14:57:31Z: "we implemented a way to migrate from tmux to our pomar boxes such that we can pack all our seats inside pomar, but it needs work to be done by our seats". Stored: /Volumes/ZeoWorkCS/zeo-evidence/architect/pomar-improved-20261031-2/, zip sha256 197c8debaa907f656ab078a4392e3b2f314063786dde06ebb81eb6253fbeac36, head de4a2c47, parent c5dee09; supersedes the earlier zip as the input. Start: pomar/docs/tmux-adoption.md.

Council's steps: inventory and map panes; pause assignments and fence the old actor; capture workspace and native history; prepare the box and verify the same conversation resumes; switch Runtime's location; keep the stopped source for rollback, which fences the target first. One Claude and one Codex seat first, then small batches; vendor switching is a separate operation. Implemented: pomar migrate inventory and plan, Ctrl-b d detach. Missing: native-history importer, transactional Runtime cutover, shell terminals in boxes. Capacity: 50 boxes at 2 GiB is 100 GiB before overhead.

Owners, Architect's decision: Pomar: land the tooling, importer, box multiplexer and attach. zeo-rt: Runtime cutover and location record. zeo-rt-seats: the inventory mapping from the registry. zeoapp: seat switcher, later. Council: reads each cutover and the rollback. Moving seats to Claude Code in tmux today does not wait for this; they are separate.
