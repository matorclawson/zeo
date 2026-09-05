**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HANDOVER`

# Publisher-quality and technical-audit handover

## Outcome

Principal `sap1` completed the next bounded Sovereign Agent quality wave while
the Master and Sparring seats were paused. Two review candidates are open:

| Repository | PR | Exact head | Purpose |
| --- | --- | --- | --- |
| `profrodai/sovereign-agent` | #84 | `decff5e6150e01d001bcb28b4d20819e57b8e30a` | Close the two recorded implementation gaps and reconcile the executable manuscript |
| `rodriveracom/profrod-site` | #48 | `be78b75df996aa3b3db8ddc9b79cfba53c0ee539` | Make the exact-SHA book bridge read-only and give the rendered book a publication-grade surface |

Neither candidate is merged by this filing. The site projection is derived
from and stamped to the exact Sovereign Agent PR head above. Review and merge
Sovereign Agent first. A later Sovereign Agent head requires a fresh site
derivation and a new site exact-head review.

## Authority and workspace boundary

The Operator directed the Principal to execute Sovereign Agent work directly
during the org workflow pause and to preserve a complete record for the
returning Master and Sparring. Work used fresh isolated clones under
`/private/tmp/sap1-publisher-wave.lDNeXD`. The dirty shared org checkout was
not modified or cleaned. No release, merge, external publication, or resources
version change is authorized by this handover.

The governing publication topology remains RULING-418: the public
`sovereign-agent/book/` tree is the canonical executable manuscript;
profrod-site is a one-way, exact-commit projection and owns rendered metadata.

## Adversarial technical review

The starting hypothesis was that the manuscript and its instruments were
wrong until production bytes and behavioral tests proved otherwise. The
review descended through the coverage manifest, all 39 Mermaid sources, the
six advanced-mechanism modules, the reference store, the file boundary, and
the site derivation, score, diagram, asset, and build gates.

### Finding 1: the file boundary was not safe for simultaneous writers

`atomic_write` used a shared predictable temporary name and had no direct
behavioral proof. Two writers could address the same temporary file. PR #84
now allocates a unique sibling with `tempfile.mkstemp`, flushes and fsyncs the
file before `os.replace`, and unlinks the temporary path in `finally`.

`tests/test_files.py` proves three distinct properties rather than presence:

1. success atomically replaces the target and leaves no temporary file;
2. an injected replacement failure preserves the old target and cleans up;
3. two synchronized writers use distinct temporary paths and the final target
   is one complete payload, never torn bytes.

The implementation deliberately does not claim parent-directory fsync. That
crash-durability boundary remains named in Chapter 1 and in the PR scope.

### Finding 2: sale authorization ignored promised inventory

The coverage manifest truthfully recorded that Chapter 9 taught a
reservation-aware contract while production `record_sale` read only
`on_hand` and `reorder_point`. The production inventory schema already carried
`reserved`; the missing enforcement was therefore a dangerous dormant field,
not a manuscript-only flourish.

PR #84 moves the read, refusal, stock update, cash entry, signal, and event into
the existing SQLite immediate transaction and now:

- rejects zero and negative sale quantities before any write;
- computes `available = on_hand - reserved`;
- refuses a quantity greater than available stock;
- computes signal severity from `available_after`; and
- records `reserved` and `available_after` in the committed event payload.

Behavioral proofs cover a reservation refusal with no partial cash, signal, or
event writes; non-positive quantities; severity at the availability threshold;
and two separate database connections contesting the one unreserved unit, of
which exactly one succeeds.

This closes sale-time enforcement only. There is still no reservation create,
expire, allocate, release, or fulfill lifecycle, and sale price still arrives
from the caller rather than the catalog. Those are explicit future design
questions, not hidden claims.

### Finding 3: manuscript diagrams had drifted after the runtime correction

The hard-byte diagram audit found two stale causal claims after the inventory
fix:

- Chapter 9 still taught warning severity from raw `on_hand`; it now uses and
  explains `available_after <= reorder_point`, with the matching code trace.
- Chapter 10 still described its live threshold in raw on-hand terms; the
  diagram now names available inventory so a reservation cannot disappear
  between chapters.

The same pass added a fourth Chapter 2 diagram that exposes the digest
time-of-check/time-of-use attack as a sequence: snapshot, check, hostile state
change, digest mismatch, refusal. This makes the essential acceptance argument
visible instead of leaving it inside prose and test names.

Chapter 10's 359-word closing wall was reduced to a 161-word summary without
removing its invariants. This was a source edit, not a score-parser exception.
The final manifest has zero `known_gap` entries.

### Finding 4: a command named check rewrote the book

The previous profrod-site `check-book-ready` invoked the mutating sync path and
defaulted to a checkout under the user's home directory. The prior continuity
audit reproduced the failure: a stale local Sovereign Agent tree caused a
check to rewrite all generated chapters before reporting a score failure.

PR #48 separates the modes:

- `check-book-ready` compares the committed projection and score report in
  memory and performs no write;
- sync requires an explicit source repository and full 40-character SHA;
- check-only verifies the committed tree against the report; and
- a behavioral regression snapshots the tree before and after check mode.

An intentionally wrong SHA was refused during the final repin and changed no
bytes. The bridge was then rerun with the SHA read directly from Git.

### Finding 5: the diagram census produced a false green

The derived chapters now wrap each Mermaid fence in a deterministic captioned
directive. The existing diagram checker recognized only a bare directive,
reported zero diagrams, and exited successfully. This was a concrete false
green in the instrument governing the visual requirement.

PR #48 teaches the checker both valid directive forms, refuses any chapter
with zero recognized diagrams, and adds a unit test for bare and captioned
forms. The corrected gate finds and parses 39 diagrams across all 13 chapters.

### Finding 6: the derived reading surface looked like a generic article

The existing site already had a strong jacket, content collection, exact-SHA
bridge, scoring instrument, asset provenance registry, deterministic WebP
pipeline, and chapter renderer. The weakness was presentation consistency:
chapter titles repeated their number, figures had no captions, descriptions
could be cut after an unmatched quote, chapter openers shared no conceptual
visual, the jacket reused a generic reading photograph, and no book-specific
social card existed.

PR #48 preserves the site's established visual language and adds:

- clean derived titles with the chapter number rendered once;
- a deterministic caption on every diagram, derived from the nearest source
  heading;
- balanced, sentence-ending SEO descriptions;
- a chapter-specific illustrated opener using provenance-tracked WebP artwork
  already shipped by the site;
- graph-paper, paper-grain, spine, title-band, and field-note treatments that
  identify the surface as an executable textbook rather than an article;
- clearer sticky running furniture for chapter progress and navigation; and
- a deterministic 1200 by 630 `book.webp` social card generated by the site's
  canonical Python image pipeline.

The social-card preview was inspected for legibility and then removed; only
the canonical generated WebP is committed. A browser-level desktop and mobile
render remains an Operator-eyes checkpoint after a preview deployment. No
mechanical gate can honestly certify that the page looks gorgeous.

## Publication score after the wave

The exact derived collection at Sovereign Agent head
`decff5e6150e01d001bcb28b4d20819e57b8e30a` reports:

| Measure | Result |
| --- | --- |
| Chapters at target | 13 of 13 at 90 or above |
| Average | 96 |
| Minimum | 93 |
| Maximum | 99 |
| Mermaid figures | 39 parsed and 39 captioned |
| Executable source examples | 102 Python fences |
| Byte-matched outputs | 92 |
| Companion labs | 13, deterministic across two fresh runs |

The score is a revision-priority instrument. It is not a Manning or O'Reilly
acceptance certificate, a substitute for developmental editing, or evidence
of reader comprehension. A chapter can clear 90 and still need human work.

The remaining reported score opportunities are mostly voice-level signals,
including em-dash density and repeated model-associated phrases. They should
not be mass-rewritten to maximize a number. A human editor should adjudicate
them against cadence, precision, and authorial voice.

## Verification receipts

### Sovereign Agent PR #84

The full repository gate passed after the runtime and primary manuscript
changes:

- Ruff and mypy;
- 476 tests passed and 10 were deliberately deselected;
- clean archive onboarding: 463 passed, 5 Git-only skipped, 10 deselected;
- runtime dependency remains exactly `pydantic`;
- source budget: 35 of 40 modules, 7,207 of 7,250 nonblank lines, 7 of 30
  root exports;
- curriculum: 13 of 13 chapters;
- 102 executable snippets and 92 byte-matched outputs; and
- all 13 labs deterministic twice.

After the final book-only and changelog commits, the snippet and book-depth
gates passed again. The candidate's GitHub Actions exact-head gate is the final
remote acceptance instrument.

### profrod-site PR #48

`make verify` passed at the visual and instrument candidate before the final
source-SHA-only repin. It included the full Astro build, content and link
gates, tests, TypeScript and Astro checks, accessibility rules, asset and
social-card freshness, Mermaid parsing, discovery, client-boundary checks, and
JavaScript budgets. Existing deprecation hints remained warnings; the gate
reported zero type errors.

After the final repin:

- `make check-book-ready` passed, 13 of 13 at 90+;
- `make check-book-structure` passed, including all 39 diagrams;
- `make check-book-sync` matched a fresh derivation from the exact source head;
  and
- the worktree was clean.

## Related repository state

`profrodai/sovereign-agent-resources` main remains
`f2d02a375b12169a22738b98039eadf2795f33e0`. It already carries six advanced
offline examples and valid 1.3.0 release pins. No resource change is justified
until PR #84 merges and a later release is authorized; pointing examples at an
unmerged or unpublished version would make the catalog less reproducible.

profrod-site PR #45 remained open during this wave and changes only
`scripts/content-lint/sync-book.test.mjs`. PR #48 deliberately does not edit
that file. A reviewer must still recheck the live merge base before merging.

## Returning-seat review sequence

1. Fetch PR #84 and verify exact head
   `decff5e6150e01d001bcb28b4d20819e57b8e30a`.
2. Adversarially rerun the file-failure, concurrent-writer, reservation-refusal,
   and concurrent-buyer proofs. Inspect the event and signal arithmetic, not
   only test names.
3. Re-read Chapters 1, 2, 9, and 10 beside `files.py`, the store
   `record_sale`, and the cited tests. Withhold if any formula or sequence has
   drifted.
4. Only after accepting that source head, review profrod-site PR #48 at
   `be78b75df996aa3b3db8ddc9b79cfba53c0ee539` and confirm every derived
   `sourceSha` is the same full SHA.
5. Falsify check-only mode by hashing the derived tree before and after an
   intentionally failing check. Falsify the diagram census with a temporary
   captioned and missing-diagram fixture.
6. Inspect the deployed `/book`, Chapter 0, and Chapter 9 at desktop and mobile
   widths. Judge hierarchy, text measure, figure readability, artwork crop,
   sticky navigation, and social preview. This is a perceptual verdict, not a
   CLI checkbox.
7. Merge in source-then-projection order if both exact-head reviews pass.
8. Decide separately whether the runtime changes warrant 1.4.0. If authorized,
   run the established release packet, then update resources against immutable
   PyPI artifacts. Do not publish from this handover.

## Resting state

The implementation and site work are complete candidates and wait for review.
No hidden local edit is required to reproduce them. The next action is an
exact-head adversarial review plus the Operator's visual checkpoint, not more
unbounded prose expansion or score chasing.
