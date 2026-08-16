---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 49
n: 54
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 53
status: RULING-REQUESTED
resolved_by: "ruling: RULING-266"
lifecycle: RECON
issue_first: true
requested_by: "operator's own choice of RULING-265 s8 candidate 1 -- charter
  the dict-item cluster (19 test findings/4 files, first surfaced in SOW-52)
  as its own round, and resolve RULING-264 s3's unresolved production-
  exclusion nuance rather than carrying it forward a second time."
standdown_cause: null
standdown_ground: null
next_three_acts: null
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 6a0ab3ac
done_when: |
  N/A -- lifecycle: RECON, status: RULING-REQUESTED. This SOW's own done_when
  is satisfied at filing: a verified, 100-percent-read site list for the
  dict-item cluster exists, the exact annotation is confirmed per site (not
  assumed uniform), the RULING-264 s3 production-exclusion nuance is resolved
  with an explicit reasoned verdict backed by reading the actual downstream
  consumers of the production dict, zero-regression risk is confirmed live by
  a full trial-and-revert pass on all 21 sites simultaneously, and an explicit
  charter recommendation is filed for Master. The eventual target (0 mypy
  errors, coverage floor held) belongs to quackverse-lint-mypy-backlog's own
  execution rounds, not to this recon.
restaufwand: |
  0 net code changes (recon-only -- every trial edit made during this session
  was reverted and independently confirmed byte-identical to HEAD via
  git status --short and git diff --stat, both empty, before filing; no
  branch, no worktree, no commits to quackverse beyond this SOW's own filing
  in org). quackverse itself still carries 227 mypy strict errors, unchanged
  by this session. If Master charters round 24 on the full 21-site dict-item
  scope (s7 below, both test and production), expected post-fix count is
  205 (227 minus 22 -- 21 chartered dict-item findings plus 1 incidental
  var-annotated clearance on the same statement as one of the chartered
  sites, confirmed live by a combined trial-and-revert pass covering all 5
  files at once, exact reconciliation in s6). If chartered test-file-only
  (19 findings, excluding the 2 production sites), expected post-fix count
  is 207 (227 minus 20 -- 19 dict-item plus the same 1 incidental
  var-annotated clearance, which lives in the test file regardless of the
  production-site decision). Zero new production exclusions surface in this
  recon beyond the 2 already named in SOW-52 (google/config.py:236,237) --
  this recon's own job was to resolve, not expand, that boundary question.
