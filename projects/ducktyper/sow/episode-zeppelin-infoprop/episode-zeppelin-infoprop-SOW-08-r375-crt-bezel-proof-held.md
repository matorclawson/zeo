---
sow: episode-zeppelin-infoprop
project: ducktyper
n: 8
rev: h
schema_rev: 17
incarnation: 055218e9
resume_cost: 1
created: 2026-08-24
updated: 2026-08-24
supersedes: g
requested_by: "operator visual direction 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-episode-zeppelin-infoprop-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-episode-zeppelin-phase2-codex-20260824
branch: stream/episode-zeppelin-phase2-codex-20260824
last_host: matormini-01
last_head_sow_repo: 1c5a573
last_head_work_repo: 93b6ef13
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: "The CRT bezel correction is implemented and rendered as still proof; R375 still requires operator eyes, and the release integration must wait for separate music and Quackster-mouth readiness before producing any production Episode 004 MP4."
next_three_acts:
  - "obtain operator eyes on the exact full-frame and close-up CRT proof"
  - "cherry-pick the full three-commit zeppelin series into the release integration branch once its music and mouth dependencies are ready"
  - "only then run the full Episode 004 production render and full-duration inspection"
ledger:
  - claim: "crt-treatment-is-inside-measured-inner-screen-and-font-is-registered"
    state: SHIPPED
    commit: "ducktyper@93b6ef13"
    check: "@sa/comic-episodes typecheck + lint -> pass; @sa/assets tests 29/29; @sa/comic-primitives tests 425/425; real Remotion still frame 3020 -> exit 0"
    gate: "R375 CRT bezel correction"
  - claim: "operator-eye-proof-is-available-without-a-production-render"
    state: HELD
    commit: "ducktyper@93b6ef13"
    check: "full-frame and enlarged close-up below show MEMORY TRAVELS contained within the rounded teal bezel"
    gate: "operator eyes"
---

# SOW — Episode 004 zeppelin InfoProp · R375 CRT bezel proof held

## Delivered correction

Commit `93b6ef13` registers the supplied Bitcount Single variable face via
the existing `staticFile` + render-gated `FontFace` pattern, then renders the
takeaway inside the genuine zeppelin's inner CRT surface. The source glyph file
is not copied or vendored: the standard provisioned
`packages/assets/public/fonts` symlink reaches
`SA_Media/source/fonts/BitcountSingle-VariableFont_CRSV,ELSH,ELXP,slnt,wght.ttf`.

The unmodified art remains SHA
`360d95d48441bfec72fa42e7c38c00c214c9653f19fb24afc64908b1a064481c`.
Measured against its `2816×1536` viewBox, the prior outer panel
`x=992..2108, y=478..1052` is the teal bezel. The registered inner display
surface is now exactly `x=1052..2056, y=542..996`, normalized to
`x=0.3736, y=0.3529, w=0.3565, h=0.2956`. CSS clips the dark CRT treatment to
that rounded region, leaves the teal frame visible, and applies only a
restrained scanline/phosphor treatment. There is no paper sheet, graph-paper
overlay, independent card, external-silhouette change, URL, or audio/mouth
change in this correction.

## Operator-eye evidence

- Full episode frame: `/Users/rodbot/Documents/SA_Media/tmp/episode-004-zeppelin-phase2-20260824/crt-bezel-proof/episode-004-explain-10-crt-full-frame.png`
- Enlarged bezel proof: `/Users/rodbot/Documents/SA_Media/tmp/episode-004-zeppelin-phase2-20260824/crt-bezel-proof/episode-004-explain-10-crt-close-up.png`
- Unmodified source-art reference: `/Users/rodbot/Documents/SA_Media/tmp/episode-004-zeppelin-phase2-20260824/crt-bezel-proof/zeppelin-unmodified-art.png`

The full frame is real Episode 004 at frame 3020, the existing
`explain-10` display state. It proves the prop remains above the dialogue lane
and inside the prior fixed safe anchor. The close-up proves the complete
`MEMORY TRAVELS` line sits inside the original teal bezel with a visible teal
margin on every side. These are diagnostics only under `SA_Media/tmp`; no MP4
was made.

## Release integration contract

Cherry-pick in order from `stream/episode-zeppelin-phase2-codex-20260824`:
`d2e3e540`, `52596118`, then `93b6ef13`. Preserve the SVG hash and all three
commits together: the first supplies the asset/registry/resolver, the second
supplies the evidence-proven safe band, and the third corrects the operator's
CRT-bezel direction. Do not integrate it as a stable overlay, do not alter its
frozen screen coordinates, and do not render Episode 004 until the music-fade
and Quackster-mouth owners have reported their commits ready. Then rerun the
applicable gates and inspect full-duration contact sheets before operator eyes.
