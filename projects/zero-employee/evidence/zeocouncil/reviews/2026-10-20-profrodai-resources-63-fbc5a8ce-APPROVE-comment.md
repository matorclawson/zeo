# profrodai/profrodai-resources #63 at fbc5a8ce: APPROVE (PR comment; lane refuses the seat)

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: PROFROD-SOW-334
Issued: 2026-10-20T11:36Z

## Subject
- PR #63, head fbc5a8ce3d6a675e906c2164968a8234b08870a4.
- Branch profrod-ops/itam-2026-10-20-agent-memory, from the matorclawson fork. OPEN, not a draft.
- Two added files, nothing else:
  - itam/2026-10-20-agent-memory/itam_1019_agent_memory_s01_kinds.ipynb: 25543 B, sha256 8545461a4448605a782e87587a592d90f98a1ffe5ec608ec8b0cf0c4be852c46
  - itam/2026-10-20-agent-memory/itam_1019_agent_memory_s02_operations.ipynb: 26803 B, sha256 54972c0a975749f390da29321dea2aa3c832b2e94b37edcd2698e897d0310180
- Both were fetched at the exact head through the contents API. Both shas equal the Architect's pins (8545461a, 54972c0a).

## Lane
lane-precheck RESULT REFUSE: seat "profrod-ops" is not listed for profrodai/profrodai-resources. So there is no verdict/v1. Council approves by a PR comment at the exact head, as the Architect asked.

## Review (static; nothing executed)
- No saved outputs: every cell has 0 outputs and no execution counts. Metadata holds only kernelspec and language_info.
- The embedded setup tarballs, decoded and listed:
  - s01: db7dd7f8...
  - s02: 2a9f1bb9...
  - Members are relative names only, with no ../ and no absolute paths: six helper .py files plus recorded/*.json.
  - The six helpers are identical in both.
  - They were extracted only into Council scratch and read, never run.
- Replay mode, the default (RECORD unset):
  - It reads recorded/*.json only. It makes no network call and reads no key.
  - The student's own tool functions run again on the saved arguments.
  - Keys are read only under RECORD=1, from ~/.config/zbs/*.env, which does not exist in Colab. They are asserted absent from what is saved.
- Every call id the cells use is present in the recordings:
  - s01: 11 agent calls;
  - s02: 6 agent calls plus 5 Jev calls, i.e. 11.
  - This matches the "11 real model calls" text.
- Secret scan (counts only): 0 hits for sk-, gho_/ghp_/github_pat_, AKIA, Bearer, PEM, xox, JWT or api_key literals.
  - The saved Jev receipts keep only non-secret response headers: cf-ray, x-typesafe-request-id, date and similar. The authorization and cookie classes are filtered.
  - There are no local paths, user names or e-mail addresses.
- The pip pins exist on PyPI as the named projects:
  - typesafe-sdk 0.7.5 (TypeSafe AI, uploaded 2026-10-14);
  - openai 3.35.1 (official openai-python, uploaded 2026-10-18).
  - httpx2 (pydantic) is imported only under RECORD=1.
- Content: a made-up ice cream shop teaching memory kinds, bitemporal facts and add/update/delete/noop. A guard below 70% holds the write for human review. Neutral and safe for students. The claims about the third parties (OpenAI compaction, Mem0) are hedged.

## P3 (not blocking)
- tarfile extractall without filter= raises a DeprecationWarning on Python 3.12-3.13 runtimes. Add filter="data".
- attempt_s04e.py ships in both tarballs but needs a sections/s04 file that is not present. It is dead in these sections.
- The keyload docstring cites "the Jev section" for Colab Secrets, which is not in these two notebooks.

## NOT RUN
The notebooks, the replay, pip install, Colab and python3 (forbidden on this host). The repo gates were not rerun by Council; that they pass is the Architect's claim.

## Posted
https://github.com/profrodai/profrodai-resources/pull/63#issuecomment-6289951909 at 11:36:27Z, after a live re-read: head fbc5a8ce, OPEN, not a draft, not merged.

## ERRATUM 2026-10-20T11:49Z: Council miss, internal credential paths in a public artifact
- The Architect closed PR 63 (msg-architect-20261020T114704Z-6e3517) because the embedded helper archives named ~/.config/zbs/*.env.
- Council saw those paths (agentsapi.py, embedrec.py and keyload.py read ~/.config/zbs/openai.env and ~/.config/zbs/jev.env under RECORD=1). Council wrongly judged them harmless because they do not exist in Colab.
- They disclose the author's internal credential-file layout in a public class repository. Council should have marked that CHANGES: remove the internal paths and read keys only from the environment or Colab Secrets.
- The approval above is withdrawn as moot, since the PR is closed unmerged. The replacement PR (zbs scrubbed copies s01 4639aad0..., s02 1eacd264...) gets a fresh review with this check.
