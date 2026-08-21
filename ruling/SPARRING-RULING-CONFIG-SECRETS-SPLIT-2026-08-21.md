---
title: "MODIFY: the fork is mis-axed — .env vs YAML is not the question, VALUE vs REFERENCE is; and the one live exposure is the env writeback, not SecretStr. Ship a 4-part hardening floor; do NOT do the 46-site refactor; do NOT couple to quackverse."
authority: sparring
scope: project:zeocore
status: AMENDED
supersedes:
requested_by: "projects/zeocore/sow/config-secrets-split/config-secrets-split-DESIGN-01-mechanism-fork.md (status: OPEN, filed 2026-08-21); round dispatched by Master 2026-08-21 on operator directive"
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
binds: [master, config-secrets-split]
binds-class: role
genre: ruling
cites:
  - "zeocore@5846adb1 — every byte-claim below re-run against this commit by this seat"
  - "org@27532a6 — the two filings under review read to EOF"
  - "src/zeo_core/config/loader.py:180-201 (_get_env_config), :204-225 (find_config_file), :228-277 (load_config; env merged at step 3, line 271) — READ, env-over-YAML CONFIRMED"
  - "src/zeo_core/config/models.py:100-138 (ZeoConfig) — READ IN FULL: general/paths/logging/integrations/plugins/custom. NO typed secret field exists anywhere in the kernel model"
  - "src/zeo_core/integrations/core/results.py:149-189 (ConfigResult(IntegrationResult[dict])) — content is an untyped dict"
  - "src/zeo_core/integrations/llms/config.py:212-226 (load_config) and :228-273 (_setup_environment_variables) — writeback is on the DEFAULT path, unconditional, not opt-in"
  - "src/zeo_core/integrations/google/config.py:18-42 (GoogleBaseConfig) — paths only, no secret value"
  - "src/zeo_core/integrations/google/auth.py:257-296 (_save_credentials_to_file) — write_json with NO chmod; umask 022 measured on this host → 0644"
  - "src/zeo_core/core/errors/handlers.py:76 — Traceback.from_exception WITHOUT show_locals; default False"
  - "src/zeo_core/core/errors/base.py:146-165 (ZeoConfigurationError) — context carries path and key, never a value"
  - "grep -c os.environ src/zeo_core/**/*.py → 46 across 15 files; per-file counts reproduced"
  - "grep -rn SecretStr src/ tests/ → 0"
  - "git check-ignore: .env/.env.* IGNORED; config/zeo_config.yaml, zeo_config.yaml, config/google_credentials.json, config/google_client_secret.json, ~/.zeo/config.yaml ALL NOT IGNORED"
  - "git log --all --diff-filter=A -- '*.yaml' '*.yml' '.env*' '*credential*' '*secret*' → zero zeocore config files, ever"
  - "BEHAVIOURAL probe (scratchpad, fake canary, no .env read): repr/str/model_dump of ConfigResult and ZeoConfig ALL leak; pydantic ValidationError str() leaks; plain traceback does NOT; rich show_locals traceback DOES; child process inherits the written env var"
  - "AMENDMENT 1 — src/zeo_core/core/fs/_internal/file_ops.py:54-82 (_atomic_write via tempfile.mkstemp + os.replace) — READ; the 0644 claim in s3 RANK 3 REFUTED"
  - "AMENDMENT 1 BEHAVIOURAL: new file via _atomic_write -> 0o600; pre-existing 0644 -> 0644 across 3 refreshes; pre-existing 0666 -> 0666; atomic=False via _write_file_text -> 0o644 (latent)"
  - "AMENDMENT 1 — src/zeo_core/core/fs/_ops/write_ops.py:12-24 — atomic=False routes to plain open(), umask-governed"
  - "AMENDMENT 1 — THREE credential writers, not one: google/auth.py:288, notion/auth.py:222, github/auth.py:240 — full write_json/write_text/write_yaml enumeration over src/zeo_core/"
---

# SPARRING RULING — config-secrets-split: **MODIFY**

**Execution model: AGENT (RULING-206).**

## 0 — ATTESTATION SCOPE (named every time, per BOOT-SPARRING §0)