ledger:
  - claim: ground-truth-reverified-live-not-trusted-from-ruling-text
    state: FINDING
    commit: 6a0ab3ac
    gate: "git fetch origin; git rev-parse HEAD vs origin/main (exact
      equality, not just ancestor-of, both directions); fresh make lint /
      make typecheck / make test-fast / make test (coverage), all four,
      before any analysis; ps aux and git status --short in both org and
      quackverse repos checked first for sibling-seat safety"
    check: "ps aux: 4 concurrent zeo-master processes confirmed running,
      none touching this worktree. org git status --short: sibling-seat
      uncommitted STATE.md/stream-index.md present -- filenames only, never
      read for content, never staged, never touched. quackverse git
      status --short: clean, no sibling-seat files present this session.
      git fetch origin: no drift. git rev-parse HEAD and origin/main both
      resolve to 6a0ab3ac175bc792e027cb5efa9a935124ea6ccc, exact match both
      directions (git merge-base --is-ancestor confirmed both HEAD->
      origin/main and origin/main->HEAD), zero divergence -- byte-identical
      to RULING-265's cited landing commit (not the pre-round-23 750aa65a
      SOW-52 measured against -- main has moved since, exactly as RULING-265
      s8.2 anticipated and instructed the next session to re-check). Fresh
      make lint: GREEN, 0 errors. Fresh make typecheck: 227 errors in 75
      files -- byte-identical to RULING-265's cited post-round-23 numbers,
      confirming zero drift on typecheck despite the commit move (round 23's
      own merge is the only change between 750aa65a and 6a0ab3ac, already
      accounted for in RULING-265's own count). Fresh make test-fast: 1978
      passed / 4 skipped / 0 failed -- byte-identical. Fresh make test
      (coverage): 90.07 percent, required floor reached -- byte-identical.
      All four gates confirmed live before any pattern analysis began."
  - claim: dict-item-cluster-count-and-site-list-reverified-fresh-unchanged-since-sow52
    state: FINDING
    commit: 6a0ab3ac
    gate: "regex extraction of every [dict-item]-coded error: line from the
      fresh 227-error make typecheck log; byte-for-byte comparison of the
      resulting site list (file, line, message) against SOW-52 s5's own
      cited 21-site list"
    check: "21 total [dict-item] sites in the fresh log, identical file set,
      identical line numbers, identical messages to SOW-52's own citation --
      zero drift despite round 23 touching two adjacent test files
      (test_artifacts.py, test_integration.py) in the interim; those files
      do not overlap this cluster's 4 in-scope files or its 1 production
      file. Breakdown unchanged: google/mail/mocks.py 5 (121x2, 122x2, 214),
      test_config/test_loader.py 6 (78, 79, 84, 85, 94, 95),
      google/config.py 2 (236, 237, PRODUCTION), test_integrations/google/
      test_config_provider.py 6 (66, 98, 150, 327, 362, 363),
      test_integrations/llms/test_config_provider.py 2 (50, 51). 19 test +
      2 production = 21, matching SOW-52 exactly, byte-for-byte."
  - claim: root-cause-confirmed-uniform-at-100-percent-read-two-shape-variants-not-one
    state: FINDING
    commit: 6a0ab3ac
    gate: "full source-context read (function body, class definition, any
      downstream consumer in the same file) of every one of the 21 sites,
      not sampled -- specifically checking whether SOW-52's single-root-
      cause claim (a dict literal's own first-key-inferred type flagging a
      later, differently-typed key in the SAME literal) holds at 100 percent
      or whether some sites are a different shape wearing the same mypy code"
    check: "SOW-52's root cause is confirmed but under-described: two
      variant SHAPES of the same underlying mechanism (mypy inferring a
      dict-typed local's type from its FIRST bound value and refusing a
      later incompatible value), not always a single literal's own later
      key. Shape A -- within-literal (the shape SOW-52's own prose
      describes): a single dict literal whose LATER key has a different
      value type than its earlier key(s), flagged on the literal's own
      line. Confirmed at google/config.py:236-237 (defaults = {...} inside
      the mail elif-branch, flagged against the type mypy inferred from the
      EARLIER drive if-branch's own defaults = {...} at line 228 -- these
      are TWO SEPARATE branches of an if/elif assigning the SAME variable
      name, not literally one literal, but mypy narrows defaults to the
      first-encountered branch's inferred type and checks the second branch
      against it, functionally identical to the within-literal shape).
      Shape B -- cross-statement variable reuse: a bare local variable name
      (base, override, config, config_data, valid_config) is REASSIGNED with
      a differently-shaped literal at a LATER statement in the same function
      body, and mypy narrows the variable to the type inferred at its FIRST
      assignment in that scope, flagging the later reassignment's
      incompatible literal. Confirmed at test_loader.py (base/override
      reused 3x each across lines 72/78/84/94, first assignment at 72/73
      types base:dict[str,int], override:dict[str,int]), test_config_
      provider.py google (config_data reused 5x across lines 48-116, first
      assignment infers dict[str,dict[str,str]]; valid_config reused 2x
      across lines 127/147; config reused across test_google_drive_config's
      2 blocks and test_google_mail_config's 2 blocks separately), test_
      config_provider.py llms (config_data reused 2x across lines 36/49).
      One further sub-variant inside mocks.py: self.list_messages (an
      INSTANCE ATTRIBUTE, not a bare local) is typed via a TypeVar-bearing
      constructor parameter (list[dict[str, T]] | None) with T unbound in
      this non-generic subclass context, so the default-value literal
      (lines 120-123) is checked against dict[str, T] and plain str values
      fail to unify with the unresolved T -- same underlying first-bind-
      wins mechanism, wrapped in generic machinery. And response (a bare
      local, mocks.py:212/214) is Shape B's if/else-branch twin of the
      config.py defaults if/elif case -- first branch (212) sets the
      inferred type, second branch (214) is checked against it. All 21
      sites resolve to the SAME underlying mypy mechanism (first-bound-wins
      narrowing of a name without an explicit annotation) even though the
      surface shape varies -- SOW-52's 'one root cause' claim holds at the
      mechanism level, refined here to name the two shapes explicitly so a
      future reader does not assume literal-textual uniformity that is not
      actually there."
  - claim: fix-idiom-confirmed-per-site-not-blanket-first-occurrence-annotation-required-not-flagged-line
    state: FINDING
    commit: 6a0ab3ac
    gate: "live trial-and-revert of the exact annotation at each of the 5
      files (production + 4 test files), confirmed via fresh make typecheck
      after each trial and a clean git status --short/git diff --stat after
      each revert; annotation placed first at the MYPY-FLAGGED line as a
      naive first attempt, corrected once a mismatch was found"
    check: "CRITICAL correction to the naive idiom: for every Shape B (cross-
      statement variable reuse) site, the annotation must be placed at the
      variable's FIRST assignment in the function, not at the specific line
      mypy flags. Confirmed the hard way at test_config_provider.py (google):
      annotating the SECOND valid_config assignment (originally line 148)
      produced a NEW error not in the baseline -- 'Name \"valid_config\"
      already defined on line 128 [no-redef]' -- because mypy treats an
      annotated reassignment of an already-bound name as an attempted
      redefinition. Moving the identical annotation to the FIRST valid_config
      assignment (line 128) cleared the flagged site cleanly with zero
      collateral. This is the single most important operational detail for
      whichever session executes this charter: per-site annotation placement
      must be verified against the variable's OWN first bind in its
      enclosing function, not assumed to go on the mypy-cited line.
      Confirmed exact annotation per site, all verified live: (1)
      google/config.py:228 (drive if-branch's defaults = {...}, the FIRST
      branch textually) needs
      'defaults: dict[str, str | bool | int | list[str] | None] = {...}' --
      a precise union covering both branches' actual value shapes (str,
      bool, None from drive; list[str], int, str from mail), NOT Any,
      confirmed by reading GoogleDriveConfig/GoogleMailConfig's own Pydantic
      field types (config.py:48-74) as the ground truth for what these
      values legitimately are. (2) test_loader.py:72-73 (base/override's
      FIRST assignment in test_deep_merge) needs 'base: dict[str, Any] = {...}'
      and 'override: dict[str, Any] = {...}' -- Any chosen deliberately over
      a narrower union because the 4 reassignments across the function
      genuinely vary in nested shape (int, nested dict[str,int], nested
      dict[str,dict[str,int]], str) with no single non-Any type capturing
      all four without a recursive JSON-like alias, and this is pure test
      fixture data with no downstream production consumer -- narrowing here
      would not catch a real bug, only add noise. (3) mocks.py:120 (self.
      list_messages, first and only relevant assignment) needs
      'self.list_messages: list[dict[str, Any]] = list_messages or [...]' --
      Any chosen because T is a free, per-call-unbound TypeVar in this
      context and the dict values here are plain str; a narrower dict[str,
      str] would be more precise but the class's own protocol-defined
      contract (GmailRequest[dict[str, object]] return types elsewhere in
      the same file) uses object/Any-family types throughout, so Any is
      consistent with the surrounding contract, not a downgrade from it.
      mocks.py:212 (response, first branch in list()) needs
      'response: dict[str, Any] = {...}' -- same reasoning, and this
      annotation INCIDENTALLY clears a second, differently-coded finding at
      the same line (s6 below). (4) test_config_provider.py google needs
      FOUR separate first-occurrence annotations: config_data:dict[str,Any]
      at its first assignment (line 48, originally), valid_config:dict[str,
      Any] at ITS first assignment (line 127, originally -- not the flagged
      line 150), and TWO separate config:dict[str,Any] annotations, one at
      the first line of test_google_drive_config's own config (each test
      function is its own scope, so config in test_google_drive_config and
      config in test_google_mail_config do NOT share a first-bind and each
      needs its own annotation at its OWN function's first assignment, not
      shared). (5) test_config_provider.py llms needs config_data:dict[str,
      Any] at its first assignment (line 36, originally). All 5 files'
      annotations use Any except google/config.py's production site, which
      uses a precise union -- narrower-than-Any was preferred everywhere a
      correct narrow type was derivable without a downstream consumer
      forcing an artificial recursive type; Any was used only for pure test
      fixture literals with no production consumer and genuinely
      heterogeneous nested shapes across reassignments."
  - claim: production-exclusion-nuance-resolved-not-carried-forward-verdict-a-safe-to-include
    state: FINDING
    commit: 6a0ab3ac
    gate: "full read of google/config.py's _add_service_specific_defaults
      method (lines 220-249) and its ONLY caller (_extract_config, line
      216), tracing the defaults variable and the config parameter it
      merges into through every downstream use in the same class -- to
      confirm or refute SOW-52's provisional exclusion and RULING-264 s3's
      instruction that whichever session next charters dict-item must
      resolve this explicitly, not defer it again"
    check: "VERDICT (a): the production-exclusion reasoning does NOT
      transfer to this idiom, and the 2 production sites (google/config.py:
      236,237) are SAFE to include in this round's charter. Reasoning,
      built from reading the actual code, not restated from general
      principles: (1) defaults is a purely LOCAL variable, scoped entirely
      to _add_service_specific_defaults's own function body -- it is never
      returned, never stored as an instance or class attribute, never
      passed to another function, never serialized. Its only use is the
      for key, value in defaults.items() loop at lines 247-249, which
      merges entries one at a time into config (line 220's own parameter,
      already typed dict[str, Any]). (2) config itself, and result_config
      in the caller (_extract_config, line 190), are BOTH already
      dict[str, Any] at their own declarations -- the type annotation this
      recon would add to defaults is strictly MORE precise than the Any
      it flows into, never less, so it cannot narrow anything downstream in
      a way that could mask a real value. (3) The actual runtime consumer
      of this data is validate_config (line 264), which does config_model
      (**config) -- a Pydantic model constructor call. Pydantic performs
      its OWN full runtime validation against GoogleDriveConfig/
      GoogleMailConfig's real field types (str, bool, list[str], int,
      confirmed by reading the model definitions at lines 21-74)
      independent of any static annotation anywhere upstream -- a static
      type hint on defaults cannot change what Pydantic accepts or rejects
      at runtime, cannot suppress a Pydantic ValidationError, and cannot
      change which keys or values reach the constructor call. (4) No
      TypedDict, dataclass, or manual (non-Pydantic) serialization touches
      defaults or config in this file -- confirmed by grep across the
      whole module, only the two BaseModel subclasses (GoogleDriveConfig,
      GoogleMailConfig) and the shared GoogleBaseConfig consume this data,
      and both go through Pydantic's own runtime type coercion/validation,
      not static-type-trust. (5) Directly verified live: adding the exact
      annotation and running make typecheck showed google/config.py:236,237
      clear with ZERO collateral effect anywhere in the 227-error surface
      (confirmed by a scoped mypy run AND the full make typecheck, both
      showing zero new findings). This is, if anything, a LOWER-risk
      production site than a typical assert-based exclusion would be: an
      assert changes control flow on a live production code path (can
      raise where it previously wouldn't); this annotation touches a value
      that already flows through an Any-typed boundary on both sides and is
      re-validated at runtime by Pydantic regardless of what mypy believes
      about it beforehand. RULING-264 s3's framing (an assert 'changes
      runtime behavior on failure') straightforwardly does not describe
      this fix at all -- there is no failure path being introduced, no
      control flow being altered, nothing that can raise that could not
      already raise. The standing 'production source, don't touch it'
      caution was built for a DIFFERENT risk (an inserted runtime check),
      and applying it here would be applying the letter of a rule to a
      case its own reasoning does not cover. Verdict (a), not (c): this is
      not a policy call because there is no genuine safety tradeoff for
      Master to weigh -- the nuance dissolves under direct inspection of
      this specific site's downstream consumers, which is exactly what
      RULING-264 s3 asked the next session to do rather than restate the
      question. If a FUTURE dict-item-shaped production site is found where
      the annotated dict DOES flow into a TypedDict, a manual isinstance/
      duck-typing check, or a non-Pydantic serialization path, that site
      would need its own fresh read -- this verdict is scoped to THIS site,
      confirmed by reading it, not asserted as a blanket rule for the
      idiom in general."
  - claim: combined-trial-all-21-sites-simultaneously-confirms-delta-and-zero-regression
    state: FINDING
    commit: 6a0ab3ac
    gate: "live application of all 5 files' annotations simultaneously (the
      full chartered scope, production included), fresh make typecheck,
      fresh make test-fast, fresh make lint, programmatic before/after diff
      keyed on (file, line, message) against the pre-fix 227-error log, then
      full revert and independent git status --short / git diff --stat
      confirmation of a byte-identical return to HEAD"
    check: "227 to 205 errors, exactly -22. Reconciliation: 28 raw-cleared
      lines, 6 raw-new lines. The 6 new lines are NOT regressions -- each is
      byte-identical in file, message, and code to a PRE-EXISTING out-of-
      scope finding (4x call-arg in test_config_provider.py google at lines
      338/374, 2x method-assign in test_config_provider.py llms at lines
      134/146), reappearing at exactly +1 line each (339/375, 135/147) due
      to this round's own 1-line 'from typing import Any' insertion above
      them in each file -- same reappearance-after-insertion pattern this
      chain has verified every round since round 20. The 28 cleared lines
      are: all 21 chartered dict-item findings (19 test + 2 production) at
      their EXACT original line numbers, plus ONE incidental clearance --
      mocks.py:212's 'Need type annotation for response [var-annotated]' --
      cleared as a side effect of the SAME annotation (response: dict[str,
      Any]) that clears the chartered mocks.py:214 dict-item finding, since
      both findings sit on the same variable's two branch-assignments and
      the annotation on the first branch satisfies both mypy complaints at
      once. 28 cleared - 6 shifted = 22 net, matching 227-205=22 exactly.
      make test-fast: 1978 passed / 4 skipped / 0 failed post-fix,
      byte-identical to the pre-fix baseline -- zero test behavior change,
      confirming the test-file annotations altered zero runtime semantics
      (expected, since annotations are erased at runtime; verified directly
      rather than merely asserted from that general fact). make lint: GREEN,
      0 errors post-fix. Full revert via restoring each file from its own
      pre-edit backup, confirmed via git status --short (empty) and git diff
      --stat (empty) -- byte-identical return to HEAD 6a0ab3ac, re-confirmed
      by a final fresh make typecheck showing 227/75 again after revert."
  - claim: no-regression-risk-narrowest-correct-type-preferred-over-any-where-derivable
    state: FINDING
    commit: 6a0ab3ac
    gate: "for every site, checked whether Any would mask a real bug that a
      narrower annotation would have caught, by reading what the site's
      value is actually used for downstream in the same file or its
      immediate caller"
    check: "No site found where the chosen annotation could mask a real
      bug. google/config.py's production site uses a PRECISE union (str |
      bool | int | list[str] | None) derived directly from the two Pydantic
      models' own field types, not Any -- the narrowest correct choice,
      confirmed against GoogleDriveConfig/GoogleMailConfig's real field
      declarations rather than guessed. All 4 test files use Any, chosen
      deliberately: every one of these sites is pure test fixture data
      (literal dicts constructed inline to exercise a function under test)
      with no downstream NON-TEST consumer whose contract a narrower type
      would protect -- the value's real shape-correctness is enforced by
      the test's own assertions immediately following construction (e.g.
      test_loader.py's assert merged == {...} checks, test_config_provider.
      py's assert config[...] == ... checks), not by mypy's static view of
      the literal. A narrower union type at each Shape-B first-assignment
      site would be technically derivable per-function but would need to
      cover 2-5 genuinely different nested shapes per variable (confirmed
      by re-reading each reassignment) and would produce a recursive,
      JSON-value-like type alias repeated across 4 files for zero real
      safety gain, since nothing downstream of these dicts in test code
      relies on mypy narrowing them -- Any is the correct choice here, not
      a corner cut. mocks.py's self.list_messages and response sites are
      the one borderline case: dict[str, str] would be marginally narrower
      than dict[str, Any] for the specific literals shown, but the
      surrounding file's own established convention (GmailRequest[dict[str,
      object]] return types throughout the same class family) already uses
      object/Any-breadth types for this exact kind of mock payload, so
      matching that convention was preferred over a locally-narrower type
      that would diverge from the file's own idiom."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 49 (n:54) — recon round 24: dict-item cluster, 21 findings/4 files (19 test + 2 production), production-exclusion nuance resolved (verdict: include)

