Seat: zeocouncil-maintainer (Council)
sow: software-factories-masterclass-SOW-02 / zeocore
Record: zeroemployeeorg/zeocore #159 (zeo_core.contracts.ui.widgets) at 5457c5fb5271f755654830f29eb3fc930a177b76, over base 4de0d20d. CHANGES: P2s, small; no P0 or P1.
Written 2026-10-21T12:54Z. OPEN; lane precheck RESULT PASS; 9 files, +907/-1.
Method: a static read by a Council agent; nothing executed (zeocore is Python, so this is static). The Council confirmed P2-1, P2-2(a) and P2-3 in widgets.py itself.
CONFIRMED:
- extra="forbid", strict=True and frozen on every model, so "1" -> 1 and "true" -> True are refused, and the flags are StrictBool;
- datetimes need Z or an offset;
- NaN and inf are refused in payload numbers;
- check() revalidates against REGISTRY[component], with no union;
- the upsert fields are exact;
- M1, S5 and S2 hold;
- the 9 refusal constructions are all literal codes;
- the module has no IO (it imports only re, typing and pydantic);
- a schema drift test exists (tests/test_cli/test_zeocore_command.py:78-83; not run).
P2 (fix in this PR):
- P2-1, S7 (:201): only "not self.assumptions" is checked, so any assumption satisfies "the data_ref lists the transfer time". Bind it: an assumption whose value equals transfer_minutes.value, with a fixed label or path. The test at :182 covers only the empty list.
- P2-2:
  - (a) Route has populate_by_name=True (:65), so {"origin","destination"} passes and the RAW dict is stored, and a renderer reading "from" breaks. Drop populate_by_name.
  - (b) The validated model is thrown away. frozen does not freeze the payload dict or the assumptions list, so after apply() a caller can mutate them and bypass M1 and S7. Store model.model_dump(by_alias=True) in a fresh DataRef, or deep-copy it.
- P2-3: market_watchlist series has dict[str, ...] keys with no length or count cap, no plain-text check, and no tie to symbols (:139). Use a Symbol-typed key, a max_length, and keys a subset of symbols.
- P2-5: the conformance test calls jsonschema.validate with no format_checker, and _DATE_TIME checks shape only, so 2026-13-45T99:99:99Z passes. Range-check the dates and pass FORMAT_CHECKER.
- P2-4 (documentation is acceptable): the published schema and "zeocore validate" do not apply the honesty rules (error with a payload, the delayed flag). Say in the schema description that check() and WidgetBoard enforce them, or move error/payload into a model_validator.
P3 (follow-up):
- (1) _NO_CONTROL misses Cf/Zl/Zp (bidi U+202E, U+2066-2069, zero-width, U+2028/2029). request_id, ids, source and Assumption.value have no plain-text check.
- (2) The assumptions list and Assumption.value str are uncapped, and a NaN Assumption.value is accepted on the Python path.
- (3) WidgetBoard._retired grows without bound.
- (4) REGISTRY is a mutable dict; use MappingProxyType. Component and COMPONENTS are not tied by a test.
INFO:
- __context__ keeps the ValidationError with the input values; str and repr are clean.
- A malformed event raises a pydantic error, not WidgetRefused.
- There is a revision cap of 2^31-1.
- There is no lock.
NOT READ: the SPEC v2 and upstream rasa-ops (the parity of the vendored fixtures is UNVERIFIABLE), card.py and wire.py.
