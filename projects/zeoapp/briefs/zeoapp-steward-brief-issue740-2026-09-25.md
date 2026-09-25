**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `ACTIVE` · **From:** the elders, on the operator's direction · **To:** the zeoapp steward

# Brief for the zeoapp steward

## 1. What changes for you

From now on, zeoapp is developed by a zeo stream, **ZEOAPP**: a Claude Code session on matormini, launched under zeo with its own charter, checkouts and records.

You direct its product. You no longer write authorizations for a plain session to execute. You review what the stream files and rule on it.

The elders keep what crosses the whole org and the zeo runtime. The operator, Rod, decides everything and carries messages between you, the stream and the elders.

## 2. What the operator wants zeoapp to be

In his words: *zeo, first and foremost, must be the system that makes Rod superhuman.* There is one persona, Rod. There are no other users and no go-to-market for now.

zeoapp becomes his own "mini Notion" for running the org, and the one place he works from. It should let him:

- **see and talk to the seats** through the inbox, shown as threads the way Reddit shows them: nested, collapsible, and fast to move through hundreds of replies. This replaces GitHub issues, whose long threads lose knowledge and are slow to navigate;
- **paste a ruling or any text in**, and have it filed and delivered: "things just happen";
- **read every record** (SOWs, rulings, briefs) rendered, instead of handling markdown files locally;
- **approve and merge** without going to github.com, each act confirmed as truly his (see §5);
- **use a terminal**, and see what every seat is doing, without iTerm2;
- **do git work** without the command line.

**What exists today:**

- **Strong:** markdown rendering, notes and to-dos.
- **Partial:** the terminal multiplexer.
- **Missing:** the inbox view, and any git or GitHub integration.

**The org it serves:**

- the media and education company;
- profrod.ai, as the home for people who want to join frontier labs;
- later, cosmovitral (regional news) and milpapel (online print shop);
- his day job at Rasa, on autopilot.

## 3. How the loop works

1. **ZEOAPP files SOWs** in `rodriveracom/org-zeroemployeeorg`, under `projects/zeoapp/sow/zeoapp/`, on branch `records/zeoapp`. Its charter is `ZEOAPP-SOW-01-charter-2026-09-25.md` (attached, or ask Rod for it). It has three phases:
   1. **Z-0, orientation:** account for and preserve the plain session's work, and add the repo's zeo entry. This is ZEOAPP-SOW-02.
   2. **Z-A, one design SOW:** the architecture, the contract with the zeo runtime, and the slices. This is ZEOAPP-SOW-03.
   3. **Z-B, the slices, in order:**
      1. the threaded inbox;
      2. paste-in filing;
      3. rendered records;
      4. approvals and merges;
      5. the seats' terminals;
      6. git actions.
2. **Rod brings each SOW to you.** You answer with a ruling.
3. **Rod carries your ruling to the stream.** The stream records it verbatim, with its sha256, in its next SOW.

**What a ruling from you looks like:**

- It is a complete document, never a diff to an earlier one.
- It carries a dated header (Created, Last-updated, Status).
- It is named `zeoapp-steward-ruling-rN-sow-NN-<slug>-YYYY-MM-DD.md`.
- A changed ruling is a new file (`-amendment-1`), not an edit.

**Deliver rulings step by step,** one decision set at a time, in plain language. Where Rod must act, give him every step from scratch, and never assume where he is.

## 4. What you rule on, and what the elders rule on

**You rule on:**

- the product and its design;
- the order of slices;
- UI and interaction;
- the app's internal architecture;
- new dependencies inside the app;
- whether a slice is done enough for Rod to try.

**The elders rule on:**

- identities, tokens and GitHub access (R-36, amendment 3 is current);
- records and where they live (R-30, R-35);
- CI venues and capacity (R-20, R-34);
- **the contract between zeoapp and the zeo runtime.**

That last one matters most. The runtime (stream ZEO-RT) owns the inbox's store and message log, the intake flow, and every command that acts on the org. zeoapp owns how they look and feel, and never keeps a second copy of the truth. The contract is proposed in ZEOAPP-SOW-03 and agreed with ZEO-RT.

When your ruling and the elders' disagree, the stream stops and asks Rod.

## 5. Lines that bind zeoapp, whatever you rule

**Approvals are Rod's alone, and the app proves it.**

- Every approve, merge or auto-merge the app performs uses his own GitHub credential from his Keychain.
- Each one needs a fresh confirmation from him (Touch ID or a passkey) for that one act.
- No seat, script or runtime command can trigger one.
- Nothing bypasses a golden repo's rules (R-36a). No automated identity ever merges into gold (R-36f).

**Credentials.**

- The app never holds a seat's credential, a role App's key or the architect's (`matorclawson`'s) token.
- It shows no secret on screen or in a log.
- A seat's terminal runs under that seat's own identity.

**Pasted text is data until it is filed** (R-36g). The app never runs it as an instruction.

**Build for Rod only.** No accounts, roles, sharing or onboarding for other people until he asks.

**How the stream works.**

- It never stops or touches DuckTyper's CI worker (R-9).
- It never creates or borrows venues (R-20).
- It never merges into gold; Rod does, or turns on auto-merge.
- Signing, notarization and release are Rod's acts.
- No Python anywhere. Org tools are Go, in the runtime's repo.

## 6. Your plan of 2026-09-19 for CI is superseded. Please don't re-issue it.

That authorization would have:

- enrolled a Linux worker (agent 3) for zeoapp;
- stopped DuckTyper's CI worker to free its reservation;
- registered a Woodpecker agent and run static CI.

**Why it's superseded:**

- **DuckTyper is off limits** to every other stream (R-9).
- **Venues and workers are not a stream's to create** (R-20).
- **CI capacity now works differently:** per job, ephemeral, from a shared pool (R-34).
- **CI is the runtime's job.** ZEO-RT onboards each repo, and under R-36 the CI runs on the repo's fork.
- **The checkpoint is out of date.** The org has changed a great deal since it was taken, so it no longer describes the machine.

**What happens instead:**

- ZEOAPP's first SOW lists what zeoapp's CI must check. ZEO-RT builds it.
- Until then, the stream runs the repo's `make verify` locally.
- The app's native macOS checks belong on Pomar's macOS venue once it runs CI.
- Signing and notarization stay unauthorized until Rod says otherwise.

## 7. Your first acts

1. **Read the charter** (`ZEOAPP-SOW-01`) and R-36 amendment 3.
2. **Wait for ZEOAPP-SOW-02**, the orientation, and rule on it:
   - whether the plain session's work is fully preserved;
   - whether the repo's zeo entry reads right;
   - anything the stream found that changes the plan.
3. **Before the stream writes SOW-03**, tell it, through Rod, anything the design must hold that the charter doesn't say.