**Created:** 2026-08-16 — **Status:** RULING-REQUESTED — **Lifecycle:** RECON — **Supersedes:** Rev 48 (n:53, round 23 landing)

## 0 — charter and scope

Spawned per the operator's own choice of RULING-265 §8 candidate 1: charter
the `dict-item` cluster (19 test findings/4 files, first surfaced in SOW-52
§5, held back from round 23 by RULING-264 §2/§3) as its own round, and this
time resolve RULING-264 §3's unresolved production-exclusion nuance
explicitly rather than carrying it forward a second time.

Recon only — no branch, no worktree, no commits to `quackverse`. Every trial
edit made during this session (five files, tested individually and then
combined) was reverted and independently confirmed byte-identical to `HEAD`
via `git status --short` / `git diff --stat`, both empty, before this SOW
was filed. Same discipline bar as SOW-48/50/52.

## 1 — ground truth, reverified live

Sibling-seat safety checked first: `ps aux` shows 4 concurrent `zeo-master`
processes running, none touching this worktree. `git status --short` in
`org`: sibling-seat uncommitted `STATE.md`/`stream-index.md` present —
filenames only, never touched. `git status --short` in `quackverse`: clean.

`git fetch origin`: no drift. `git rev-parse HEAD` and `git rev-parse
origin/main` both resolve to `6a0ab3ac175bc792e027cb5efa9a935124ea6ccc` —
**exact match**, both directions, zero divergence — this is round 23's own
merge commit (RULING-265's cited landing point), not the `750aa65a` SOW-52
measured against; main has moved since SOW-52, exactly as RULING-265 §8.2
instructed this session to check for, not assume. All four gates re-run
fresh:

| gate | result |
|---|---|
| `make lint` | GREEN, 0 errors |
| `make typecheck` | **227 errors / 75 files** |
| `make test-fast` | 1978 passed / 4 skipped / 0 failed |
| `make test` (coverage) | **90.07%**, floor reached |

Byte-identical to RULING-265's own live-measured post-round-23 numbers —
zero drift on the typecheck surface despite the commit having moved (round
23's merge is the only change between `750aa65a` and `6a0ab3ac`, already
folded into RULING-265's count).

## 2 — `dict-item` cluster reverified fresh: still 21 sites, zero drift since SOW-52

Regex-extracted every `[dict-item]`-coded line from the fresh 227-error log
and compared byte-for-byte against SOW-52 §5's own cited list. **Identical**
— same 21 sites, same files, same lines, same messages. Round 23 touched
`test_artifacts.py` and `test_integration.py`, neither of which overlaps
this cluster's 5 files (4 test + 1 production).

| file | in-scope count | scope |
|---|---|---|
| `quack-core/tests/test_integrations/google/mail/mocks.py` | 5 (lines 121×2, 122×2, 214) | test |
| `quack-core/tests/test_config/test_loader.py` | 6 (lines 78, 79, 84, 85, 94, 95) | test |
| `quack-core/tests/test_integrations/google/test_config_provider.py` | 6 (lines 66, 98, 150, 327, 362, 363) | test |
| `quack-core/tests/test_integrations/llms/test_config_provider.py` | 2 (lines 50, 51) | test |
| `quack-core/src/quack_core/integrations/google/config.py` | 2 (lines 236, 237) | **production** |

19 test + 2 production = 21, matching SOW-52 exactly.

## 3 — root cause: one mechanism, two surface shapes (refining SOW-52)

100% read of all 21 sites in full function/class context. SOW-52 called
this "one root cause" — confirmed true at the **mechanism** level (mypy
narrowing an unannotated name to the type inferred at its first binding,
then flagging a later, incompatible use of that same name), but the surface
shape splits into two variants worth naming explicitly so a future reader
does not assume literal-textual uniformity that isn't actually there:

**Shape A — within-branch/within-literal.** `google/config.py`'s `defaults`
variable is assigned in an `if self.service == "drive":` branch (line 228)
and, separately, in the `elif self.service == "mail":` branch (line 235) —
mypy narrows `defaults` to the type inferred from the **first** branch
(`dict[str, bool | str | None]`, from the `drive` branch's own literal) and
flags the `mail` branch's literal (`"gmail_labels": []` at 236, a
`list[Never]`; `"gmail_days_back": 7` at 237, an `int`) as incompatible with
that inferred type.

**Shape B — cross-statement variable reuse.** A bare local name (`base`,
`override`, `config`, `config_data`, `valid_config`) is **reassigned** with
a differently-shaped literal at a later statement in the same function body.
mypy narrows the name to the type inferred at its **first** assignment in
that scope and flags every later reassignment whose literal doesn't fit.
Confirmed at `test_loader.py` (`base`/`override` reused 3× each across
`test_deep_merge`), `test_config_provider.py` google (`config_data` reused
5×, `valid_config` reused 2×, `config` reused separately within each of
`test_google_drive_config` and `test_google_mail_config` — each function is
its own scope, no cross-function sharing), `test_config_provider.py` llms
(`config_data` reused 2×). A generic-machinery sub-variant of Shape B lives
in `mocks.py`: `self.list_messages` is an **instance attribute** typed via a
constructor parameter (`list[dict[str, T]] | None`) where `T` is a free,
per-call-unbound `TypeVar` in this non-generic subclass context, so the
default-value literal fails to unify with the unresolved `T` — same
first-bind-wins mechanism, wrapped in generics. `mocks.py`'s `response`
(lines 212/214) is Shape A's if/else twin of `config.py`'s `defaults`.

All 21 sites resolve to the same underlying mypy mechanism even though the
textual shape varies. `assert X is not None` (this chain's 23-round idiom)
does not apply to any of them — every site's problem is at a **write** site
(the name's own first binding), not an Optional **read** site.

## 4 — exact annotation confirmed per site, live, not assumed uniform

Trial-and-revert applied the fix at every site individually, then combined,
with a fresh `make typecheck` after each step and a confirmed empty
`git status --short`/`git diff --stat` after every revert.

**Critical operational finding, discovered the hard way**: for every Shape
B site, the annotation must go on the variable's **first** assignment in the
function, not the line mypy flags. Annotating the *second* `valid_config`
assignment in `test_config_provider.py` (google) produced a **new** error
absent from baseline — `Name "valid_config" already defined on line 128
[no-redef]` — because mypy treats an annotated reassignment of an
already-bound name as an attempted redefinition. Moving the identical
annotation to the *first* assignment cleared the site with zero collateral.
**Whichever session executes this charter must place every annotation at
each variable's own first bind in its enclosing function**, confirmed
per-site, not copied mechanically from the mypy-cited line.

| file | site(s) | annotation | placement | type chosen and why |
|---|---|---|---|---|
| `google/config.py` | 236, 237 | `defaults: dict[str, str \| bool \| int \| list[str] \| None]` | line 228 (drive branch, first textually) | **Precise union**, derived from `GoogleDriveConfig`/`GoogleMailConfig`'s own Pydantic field types (config.py:48-74) — narrower than `Any`, ground-truthed against the actual models, not guessed |
| `test_loader.py` | 78,79,84,85,94,95 | `base: dict[str, Any]`, `override: dict[str, Any]` | lines 72,73 (first assignment in `test_deep_merge`) | `Any` — 4 reassignments per variable genuinely vary in nested shape (int, `dict[str,int]`, `dict[str,dict[str,int]]`, str); no non-recursive narrower type covers all four; pure fixture data, no production consumer, correctness enforced by the test's own asserts, not by mypy |
| `mocks.py` | 121,122,214 | `self.list_messages: list[dict[str, Any]]`, `response: dict[str, Any]` | lines 120, 212 (each variable's own first bind) | `Any` — matches the file's own established convention (`GmailRequest[dict[str, object]]` return types throughout the same class family); a locally-narrower `dict[str,str]` would diverge from the file's own idiom for no safety gain |
| `test_config_provider.py` (google) | 66,98,150,327,362,363 | `config_data: dict[str, Any]` (line 48), `valid_config: dict[str, Any]` (line 127), `config: dict[str, Any]` (twice — once in `test_google_drive_config`'s own first line, once in `test_google_mail_config`'s own first line, NOT shared) | first assignment per name **per function** | `Any` — same fixture-data reasoning as `test_loader.py`; `config` in the two `test_google_*_config` functions are separate scopes and each needs its own annotation |
| `test_config_provider.py` (llms) | 50,51 | `config_data: dict[str, Any]` | line 36 (first assignment) | `Any` — same fixture-data reasoning |

## 5 — production-exclusion nuance: RESOLVED, verdict (a), include the 2 production sites

RULING-264 §3 named this explicitly and instructed whichever session next
charters `dict-item` to resolve it, not restate it. Resolved here by reading
`_add_service_specific_defaults` (google/config.py:220-249) and its only
caller, `_extract_config` (line 216), tracing `defaults` and `config`
through every downstream use in the file.

**Verdict: (a) — the production-exclusion reasoning does NOT transfer to
this idiom. The 2 production sites are safe to include.**

Reasoning, from the actual code, not general principle:

1. `defaults` is purely local to `_add_service_specific_defaults` — never
   returned, never stored as an attribute, never serialized. Its only use
   is the `for key, value in defaults.items()` loop (lines 247-249),
   merging entries one at a time into `config` — line 220's own parameter,
   **already typed `dict[str, Any]`**.
2. `config` (and `result_config` in the caller, line 190) are both already
   `dict[str, Any]`. The annotation this recon adds to `defaults` is
   strictly *more* precise than the `Any` it flows into — it cannot narrow
   anything downstream in a way that could mask a real value; it can only
   ever be a no-op past its own function scope.
3. The real runtime consumer is `validate_config` (line 264):
   `config_model(**config)` — a Pydantic constructor call. Pydantic
   performs its **own** full runtime validation against
   `GoogleDriveConfig`/`GoogleMailConfig`'s real field types, independent
   of any static annotation upstream. A static hint on `defaults` cannot
   change what Pydantic accepts or rejects, cannot suppress a
   `ValidationError`, cannot change which values reach the constructor.
4. No `TypedDict`, dataclass, or manual serialization touches this data —
   confirmed by reading the whole module. Only the two `BaseModel`
   subclasses consume it, both through Pydantic's own runtime coercion.
5. Verified live: the exact annotation clears `google/config.py:236,237`
   with **zero** collateral effect anywhere in the 227-error surface
   (confirmed by both a scoped run and the full `make typecheck`).

This is, if anything, a *lower*-risk production site than a typical
assert-based exclusion: an assert changes control flow on a live path (can
raise where it previously wouldn't); this annotation touches a value that
already flows through an `Any`-typed boundary on both sides and is
re-validated at runtime by Pydantic regardless of what mypy believed
beforehand. RULING-264 §3's own framing — "an assert changes runtime
behavior on failure" — does not describe this fix at all: there is no
failure path being introduced, nothing that can raise that could not
already raise.

This is verdict (a), not (c) — not a policy call for Master to weigh,
because there is no genuine safety tradeoff once this specific site's
downstream consumers are actually read. That is exactly what RULING-264 §3
asked the next session to do, instead of restating the question. A
**future** `dict-item`-shaped production site that flows into a `TypedDict`,
a manual `isinstance`/duck-typing check, or non-Pydantic serialization would
need its own fresh read — this verdict is scoped to this site, not asserted
as a blanket rule for the idiom in general.

## 6 — combined trial: 227 → 205, one incidental clearance, zero regressions

Applied all 5 files' annotations simultaneously (the full chartered scope,
production included), live:

- `make typecheck`: **227 → 205 errors** (−22), **75 → 73 files**.
- Reconciliation (programmatic diff, keyed on file/line/message): **28
  raw-cleared lines, 6 raw-new lines**. The 6 "new" lines are not
  regressions — each is byte-identical in file, message, and code to a
  pre-existing *out-of-scope* finding (4× `call-arg` in
  `test_config_provider.py` google at 338/374, 2× `method-assign` in
  `test_config_provider.py` llms at 134/146), reappearing at exactly +1 line
  from this round's own `from typing import Any` insertion above them — the
  same reappearance-after-insertion pattern this chain has verified every
  round since round 20.
- The 28 cleared lines: all **21** chartered `dict-item` findings at their
  original line numbers, plus **1 incidental clearance** —
  `mocks.py:212`'s `Need type annotation for "response" [var-annotated]` —
  cleared as a side effect of the same `response: dict[str, Any]` annotation
  that clears the chartered `mocks.py:214` finding (both findings sit on the
  same variable's two branch-assignments).
- 28 cleared − 6 shifted = 22 net. `227 − 22 = 205`, exact.
- `make test-fast`: 1978 passed / 4 skipped / 0 failed post-fix —
  byte-identical to baseline. `make lint`: GREEN post-fix.
- Full revert confirmed via `git status --short` (empty) and
  `git diff --stat` (empty) after restoring every file from its own
  pre-edit backup — byte-identical return to `HEAD 6a0ab3ac`, re-confirmed
  by a final fresh `make typecheck` showing `227/75` again.

**If Master charters test-file-only (excluding the 2 production sites)**:
expected delta is `227 → 207` (−20: 19 `dict-item` + the same incidental
`var-annotated` clearance, which lives entirely in the test file regardless
of the production decision).

## 7 — no-regression check: `Any` vs narrower type, chosen deliberately per site

No site found where the chosen annotation could mask a real bug. The one
production site uses a **precise union**, not `Any`, derived directly from
the two Pydantic models' real field types — the narrowest correct choice
available, ground-truthed against the actual models. All 4 test files use
`Any`, chosen because every site is pure fixture data with no downstream
non-test consumer whose contract a narrower type would protect — value
correctness there is enforced by the test's own assertions, not by mypy's
static view of the literal. A narrower union would be technically derivable
per Shape-B site but would need to cover 2-5 genuinely different nested
shapes per variable, producing a recursive JSON-value-like alias repeated
across files for zero real safety gain. `mocks.py`'s two sites are the one
borderline case — `dict[str, str]` would be marginally narrower — but
matching the file's own established `object`/`Any`-breadth convention
(`GmailRequest[dict[str, object]]` throughout the same class family) was
preferred over a locally-narrower type that would diverge from the file's
own idiom.

## 8 — sizing and risk summary

| scope | findings | files | fix idiom | risk |
|---|---|---|---|---|
| Full charter (test + production) | 21 | 5 | type annotation at first-bind, per-site placement verified | resolved safe — production site verified zero runtime-behavior change, verified live with zero collateral |
| Test-only charter | 19 | 4 | same | lowest — no production touched at all |

Both scopes are single-mechanism (§3), 100%-read, fix idiom confirmed
uniform in *kind* (annotate at first bind) though not in *exact type*
(precise union at the one production site, `Any` at all test sites, both
chosen deliberately per §7). Zero per-site design fork within either idiom
choice. Comparable in size to round 21 (14) plus round 22's Group C-scale
additions — a mid-sized round, first non-assert idiom this chain will ship
if chartered.

## 9 — recommendation to Master

**Charter `dict-item` as round 24, full scope, production included — 21
findings / 5 files**, per §5's resolved verdict (a). This is charter-ready
by the same bar every prior round has met: root cause confirmed by reading
actual source (§3), fix idiom confirmed and its critical placement subtlety
named explicitly (§4), the RULING-264 §3 nuance resolved with a reasoned,
code-grounded verdict rather than deferred a second time (§5), zero
regression risk confirmed live via a full combined trial-and-revert pass
covering all 5 files at once (§6), narrowest-correct-type discipline applied
and justified per site (§7).

Expected delta: **227 → 205** (−22: 21 chartered findings + 1 incidental
`var-annotated` clearance at `mocks.py:212`, confirmed live, not merely
predicted — see §6 for the full reconciliation). Coverage-neutral by
construction for the 4 test-file sites (test-file-only edits there); the
production site's own annotation is provably runtime-behavior-neutral per
§5, so coverage is expected to hold at 90.07% for the same reason it has
held every prior round — this should still be re-verified live post-fix,
not assumed, per this chain's own standing discipline.

**If Master prefers to hold the 2 production sites back despite §5's
verdict** (e.g., on a pure file-boundary policy preference independent of
the safety reasoning) — charter the 19 test findings alone. Expected delta:
**227 → 207** (−20). This recon's own reading is that §5's verdict leaves no
open safety question for this specific site, so a test-only charter would be
a policy choice, not a safety one — named here so Master can make that
choice explicitly if desired, rather than this recon silently assuming full
inclusion.

**Not recommending** any change beyond this cluster's own 21 (or 19) sites —
the 6 line-shifted `call-arg`/`method-assign` reappearances in §6 are
pre-existing, out-of-scope, unrelated to `dict-item`, and were already named
in SOW-52 §3/§7 as separate future candidates (a `test_http/test_auth.py`
`arg-type` sub-cluster, a `misc` Protocol-variance sub-cluster) — untouched
by this recon.

## 10 — discipline ledger

- No net code changes — every trial edit (5 files, individually and
  combined) reverted and confirmed byte-identical to `HEAD` via
  `git status --short`/`git diff --stat`, both empty, multiple times
  throughout this session, and once more immediately before filing.
- `git stash`: zero uses, not attempted — per RULING-258's standing hazard
  note; reverts used per-file backups in the scratch directory instead,
  pinned to the known pre-edit content, never `git stash`.
- Sibling-seat safety: `ps aux` checked first (4 concurrent `zeo-master`
  processes, none touching this worktree), `git status --short` checked in
  both repos before any action.
- All four gates re-run fresh, live, before any analysis — matched
  RULING-265's cited post-round-23 numbers exactly, confirmed
  `HEAD == origin/main` by exact equality both directions at the round-23
  landing commit `6a0ab3ac`, not the stale `750aa65a` SOW-52 measured
  against.
- Every one of the 21 sites read in full source context, not sampled — two
  surface shapes of one mechanism named explicitly (§3), refining rather
  than merely restating SOW-52's account.
- Fix idiom verified live per site via trial-and-revert, not assumed from
  general typing-idiom knowledge — the first-bind-placement subtlety (§4)
  was discovered through an actual mypy error, not anticipated in advance.
- The RULING-264 §3 nuance resolved with an explicit, code-grounded verdict
  (§5) — the instruction's own bar ("this round's own recon... must address
  this nuance explicitly") is met by reading the actual downstream
  consumers of the specific production dict, not by re-asserting the
  general principle SOW-52 already named.
- Combined-scope trial run live (§6), not just per-file — catching the one
  incidental clearance and confirming zero regressions across the full
  chartered surface at once, same discipline RULING-264 §0's lesson 3
  (adjacent-finding-on-the-same-variable check) calls for.
- Channel audit: all findings and the charter recommendation are filed in
  this SOW, not chat prose. No exceptions.

## 11 — resume pointer

This chain's recon job is done at this filing. `status: RULING-REQUESTED` —
Master to decide whether to charter round 24 on the full 21-site scope
(§9's own recommendation) or the 19-site test-only scope (§9's named
alternative). If chartered, a continuing session should: re-verify
`git rev-parse HEAD` vs `origin/main` fresh (main may have moved since this
filing), run all four gates fresh, create a fresh worktree/branch per this
chain's convention (a scratch worktree pinned to a known commit for any
before/after comparison, per RULING-258's standing `git stash` hazard note —
do not use `git stash`), then apply the annotations at the exact
first-bind placements named in §4 (re-verify each placement live before
committing, since this idiom's placement rule is easy to get wrong at the
naive mypy-cited line, as this recon discovered directly), then verify via
positive two-way diff per round 20-23's own precedent — the exact
reconciliation table in §6 is available as a direct reference for what the
diff should show.

— quackverse-lint-mypy-backlog, recon for round 24, 2026-08-16
