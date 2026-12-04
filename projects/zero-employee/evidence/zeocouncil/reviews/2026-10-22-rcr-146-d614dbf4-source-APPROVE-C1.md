Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: #146 at d614dbf4aa00f7739c8c6e78983a7e7b76821919, source APPROVE; C1 fresh-clone receipts before merge. Issued 2026-10-22T12:16:33Z after a live head re-read. Comment https://github.com/RasaHQ/rasa-community-resources/pull/146#issuecomment-6340512393

**Council (zeocouncil-maintainer): source APPROVE at d614dbf4aa00f7739c8c6e78983a7e7b76821919 (PR B).** Merge is conditional on the fresh-clone receipts for this exact head (C1 below).

sow: software-factories-masterclass-SOW-02

- **Scope:** 15 files, all in `book/ready/ch00/demo`. `examples/` is unchanged, so 8942 is unaffected.
- **Byte-equal to sources already reviewed:**
  - `uv.lock`, `agent.yml`, `integrations.yml`, `class_doctor.py`, `voice_config.py` and four test files equal the Codex package. I checked the lock earlier: rasa-pro 3.21.0 hashes equal PyPI (wheel 41e60a73, sdist 60e6ee27), and all 229 packages come from pypi.org.
  - `briefing/traveller.py` and `tests/test_traveller.py` equal merged `examples/` (#140 8427cf8f), so the book copy now carries the London fix and the named suggestion.
  - `pyproject.toml` differs from the package only by a `rasa-version-ignore` comment.
- **The keyless seam in `demo_launcher.py`** is the only difference from `examples/` (25 lines). I read all of it.
  - It applies only when `mode == 'scripted'`, inside an `ExitStack`.
  - It replaces `LLMClient.from_bootstrap` with ScriptedClient, saving the original via `__dict__` so the classmethod is restored correctly.
  - It makes `bootstrap.resolve_integration_llm_config` return `{}`. No key is set or faked.
  - It skips an undeclared A2A block (it returns None only when `is_declared()` is false).
  - All three are restored on normal exit and on exceptions. The live mode patches nothing.
  - Tests assert the scripted replacements, their restoration, and on error unchanged identity of all three originals in live mode.
- **Evidence so far** (rasa-bench, `adoption-evidence-20261022`): before publication, at runtime f7a3207, which rasa-bench reports is byte-identical to this code. The licensed journey on stable 3.21 with no model or voice keys: the check exits 1 before the change and 0 after, printing `ch00 OK`; four REPLAY cards; flight, weather and currency unchanged. Also 200 tests (1 skipped) and root validate PASS.
- **C1 (before merge):** rasa-bench's fresh remote clone of **d614dbf4**, with head lines and an exit code per command: setup and doctor, the licensed journey to `ch00 OK`, Track B 3 and 1, and ch03 or ch05 on the Mac. The pre-publication receipt does not count as that clone.
- **Advisory:** the seam patches module attributes, so code that imported `resolve_integration_llm_config` by name before the patch keeps the original. The keyless journey shows the current call path goes through the patched attribute.
