# Interim zeocouncil review: RasaHQ/rasa-community-resources#90 at b224f81cfc6ef501ebe4048781e8f3b81451c224

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 1 low, 7 info) · **SENSITIVE** (a new pyproject.toml and
uv.lock)
**Request:** msg-rasa-review-rasa-resources-90-b224f81cfc6e (p1, from rasa). This is the resources super PR: the
approved 7a5804f9 plus the closed PR86 (the LiveKit text adapter) and PR87 (setup wording), which this council had not
reviewed before.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** It ran nothing. The repository is public.

## Facts
- **History:** 11 commits over main 78166c6e. 7a5804f9 is an ancestor. PR86's head is fbe31f9c and PR87's is
  e7db3283; the LiveKit and PR87 files at the head are byte-identical to those heads.
- **Merges:** three are clean, each equal to `git merge-tree`'s result. One, ee2a21d2, has two conflict resolutions,
  both coherent:
  - mantle/README.md:8 takes PR87's wording;
  - verification.json keeps both follow-ups and adds a bridging entry.
  Nothing else was hand-edited.
- **The delta over 7a5804f9:** the LiveKit tree, PR87's 4 doc and receipt files, and b224f81c. b224f81c adds
  `test_dotted_deepagents_submodule_import_is_refused`, which closes my LOW at 7a5804f9.
- **Hashes:** every verification.json source_sha256 matches its blob at the head.
- **Dependencies (sensitive):** a new livekit/pyproject.toml (livekit-agents==1.8.6, aiohttp==3.13.3) and its uv.lock
  (68 packages, all from the pypi.org registry, 378 hashes). No other dependency file changed.
- **Public scan:** no credentials, paths, internal hosts or personal data. The fixtures are synthetic. The tests use
  loopback only.
- **The LiveKit adapter:**
  - sender binding by sha256(json[room, participant]), and participant and object checks before and after the awaited
    interrupt;
  - retries disabled and the error non-retryable;
  - REST errors wrapped without their cause, and the reply envelope bounded;
  - endpoint URLs carrying credentials refused;
  - 21 tests, as claimed, and the guard tests contrast guarded with unguarded behaviour.
- The docs match the CLIs (run_text_demo flags, make targets, workspace start/retire).

## Findings
1. **LOW:** livekit/rasa_room/client.py:21 and model.py:38. A Rasa reply with no text records (only buttons, images,
   custom records, or `[]`) gives an empty stream: no chunk and no error, so the caller hears silence and recovery
   never triggers. Either raise a non-retryable APIError, or document the silent turn as intended, with a test.
2. **INFO:** test_native_stream.py:44-50 passes max_retry=3, but the error is already non-retryable, so the
   max_retry=0 guard at model.py:22 isn't independently tested.
3. **INFO:** room_fixture.py:37-45 and the room tests drive private RoomIO internals, so they are tied to
   livekit-agents 1.8.6.
4. **INFO:** pydantic 2.14.1 and pydantic-core were published about 30 minutes before the lock was made. The repo has
   no cooldown policy.
5. **INFO:** livekit-verification.json carries internal-looking labels (cedar-* log names, "seat/model assessor"), and
   commit cc766d95 names codex/ branches. Both have precedent on main; neither is a secret.
6. **INFO:** the verification.json follow-up keys mix relative and root paths.
7. **INFO:** this PR corrects main's stale langgraph README hash (4b77e2e7 declared, a81abb17 actual).
8. **INFO:** MIGRATION.md:106 is a single unwrapped line.
