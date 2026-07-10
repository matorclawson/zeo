# fs Refactor Intent — Chad Interviews & Master Rulings (Rev 1)

Created: 2026-07-09 · Last-updated: 2026-07-09 · Status: ACTIVE
Role: evidence base + banked rulings for the core/fs completion (Track A).
Answers: quackresearch/Questions-for-Chad-fs-Refactor-Intent.md
Informs: quackresearch/quack_core-fs-Vision-Invariants-Brief.md · quackverse/SOW-TrackA-core-fs-completion-Rev2.md

## Provenance (read first)
Nine independent reconstructions of the December core/fs refactor intent, gathered by operator interview on 2026-07-09. EVERY respondent stated they had no original PR notes or December working memory, and reconstructed intent from visible code signals. Their convergence is evidence that the design is legible in the code — NOT proof of a remembered plan. Governing rule (CLAUDE.md section 6): the rulings below are what Stream A executes, but LIVE BYTES remain the verdict. If a grepped result type or function contradicts a ruling here, the bytes win and A escalates to Master. The nine raw transcripts are preserved verbatim in the APPENDIX at the foot of this document.

## Consolidated findings (by interview section)

Section A — result-shape migration
| Q | Consensus across 9 | Confidence | Ruling |
|---|---|---|---|
| A1 ok+inline for all *Result? | Yes, `ok` canonical everywhere; but "inline" = a NAMED domain field, NOT flatten-to-bare and NOT a `.data` bag | High ~85-90%, unanimous on the nuance | R-1 |
| A2 retire .success? | Fully retired from models; temporary deprecation alias allowed only during migration | High ~85-90% | R-1 |
| A3 _normalize_fs_result shim? | Temporary bridge — delete forward; "v3.0" meaning unknown/irrelevant | Very high ~95% | R-1/R-3 |

Section B — layer boundary
| B4 layers finished? | `_internal` is the settled foundation; `_ops`+service+callers are the unfinished cut | High ~80-85% | directive |
| B5 _ops still presenting? | Probably yes in places — push exception-catching UP to service | Medium ~70% | directive |
| B6 _internal raises/bare? | Yes, no Result objects below service; predicates (exists()->bool) and batch ops may legitimately return values | High ~90% | directive (note predicate exception) |

Section C — sandbox
| C7 resolve-before-check deliberate? | Yes — security invariant; preserve resolve-then-check | High ~90% (one said 100%) | R-2 |
| C8 multiple allowed-roots? | The sanctioned evolution; NOT allow_absolute | Medium ~70-75% | R-2 |
| C9 per-instance base_dir? | Intended | High ~85-90% | R-2 |

Section D — public contract
| D10 service surface final? | Mostly; minor naming cleanup possible; document as the contract | Med-high ~80% | directive |
| D11 narrowed __all__ intentional? | Yes, final — fix callers, never re-widen | Very high ~90-95% | matches fs brief |
| D12 where does normalization live? | A public normalize module (import explicitly), NOT the service facade | High ~85-90% | directive |

Section E — landmines
| E13 fs/utils re-export | keep temporarily (bridge) | High | R-3 |
| E13 paths/_internal/context.py stub | keep temporarily | Med-high | R-3 |
| E13 expand_user_vars alias | keep temporarily, remove later | High | R-3 |
| E13 _normalize_fs_result | DELETE | Very high | R-3 |
| E13 _is_file_locked -> False | UNCERTAIN: deliberate-conservative OR unfinished stub | Low ~50% | R-3 (ASK MASTER) |
| E14 hidden invariants | _internal raises; service never raises; resolve-before-check; no global fs state; don't over-normalize | High | matches fs brief |

Section F — testing
| F15 doctrine | two layers: `_internal` real-fs/tmp_path unit tests; service contract tests (never raises / maps every exception); test_contract_never_raises.py is THE acceptance test | High ~85-95% | folded |
| F15 ever green? | Unknown — architecture existed, migration incomplete | Low ~30-50% | aspirational; A makes it real |
| F16 production detects tests? | NEVER; inspect.stack()/"pytest" in sys.modules forbidden | Very high ~95-100%, unanimous | matches hygiene-check |

## The three banked rulings (what Stream A executes)

MASTER RULING R-1 — result contract.
`ok` is the canonical success field on EVERY *Result; delete `.success` from the models (a temporary deprecation property is allowed DURING migration only, never in the final contract). Delete the generic `.data` wrapper everywhere. Each domain result exposes ONE named, typed payload field directly — confirmed targets: FileInfoResult(exists/is_file/is_dir/size), ReadResult(content), WriteResult(bytes_written), FindResult(matches), BoolResult(value), DataResult(value — the one genuinely-opaque payload keeps `value`), PathResult(path). "Inline" means a named domain field, NOT a `.data` envelope and NOT forced-flattening. Stream A greps each *Result's LIVE shape and moves it to this contract; if any type contradicts this rule on the bytes, escalate rather than force it.

MASTER RULING R-2 — sandbox.
Resolve-then-check is a security invariant: resolved = path.resolve(); accept iff resolved.is_relative_to(root.resolve()) for ANY allowed root, deny otherwise. base_dir/roots are PER-INSTANCE (constructor-injected). The model is an allowed-roots LIST (repo base + one designated external root), never allow_absolute=True as the escape. Confirms the fs brief's allowed-roots direction.

MASTER RULING R-3 — landmines & cleanup.
Keep temporarily (bridges, remove after callers migrate): fs/utils re-export, paths/_internal/context.py stub, expand_user_vars alias. Delete forward: _normalize_fs_result shim. ASK MASTER before touching: _is_file_locked returning False — the ONE genuinely-uncertain item (~50% split between deliberate-conservative and unfinished stub); check callers first (Chesterton's fence), and if unused, flag to Master rather than deleting silently. Preserve the E14 invariants and F15/F16 testing doctrine (already in the fs brief + hygiene-check).

## How Stream A uses this
R-1/R-2/R-3 CLOSE the Rev1 "ruling gate" — A does not pause to ask; it executes these and confirms against live bytes, escalating only on contradiction or on the one _is_file_locked call. Everything else in the fs Vision-Invariants Brief stands unchanged; this document resolves the open intent questions the brief flagged.

## APPENDIX — raw interview transcripts (nine independent reconstructions, verbatim)

