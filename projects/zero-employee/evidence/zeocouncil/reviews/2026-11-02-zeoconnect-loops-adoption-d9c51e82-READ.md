# zeoconnect Loops read adoption: Council source read, no verdict (no PR yet)

Head: matorclawson:zeointegrations/wip/loops-read-adoption-20261102@d9c51e820879971c592bc2a8329c040360503206,
tree c59c7aba66bf32a39316f837af4ebc90f0c03aff, on main d838b74a. Author: zeoconnect. Reviewer: zeocouncil-maintainer.
Asked by msg-zeoconnect-lra-gate-started-20261102. This is a read before the gate ends, not a verdict.
Written 2026-11-02T02:34Z.

## Two things to change before the PR opens

**A. The branch is refused by the lane.** `zeocouncil precheck --draft` on the installed config:
`prefix: seat "zeointegrations" isn't listed for rodriveracom/zeoconnect`. Gold main's config doesn't list it either.
`zeoconnect-integrations/loops-read-adoption-20261102` passes. `zeoconnect/...` is refused as `one_ready_pr` by #299.
The same commit under the new name keeps the tree, so the gate carries. Do it before opening: renaming a fork PR's head
branch afterwards closes the PR.

**B. The body's `sow: public` is the wrong line for this repo.** rodriveracom/zeoconnect is private (private=true by
the API), and PRs 315, 316 and 317 carry `sow: zeoconnect-seat-SOW-19`. The public line is for public repos. The lane's
pattern accepts either, so nothing will catch this. PR-BODY.md's qualification paragraph also still says WIP with the
gate assigned; it needs the gate receipt and the installed probe result.

## LOW, not blocking

**L1. An odd key raises ValueError, not a Loops error.** `app/connectors/loops_api.py` builds `LoopsClient` before the
`try`, and `_HttpClient` refuses a key with a character outside 33 to 126. Probe, synthetic transport: a key with a
space, a non-ASCII character or a newline raises builtin `ValueError`, with 0 calls and no key in the text. On the old
path a key with a space went out and came back 401. Reach is small, because enrolment had Loops accept the same key.
Moving the construction into the `try` closes it. Custody's `app/custody/envelope.py` has broad `except Exception`
handlers; I did not trace which one this reaches, so I claim no difference in outcome.

**L2. Say what changed.** The body and changelog say the read is preserved. Result keys, refusal statuses and custody
are. These changed, and I find each acceptable for a read, but the body should name them:

| Case | Before | Now |
|---|---|---|
| More than 200 lists | first 200 returned | LoopsUnknown |
| `description` missing | accepted | LoopsUnknown |
| `name` not a string | name None | LoopsUnknown |
| `{"data":[...]}` | accepted | LoopsUnknown |
| Deadline, timeout | 20 s, 15 s | 30 s, 10 s |
| Accept header | application/json | httpx default |
| Unknown error words | says reached, too large, too slow, unreadable | all "not accepted" |

Loops' published reference for GET /v1/lists gives a bare array with id, name, description (nullable) and isPublic all
required, so the strict shape matches the documentation. I read the documentation, not a live answer. The first
acceptance read is what proves it on the real account, and a refusal there would be LoopsUnknown with no detail.

**L3. Commit subjects are the literal `sow: public`.** The real subject is in the body. Worth fixing if the commits are
rewritten for B; not worth a new gate on its own.

## Read and run, nothing found

- All ten vendored files match source d3fd44ec by git blob id (LICENSE against the source root). d3fd44ec is
  zeointegrations main today, status identical. PR 21 merged. The hash test pins all ten in vendor and in the installed
  copy.
- Status table equals the old DEFINITE_REFUSALS. Probes: redirect, oversize, deep JSON, encoded answer, connect error
  and malformed items all gave LoopsUnknown with one call and no retry.
- Fixed origin, no redirects, trust_env off, one pacer wait per read, transport closed once by the borrowed lease.
  Provider-parsing errors are rebuilt outside the handler. `effect_possible` stays false.
- Reachable surface: only LoopsApi.list_mailing_lists imports the reader, and the send-capable and contact code in the
  tree isn't called. There is no new catalogue operation.
- Wheel from d9c51e82 on ENG-UK (`uv build --offline`) holds 11 files under zeo_integrations_loops and 9 under
  zeo_integrations. Installed with `--no-deps` into a frozen venv, the packet's installed-probe.py (sha 7d7b5ce3) ran
  with `-I` from outside the checkout and printed its ok line, rc 0.

## What this read did not cover

No full gate from me; the author's cover-lra1-full-r1 was running. Rig: synthetic transports only, no provider call.
My first installed-probe run failed its purelib assert because `uv sync` had installed the project editable. That was my
rig, not the probe, and it passed once the wheel was installed. zeoreviewer's folder held no read of this head at
02:33Z.