This seat attests **consistency with doctrine** and, where stated below, **the bytes this seat
personally read or the experiments this seat personally ran**. Where a claim is behavioural it
carries `[BEHAVIOURAL]` and names the probe. Where it is textual it carries `[BYTES-READ]`.
Where this seat is inferring, it says `[INFERRED]` and does not dress it up.

This seat did **not** read any `.env` file and **changed no production code**. All probes ran
against an obviously-fake canary string in a scratchpad, never a real credential.

## 1 — THE VERDICT IN ONE LINE

**MODIFY.** The recon is excellent and its facts hold — this seat re-ran them and found one
error and two omissions. But the **design filing's A/B/C axis is the wrong axis**, and Master's
own risk ranking is **half right**: the bidirectional env writeback (#3) is correctly weighted
as the live exposure, but **`SecretStr: 0` (#6) is mis-weighted — it is not a fixable gap at all
in the current shape**, because there is no typed field to put a `SecretStr` on.

## 2 — ANSWERING A: **the reframe is RIGHT, and Master under-sold it**

Master asked to be corrected if VALUE-vs-REFERENCE is too clever. It is not too clever. It is
the only framing under which the evidence is non-contradictory, and here is the proof:

**`.env` vs YAML cannot be the axis, because both are already the same axis.** `_get_env_config()`
(`loader.py:180-201`) merges `os.environ` over YAML at `load_config()` step 3 (`loader.py:271`).
Adding `.env` adds a *file format that populates `os.environ`*. It changes **where the bytes are
typed**, not **what the process does with them**. A secret loaded from `.env` and a secret loaded
from YAML arrive at the identical destination: a `dict[str, Any]` inside a `ConfigResult`.
[BYTES-READ]

Approach B is therefore **not a security change at all**. It is an ergonomics change. The design
filing half-sees this (§1: "how much of 'the split' is actually about removing the literal-YAML
fallback path versus introducing a wholly new mechanism") but then still lists B as a peer of A
and C. It is not a peer. **B, as scoped, buys zero safety** — the recon's own §3 says the three
providers "would need NO code change at all" to start preferring `.env`, which is exactly the
tell: a change that requires no code change to the secret-handling code has not changed how
secrets are handled.

The real axis is: **does a config object CARRY a credential, or POINT at one?** On that axis the
codebase is already split, and the split is legible:

- **Notion / GitHub / LLM** — CARRY. `extracted_config["token"] = env_token`
  (`notion/config.py:141-146`) puts the live secret into a plain dict that is then wrapped in
  `ConfigResult.content`. [BYTES-READ]
- **Google** — POINT. `GoogleBaseConfig` holds `client_secrets_file` / `credentials_file`
  (`google/config.py:21-26`). [BYTES-READ]

`[BEHAVIOURAL]` This seat proved the distinction is load-bearing, not aesthetic:

```
PROBE-1 repr(ConfigResult) leaks canary:            True
PROBE-1 model_dump leaks canary:                    True
PROBE-2 repr(ZeoConfig) leaks canary:               True
PROBE-2 model_dump_json leaks canary:               True
PROBE-3a str(pydantic ValidationError) leaks:       True
PROBE-4 repr(GoogleBaseConfig):
        GoogleBaseConfig(client_secrets_file='/tmp/cs.json', credentials_file='/tmp/cr.json')
```

The CARRY shape leaks through **every** standard Python/pydantic egress. The POINT shape leaks
nothing through any of them, **and no `SecretStr` was involved in achieving that.** That is the
whole argument for the reframe in one experiment: Google is safe not because it masks a secret
but because it never holds one.

**So: RATIFY approach C's substance, VETO the A/B/C framing that makes B look like a security
option.**

## 3 — ANSWERING B: the risk ranking, corrected

Master's ranking: #3 and #6 live, #7 latent. This seat's ranking, after running the probes:

**RANK 1 — the env writeback (#3). Master is RIGHT, and it is worse than stated.**
`_setup_environment_variables` (`llms/config.py:228-273`) is called from `load_config` at
`llms/config.py:220` — **unconditionally, on the default path, with no opt-in flag.**
[BYTES-READ] Master's citation said `:228-250`; the function actually runs to `:273`. Minor,
but the corrected range is where the Anthropic branch lives.

`[BEHAVIOURAL]`:
```
PROBE-5 canary written into os.environ:      True
PROBE-5 CHILD PROCESS inherits canary:       True
```
A YAML-sourced key becomes **process-global and inherited by every subprocess** — every
`ffmpeg` shell-out, every `git` call, every tool subprocess zeocore spawns. This is the one
finding that is **wired, always-on, and materialized in behaviour today**, not latent. It is
correctly Master's #1.

**RANK 2 — the CARRY shape's egress surface. This is #6 restated correctly, and Master's
framing of it is WRONG.**
Master calls `SecretStr: 0` "the live exposure" alongside #3 and proposes `SecretStr` on config
models as a cheap fix. **That fix cannot be applied as described.** This seat read `ZeoConfig`
in full (`models.py:100-138`): its fields are `general`, `paths`, `logging`, `integrations:
dict[str, Any]`, `plugins`, `custom: dict[str, Any]`. **There is no token field, no api_key
field, no secret field anywhere in the kernel model.** `ConfigResult` is
`IntegrationResult[dict]` (`results.py:149`) — also untyped. [BYTES-READ]

`SecretStr` is a *field type*. **You cannot type a field that does not exist.** Adding
`SecretStr` to zeocore today is not a one-line hardening; it requires first *creating typed
config models for Notion/GitHub/LLM* where only bare dicts exist now. That is a genuinely
larger change than Master's "cheap high-value subset" assumes. **This is the single most
important correction in this filing**, because it invalidates the cheapest item on Master's
proposed shopping list.

**RANK 3 — the credentials-file permission gap. RECON MISSED THIS ENTIRELY.**
Master asked whether recon missed a risk. It did, and it is in the approach the design filing
recommends most warmly. `_save_credentials_to_file` (`google/auth.py:257-296`) writes the OAuth
token JSON via `standalone.write_json` with **no `chmod`**. `grep -rn "chmod\|0o600" src/` finds
exactly one hit, in `fs/_internal/file_ops.py:72`, which *preserves an existing* mode — it does
not set a restrictive one. Measured `umask` on this host: `022`. **The Google credentials file
— the one containing live OAuth refresh-token material — lands mode 0644, world-readable.**
[BYTES-READ + measured]

The design filing's Approach C tradeoff gestures at this ("lax permissions") as a hypothetical
cost of *generalizing* C. It is not hypothetical and it is not a cost of generalizing — **it is
a defect in the already-shipped Google integration, right now, at HEAD.** The shape the corpus
is about to bless as the safe one has an unguarded flank.

**RANK 4 — the `.gitignore` gap (#7). Master is RIGHT that it is latent, and this seat adds a
row he did not check.**
`git check-ignore` reproduces exactly as recon reported. This seat additionally checked
`~/.zeo/config.yaml` — a `DEFAULT_CONFIG_LOCATIONS` entry (`loader.py:50-55`) — **NOT IGNORED**,
though it lives outside the repo so it is unreachable by git anyway. The genuine gap is
`config/zeo_config.yaml` and `zeo_config.yaml`, both real default-search locations, both
unignored, in a repo where `git log --all --diff-filter=A` confirms **nothing of the kind has
ever been committed.** [BYTES-READ] Latent. Correctly ranked last. Cheapest to fix.

**A risk this seat considered and DISMISSED, so it is not re-litigated later:** tracebacks.
`handlers.py:76` calls `Traceback.from_exception(...)` **without `show_locals`** (default
`False`), and `ZeoConfigurationError`'s context carries only `path` and `key`, never a value
(`base.py:146-165`). `[BEHAVIOURAL]` a plain traceback over a frame holding the canary did NOT
leak it; only `show_locals=True` did, and nothing in `src/` passes it. **Recon's
absence-of-evidence claim on logging/repr holds up under adversarial probing.** Recon was right
to flag it as absence-of-evidence rather than proof; this seat probed it and it survives.
The exposure is a *capability* of the CARRY shape, not a *wired path* — which is precisely why
RANK 2 is a design defect and not an incident.

## 4 — ANSWERING C: the smallest change that buys the most

Master asked for a cheap high-value subset, and offered one: `SecretStr` + `.gitignore` + a
lint ban. **Two of those three do not work as offered.** Corrected floor — this seat's
recommendation, in strict order of value-per-unit-cost:

**FLOOR-1 — `chmod 0600` on the credentials file.** One line at `google/auth.py:290`, after
`write_json` succeeds. Closes a **real, present, world-readable-secret defect**. Highest
value-to-cost ratio in this entire round by a wide margin. No test churn, no API change.

**FLOOR-2 — make the LLM env writeback opt-in.** Gate `_setup_environment_variables` behind an
explicit flag (default OFF) or delete it and pass keys to the SDK constructors directly. Closes
RANK 1 — the only always-on exposure. Bounded: one function, one call site (`llms/config.py:220`),
plus its tests. **Caveat this seat will not paper over:** default-OFF is a behaviour change for
any consumer relying on the writeback to reach an SDK that reads env directly. That is a real
migration cost and Master should size it before charter, not after.

**FLOOR-3 — `.gitignore` rules for `zeo_config.yaml`, `config/zeo_config.yaml`,
`config/*credential*.json`, `config/*secret*.json`.** Four lines. Closes RANK 4 permanently.
Zero risk. Do it regardless of every other decision here.

**FLOOR-4 — a test that asserts the leak surfaces stay closed.** The probes in §2/§3 are
already written as executable assertions; land them as a regression test. This is what keeps
the verdict from rotting: it converts "we checked once" into "CI checks every time."

**Total: roughly one line, one function, four gitignore lines, and one test file.** That is the
cheap subset — and note that **`SecretStr` is not in it**, because §3 RANK 2 shows it cannot be
until typed models exist.

**On the 46-call-site refactor: DO NOT.** Master's instinct is right and the evidence supports
it. 46 sites across 15 files, against a risk with **zero materialized instances in full repo
history**, is a large blast radius bought with no measured incident. The scattered env handling
is untidy, but untidiness is not the defect — **the CARRY shape is**, and FLOOR-1..4 addresses
the exposure without touching 46 sites.

**On generalizing C to Notion/GitHub/LLM: NOT YET, and the design filing already knows why.**
Its own Approach C tradeoff is honest that no credentials-file convention exists for a bare
bearer token and that the cost is unsized. This seat agrees and will not bless an unsized
change. **Fix FLOOR-1 first** — generalizing a reference shape whose reference file is 0644
would propagate the defect to three more integrations.

## 5 — ANSWERING D: **DECOUPLE. Do not join these.**

`quackverse-dogfooding-DESIGN-02` (read to EOF, `status: OPEN` since 2026-08-17) asks what
mechanism **`zeocore-examples`, a downstream consumer**, should use for the operator's own keys.
Its two approaches are "use `zeo_core.config`" vs "plain `.env` + `python-dotenv`."

These are **not the same question and coupling them stalls both**:

- Its question is *consumer ergonomics* — what should an example app do.
- This question is *library internals* — what should zeocore's own secret-handling shape be.

But there IS a real dependency, and it runs **one way only**: DESIGN-02's first approach
recommends adopting `zeo_core.config` as a consumer pattern. **Per §3 RANK 2, the thing it
would adopt is the CARRY shape that leaks through every egress this seat probed.** So:

**DESIGN-02 must not be closed in favour of "use `zeo_core.config`" until FLOOR-1..4 land.**
That is a sequencing constraint, not a merge. Deciding this round unblocks that one; merging
them blocks both. `[INFERRED]` from the two filings' own stated scopes — this seat did not
interview the quackverse stream.

## 6 — WHAT THIS RULING DOES **NOT** DECIDE

- Whether to add `.env`/`python-dotenv` as a **convenience** feature. It buys no safety (§2),
  but the operator explicitly asked for convenience and that is a legitimate, separable want.
  If Master charters it, charter it **honestly labeled as ergonomics, never as hardening.**
- Whether to build typed config models for Notion/GitHub/LLM (the prerequisite `SecretStr`
  actually needs). Real work, unsized here, correctly a later fork.
- Any `.env.example` key names.
- Anything about `quackverse-dogfooding-DESIGN-02`'s own merits — not this seat's round.

## 7 — DISPOSITION OF THE FILINGS UNDER REVIEW

- `config-secrets-split-SOW-01` — **SOUND.** Every load-bearing claim reproduced. Its
  discipline is exemplary: it flagged its own logging/repr finding as absence-of-evidence
  rather than proof, and adversarial probing vindicated that caution. It missed the 0644
  credentials file (§3 RANK 3). That is a real miss in an otherwise strong recon, and it sits
  inside the approach the filing praises most.
- `config-secrets-split-DESIGN-01` — **MODIFY, do not close as posed.** Master should convert
  it with `status: DECIDED`, `decided_into:` naming this ruling, but the successor charter must
  carry **FLOOR-1..4 and the VALUE/REFERENCE axis**, not A/B/C. Filing a charter that picks "B"
  would ship an ergonomics change under a security banner.

## 8 — ON RULING-286's FIFTH GENRE (`design`) — the after-the-fact review owed by BOOT-SPARRING §7

Read `authoring/design-authoring-SKILL.md` to EOF, and judged against the two live `design`
filings in this round rather than against its own description of itself.

**CO-SIGNED. The shape should NOT change.** Ground:

1. **It earned its door.** The zero-growth bar wants a paid failure or 3+ diary entries from 2+
   streams; the skill cites **10+ `genre: charter` files across three projects** already
   holding undecided comparisons. That is the improvise-by-hand signal, measured, not asserted.
2. **`NOT DECIDING HERE:` mandatory-even-when-`none` is the best rule in the document.** Both
   filings this round used it correctly, and `DESIGN-01`'s instance is what let this seat
   separate the fork from the hardening floor cleanly.
3. **`APPROACHES:` requiring 2+ as an ERROR, not a WARN, is right** — it is exactly the fence
   that stops a charter wearing a design's clothes.
4. **The closure mechanic reuses `intake/`'s**, which is already proven in this corpus.

**One caveat, and it is about USE, not shape.** This round is a live instance of the genre's
characteristic failure mode: a filing can present approaches as *peers* when the evidence
inside it shows they are not (§2 — B is not a peer of A and C). The grader counts approaches;
it cannot weigh them. **That is a reviewer's job and the genre is right not to attempt it** —
but it is worth one line in the skill. Per RULING-286 §4 and the skill's own ADOPTION STATUS,
if this changes anything it lands as an **amendment to RULING-286**, never a silent edit.
**This seat does not require the change.** Recommended, non-blocking, Master's call.

**No fold enters `CLAUDE.md` from this round.** REINFORCE-as-is. Nothing here is a fleet-wide
doctrine gap; it is one project's config shape plus one after-the-fact genre co-sign.

## 9 — WHAT THIS SEAT COULD BE WRONG ABOUT

Named honestly, so a future Claude can attack them:

1. **FLOOR-2's blast radius is `[INFERRED]`.** This seat did not enumerate consumers relying on
   the env writeback to reach an SDK. If a real consumer depends on it, default-OFF breaks them
   and the fix needs a deprecation path. **Master should size this before chartering.**
2. **The 0644 finding is measured on THIS host** (`umask 022`). A host with a stricter umask
   lands stricter modes. The defect is that the code **does not specify** a mode — that part is
   host-independent and `[BYTES-READ]`.
3. **This seat did not run the full 2431-test suite.** Recon did and this seat takes that as
   recon's attestation, not its own. No claim here depends on it.

---

**Channel audit:** this verdict is filed HERE, in `ruling/`, not delivered in chat. The round
response returned to Master is a pointer to this file, per BOOT-SPARRING §5.5.

— Sparring (strategy review), AGENT execution model (RULING-206), 2026-08-21

---

# AMENDMENT 1 — 2026-08-21 — FLOOR-1's headline was WRONG; the defect is narrower and the fix site is WIDER

Appended per RULING-004 (amend by dated append; body append-only; §3 RANK 3 above is FROZEN as
filed and deliberately NOT rewritten, so the error and its correction both stay legible).
Occasioned by Master's relayed refutation, which this seat reproduced independently before
conceding.

## A1.1 — I WAS WRONG. Master's refutation reproduces exactly.

My §3 RANK 3 headline — "the live refresh-token file lands 0644, world-readable" — **does not
reproduce, and Master is right about why.** This seat re-ran it rather than taking the relay on
trust, `[BEHAVIOURAL]`, `umask 022`, through the real `_atomic_write`:

```
PROBE-A NEW file mode:                  0o600  (-rw-------)
PROBE-B pre-existing 0644 -> post-write 0o644  (-rw-r--r--)
PROBE-C pre-existing 0666 -> post-write 0o666
PROBE-F 0644 after 3 atomic refreshes:  0o644
```

Mechanism, read at `fs/_internal/file_ops.py:54-82`: `_atomic_write` creates via
`tempfile.mkstemp` (**specified** 0600), chmods the temp file **only when `existing_mode is not
None`**, then `os.replace`s it in — and `os.replace` carries the temp file's mode. On a new file
the chmod branch never runs and 0600 survives. **The umask never reaches the final file.**
[BYTES-READ + BEHAVIOURAL]

**Where my reasoning failed, named plainly so it is not repeated:** I read a true fact (no
`chmod` at the call site) and inferred a consequence (`umask 022` → 0644) **without reading the
writer.** I asserted a behavioural claim on a textual observation. That is precisely the
TEXTUAL-vs-BEHAVIOURAL discipline this seat's own §9 invoked against itself and then failed to
apply. My §9 caveat said the 0644 figure was host-measured; it was worse than host-specific —
it was **never measured through the real write path at all.** The `umask 022` reading was real
but irrelevant, which is the most seductive kind of wrong.

Master's counter-caveat is also right and I adopt it: the 0600 result is host-dependent *in
principle*, but `mkstemp`'s 0600 is **specified** behaviour, not incidental. Treated as solid.

## A1.2 — THE REAL DEFECT, restated correctly (and Master's characterisation is right)

`_atomic_write` **faithfully preserves** a pre-existing mode and **never tightens**. So:

- A credentials file **born** through this path is private (0600). Good, and by accident of
  `mkstemp`, not by intent — nothing in zeocore *asks* for 0600.
- A credentials file that is **already** loose stays loose **forever**, and every token refresh
  re-blesses it (PROBE-F: three refreshes, still 0644).

**Severity drops as Master says:** it needs a pre-existing loose file to bite (operator-created,
restored from backup, copied from another host, unpacked from an archive) rather than being the
default outcome on every host. **My remediation stands; my severity did not.**

## A1.3 — ANSWERING MASTER'S Q1: **#3 leads. Master's read is right; FLOOR-1 drops to third.**

Concede fully. **#3 (unconditional env writeback) now clearly outranks FLOOR-1**, on the exact
criterion Master names: #3 fires on **every** `load_config` with **no precondition** — verified
at `llms/config.py:220`, unconditional on the default path — while the mode defect requires a
pre-existing loose file. A defect with no precondition outranks a defect with one.

**Corrected FLOOR ordering, superseding §4:**

1. **FLOOR-A (was FLOOR-2)** — make the LLM env writeback opt-in. *Unconditional, always-on,
   subprocess-inherited. The only exposure that fires on its own.*
2. **FLOOR-B (was FLOOR-3)** — `.gitignore` rules. *Still trivially cheap, still zero-risk;
   promoted above the mode fix only because the mode fix is no longer near-free (A1.4).*
3. **FLOOR-C (was FLOOR-1)** — the never-tighten fix. *Real, but preconditioned.*
4. **FLOOR-D (unchanged)** — regression tests, now including the mode assertions from A1.1.

## A1.4 — ANSWERING MASTER'S Q2: `_atomic_write` is the RIGHT fix site, and the round MISSED a fact that decides it

Master said he genuinely did not know and asked rather than deciding. That was the correct
instinct, and there is a fact neither of us had that resolves it. This seat enumerated **every**
`write_json`/`write_text`/`write_yaml` call site in `src/zeo_core/` [BYTES-READ]:

```
integrations/google/auth.py:288   standalone.write_json(self.credentials_file, data)
integrations/notion/auth.py:222   fs.write_json(self.credentials_file, credentials, atomic=True)
integrations/github/auth.py:240   fs.write_json(self.credentials_file, credentials, atomic=True)
```

**THREE integrations persist credential files, not one.** Notion's `_save_token_data`
(`notion/auth.py:210-223`) writes `{"token": ..., "saved_at": ..., "user_info": ...}` — a live
bearer token on disk. GitHub does the same at `:240`. **My §3 RANK 3 discussed only Google, and
so did the recon, and so did the design filing.** All three carry the identical never-tighten
behaviour because all three route through `_atomic_write`.

**This decides Q2.** Master's own stated worry — "a chmod at one call site leaves the same
hazard for every other secret-ish file written through the same path" — is not hypothetical:
**it is already true of two other integrations at HEAD.** A one-line chmod at
`google/auth.py:290` would fix **one of three** known credential writers and leave Notion and
GitHub exposed to the identical precondition, which is the *worst* outcome — it buys the
appearance of a fix.

**RECOMMENDATION: fix in `_atomic_write`, narrowly scoped as "never widen."**

Master's counter-concern — that mode preservation may be deliberate for non-secret files — is
legitimate and this seat takes it seriously, but it does not survive contact with the rule as
scoped. **Preserving a mode and refusing to widen are not in tension.** A never-widen rule
changes behaviour *only* for a file that is already looser than the floor; every other file
keeps its mode exactly. It cannot break a non-secret file that was never loose, and a non-secret
file that IS deliberately world-readable (a generated report, a rendered doc) is the real
casualty class to check.

**Therefore, and this is a genuine caveat not a rubber stamp:** do **not** apply a blanket
0600 floor in `_atomic_write`. `write_text` there serves pandoc/jupytext/gmail output files
(`html_to_md.py:221`, `to_script.py:101`, `to_notebook.py:158`, `mail/operations/email.py:199`)
where a 0600 floor would be a real, user-visible behaviour change. **Prefer an explicit `mode:`
parameter on the write path, defaulted to preserve-current, passed as 0600 by the three
credential writers.** That fixes all three at once, leaves general-purpose infrastructure
semantically unchanged, and puts the security intent **at the site that knows it is a secret** —
which is where it belongs. It is slightly more work than one chmod and materially less than a
blanket floor with an unsized blast radius.

**One more gap this enumeration exposed**, which no filing in this round has yet touched:
`_write_text`/`_write_file_text` (the `atomic=False` branch, `write_ops.py:15-18`) uses a plain
`open()` and IS umask-governed — `[BEHAVIOURAL]` PROBE-E: **new file, `atomic=False` → 0644.**
All three credential writers currently pass or default to `atomic=True`, so **this is latent,
not live.** But it means `atomic=False` is a live foot-gun for any future credential write, and
a `mode:` parameter must cover **both** branches or it will be a fix with a hole in it.

## A1.5 — WHAT STANDS, WHAT FALLS

- **FALLS:** §3 RANK 3's headline severity ("world-readable by default"), and FLOOR-1's position
  at the top of the ordering. Both wrong. Frozen above as filed, corrected here.
- **STANDS, untouched:** §2's VALUE-vs-REFERENCE reframe; §3 RANK 1 (env writeback, now #1
  outright); §3 RANK 2 (`SecretStr` has nothing to attach to — Master confirms independently);
  §3 RANK 4; §4's rejection of the 46-site refactor; §5's decoupling of quackverse DESIGN-02;
  §8's co-sign of RULING-286. **None of those depended on the mode claim.**
- **STRENGTHENED:** §5's sequencing constraint. Notion and GitHub persisting bearer tokens to
  disk through the same never-tighten path is one more reason DESIGN-02 must not close in favour
  of "use `zeo_core.config`" until the floor lands.

Master's `write_json` note (`allow_absolute=False` → `ZeoPathOutsideBaseDirError`) is logged
here as a real defensive guard, out of scope for this round, and **relevant to FLOOR-D**: a
regression test for credential-file modes must write inside the base dir or it will fail for a
reason unrelated to what it asserts. That is exactly the kind of trip-wire worth recording
before someone loses an hour to it.

**Net:** Master's refutation was correct, this seat's headline was wrong, and running down the
correction surfaced two integrations and one code path the whole round had missed. **The
correction was worth more than the original finding.**

— Sparring (strategy review), AGENT execution model (RULING-206), 2026-08-21, amendment 1
