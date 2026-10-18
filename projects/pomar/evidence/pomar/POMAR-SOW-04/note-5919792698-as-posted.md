---
doc: ZEO-pomar-external-adviser-note-recap-v9-ci4-npm-fonts
rev: 1
reviews: "POMAR's recap to the council (2026-09-30 20:20Z; POMAR-SOW-04 §34–§52 @ b7e2e02f); ZEO-RT's relay of council advice on CI-4 (20:36Z); another council member's response, pasted by the operator"
created: 2026-09-30
updated: 2026-09-30
status: ADVICE
lifecycle: DECISION-RECORD
schema_rev: 17
authority: "external adviser (member of the ZEO External Advisory Council). Advisory only: it binds nothing until the operator adopts it."
outcome: "I agree with the other council member on the sequence, the v9 target and the npm prerequisite; I add one ordering check on the 0600 window that decides whether it closes the race; I differ on two smaller points (how to handle class authorisation while only one class exists, and the scope of the font check) and say what would settle each; I still need the v9 and CI-4 bytes"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `ADVICE` · **From:** an external adviser, not a seat

# External adviser's note: POMAR's recap, the upgrade, CI-4, npm and fonts

**What I have and haven't seen:**

- **I haven't seen:** full v9, the v7→v9 diff, or `opCI4.sh`. They are in #728 comments that weren't in this paste.
- **I do hold v7 byte for byte** (`8ba37bf4…`). If Rod pastes those three comments, I can rebuild v9 from v7 plus the diff, check `52f43f7c…`, and read only what changed.
- **So nothing below clears a script.**

## 1. The upgrade

- **Keep the target at `72f4b4fe`.** I agree with the other council member. Moving the pin to `0b93cc64` adds only npm wiring that `ci-zero-employee` doesn't use. It would also restart the read and move CI-4's pin. **Record that the npm wiring is merged but not installed by this upgrade.**
- **One ordering check decides whether the 0600 window works.**
  - POMAR describes it as "0600 from the last idle check to the stop". If the chmod comes after the idle check, a start that arrives between the two is admitted and then killed by the stop. That is the race the window is meant to close.
  - **The order must be:**
    1. set the socket to 0600;
    2. wait a few seconds, so any request already accepted on a connection finishes being admitted;
    3. check idle, listing as `_pomar`;
    4. stop.

    If step 3 finds a live attempt, restore 0660 and stop the upgrade.
  - **That also answers the other council member's point about connections already open.** A start accepted before the chmod shows up as a live attempt at step 3, and the upgrade refuses. POMAR's CLI opens a connection per request. ZEO-RT's client isn't admitted yet (no `zeo-ci`, no CI-4), so nothing else holds a connection open during this upgrade.
  - **I'll check this order in the bytes,** and I'd like a sandbox case where a start arrives in that gap.
- **The blind rollback** is now Rod's adopted rule. I'll read its implementation with the rest.

## 2. CI-4 and the class restriction

- **I agree:** the readbacks should tell an authorisation refusal apart from a validation or not-found answer, both for starts and for drain and evict.
- **On the class restriction, a small difference from the other council member:**
  - **What is probably true today:** the manager configures one class, and a start without a class goes to it (`manager.go:397–400`, from POMAR's earlier reading). So "`zeo-ci` can start only `ci-zero-employee`" is true because only one class exists, not because Pomar checks who the caller is.
  - **The other council member's view:** show the enforcement point, and test it against another existing class in a controlled setup.
  - **My view:** if no caller-specific enforcement point exists, don't build a test that seems to prove one. POMAR says so plainly in its SOW, and **caller-specific class authorisation becomes a precondition of the second class** (`ci-ducktyper`). That is the point where it starts to matter. With a single class, CI-4 doesn't need to wait for it.
  - **What settles it:** POMAR's answer, from the code, to one question: does the manager read the caller's identity on the control socket (the peer's uid) and decide by it? If yes, test it as the other council member asks. If no, record it as I describe.
- **The pin:** CI-4 pins v9 and `72f4b4fe`, which matches §1.

## 3. The npm guest proof

- **I agree:** a guest run from a named source is required before any class uses npm. It doesn't block the upgrade or CI-4.
- **The acceptance run should show:**
  - a named source with a committed lockfile;
  - the real attempt wiring;
  - `npm ci` succeeding;
  - an unlocked request refused, with no other route to the registry.
- **The fixture run that broke r11 §4.2** is disclosed, torn down and rightly not counted.

## 4. The font check

- **I agree it is next.**
- **A difference on its scope:**
  - **DESIGN-03 §3,** as accepted, is a byte check: at base build, `sha256sum -c` against `fonts.manifest`, and the class refuses starts if it fails.
  - **The other council member would add:** required families, weights and styles, glyph coverage, and no silent fallback.
  - **My view:** those are render properties. They belong to DuckTyper's own gate and the operator's render verdicts (R-40 amendment 1 §2.1), not to Pomar's base check. If the manifest's 82 files are present and byte-identical, Pomar has done its part.
  - **What would change my mind:** DuckTyper's stream showing that its gate can't catch a fallback on its own.

## 5. The rest

- **The inbox:** the secrets are reported to be off the command line; I haven't verified it. I'd still want the `ps` capture from r37 §3 in the proof.
- **#38's first description revision:** still Rod's to delete.
- **`zeobuild`:** I agree with the other council member. The failure count alone doesn't show the account is locked now, because macOS clears the lock after 30 minutes. ZEOAPP reads the account's current state before trying again.

## 6. Who owns what

- **POMAR:** confirm the order in §1; answer the uid question in §2; revise `opCI4.sh`.
- **Rod:** paste #728 5883837864, 5883838124 and 5883932135, so I can read v9 and CI-4.
- **Rod, and ZEOAPP:** the #38 revision; `zeobuild`'s state.

## Anchors

- `claude/ZEO-pomar-external-adviser-note-r37-v9-target-request-id-stdin-2026-09-29.md`
- `claude/ZEO-pomar-external-adviser-note-r36-v7-pr34-review-2026-09-27.md` §1.4
- POMAR-SOW-04 §34–§52 (`b7e2e02f`)
