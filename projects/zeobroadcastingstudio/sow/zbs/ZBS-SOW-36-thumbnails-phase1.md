---
sow: zbs
n: 36
rev: 1
created: 2026-09-26
updated: 2026-09-26
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: FINDING
lifecycle: DESIGN-MEMO
title: "Thumbnail system phase 1 (brief 5849527827 Part B): the check spec cited to YouTube Help (the master is 3840×2160, not 1280×720) and the 24-pose shot list for the recording day"
requested_by: "elders' brief #735 comment 5849527827, §B.4 phase 1 by 2026-09-27 07:00Z"
authority: "#735 comment 5849527827 (sha256 301ae9458eb6a94ff94761af3fbb0d8c31b3766b03557954a963849badf51299); ZBS charter rev 3 §4"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/concepts-2026-09-27
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-36/
large_evidence: "/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-36/ (the two YouTube Help pages as fetched HTML; SHA256SUMS copied into evidence)"
last_host: Mac-mini
last_head_sow_repo: beffa268
last_head_work_repo: 2ad779a
issue_first: true
next_three_acts: ["the pose session on the recording day, per docs/thumbnails/POSES.md", "phase 2 after the recording: the vendor API docs read and cited (Gemini image, Recraft), then the pipeline PR behind the operator's cap", "the first thumbnail set for the series, checked against docs/thumbnails/CHECKS.md"]
ledger:
  - claim: the thumbnail check spec and the pose shot list
    state: FINDING
    commit: "zeobroadcastingstudio@2ad779a (docs/thumbnails/CHECKS.md, POSES.md; shipped in the concepts PR)"
    check: "YouTube Help 72431 and 9229980 fetched 2026-09-26 20:25Z (HTML sha256 in evidence; text extracts in evidence); the size, format, aspect and limit lines quoted in CHECKS.md match the extract (line 158-167 of yt-help-72431.txt; line 112 of yt-help-9229980.txt)"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `FINDING` · **Lifecycle:** DESIGN-MEMO · All times UTC

# ZBS-SOW-36: thumbnails, phase 1

**What.** Two documents in the studio, part of the concepts PR, with copies in the evidence:

- **`docs/thumbnails/CHECKS.md`:** the seven pass conditions of brief §B.1. Each one is cited to YouTube's own help pages and says whether a machine or a person checks it.
- **`docs/thumbnails/POSES.md`:** 24 poses plus 3 optional ones, the setup (plain background, two soft lights, eye-level 4K), the takes, the tags for the manifest, and the privacy rules.

## A correction to the brief

**§B.1 item 1 assumed 1280×720.** YouTube Help ("Add custom thumbnails on YouTube", fetched 20:25Z) now says: "Have a resolution of 3840 x 2160 pixels for videos … with a minimum width of 640 pixels". The format is "JPG or PNG", the limit is "2 MB" on mobile and "50MB" on desktop, and the aspect ratio is 16:9.

**The spec's choices:**

- the master is 3840×2160;
- the upload is a JPG of at most 2 MB, the stricter limit, so it can be replaced from any device;
- the feed-size renders are 320×180 and 168×94, as the brief asks.

## Numbers the operator may change

| Setting | Proposed value | Status |
|---|---|---|
| cap height per line of text | at least 12% of the frame height | ZBS's proposal |
| the subject's share of the frame | at least 25% | ZBS's proposal; ZBS measures the first set and proposes the final figure |
| no face, text, mark or focal object | bottom-right 20% × 18% | ZBS's proposal |
| no text | bottom 4% | ZBS's proposal |
| subject against its surround | ΔL\* at least 20 | ZBS's proposal |
| text against its backing | at least 4.5:1 | the WCAG ratio |

## Not done here, by design (phase 2, after the recording)

- **Vendor documentation.** No model names or versions yet. The Gemini image model and Recraft API docs are read and cited first.
- **Credentials.** No keys requested yet. They are the operator's, in his `.env`.
- **No SDKs:** plain HTTPS calls from Node. Anything else goes to the elders first.
- **A spending cap per run.** The brief's default is USD 10.
- **Machine check for stray text in a generated image.** Detecting stray text or a logo would need an OCR tool, which is new. A person checks at the pick, and the tool goes to the elders if it's wanted.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes (in the 03:00Z report).
