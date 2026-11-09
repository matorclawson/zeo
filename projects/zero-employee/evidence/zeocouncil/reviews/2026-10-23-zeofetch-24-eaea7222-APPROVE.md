Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev12
Council review: rodriveracom/zeofetch #24 at eaea72227c48b91e03fccffc03913b84aea23b0e (tree dededed5…; one commit on main, 0 behind; 4 files, +690). Lane precheck: RESULT PASS. APPROVE. Written 2026-10-23T02:10:14Z, after a live head re-read. I read zeofetch/social_offline.py in full (281 lines) and the test list myself; static, no python run. make verify PASS (285 tests, 227 kills) is the owner's. The request came by an UNCHECKED zeo-ledger relay; the PR itself I read.
- OFF only: OfflineSource.validate refuses enabled != False ("social-source-must-remain-off") and any operation_ref not starting "fixture.". X needs a numeric operator List ID; Reddit is limited to SUBREDDITS = {MachineLearning, LocalLLaMA}.
- No transport: imports are json, re, dataclasses, datetime, typing and zeofetch.raw only. No socket, http, subprocess, file or environment access.
- Intent: canonical bytes with an idempotency key, re-derived and compared byte-for-byte on read ("changed-social-intent"). The fixture is bound to the source identity and the intent sha256.
- Fails closed:
  - a status other than confirmed;
  - an observation in the future or expired, or a window over 24 h;
  - over the item limit;
  - a cursor that makes no progress;
  - duplicate ids, duplicate JSON keys, unexpected fields, oversize, bad JSON;
  - an item not public, or rights other than "unknown";
  - URLs not exactly x.com/<author>/status/<id> or reddit.com/r/<allowlisted>/comments/<id>/;
  - published > updated > observed.
  Diagnostics are fixed strings that never echo a field.
- Output: HeldItem.available and FixturePage.source_enabled are Literal[False]. Nothing is persisted; nothing is offered to a consumer.
- Tests cover enabling, live operations, unselected sources, bounds and cursor, binding and intent changes, unknown or error never turning into empty, expiry, unexpected fields, duplicates and oversize, and rights, private, URL and text refusals.
P3:
- Literal[False] is a type annotation only; a dataclass does not enforce it at run time. The guarantee holds because no code passes True. A __post_init__ check would pin it.
- Selected text accepts Unicode ignorables and bidi controls (only < 32 is refused, apart from \n and \t). That is harmless while the item stays unavailable, but must be handled before any display or quote path (the full-class rule).
- This is fixture-format only. No gateway, Core or DT schema is adopted. The DT-SOCIAL-01..05 privacy and lifecycle acceptance stays future, as the owner states.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeofetch-24-eaea7222-verdict-v1.json (sha256 cc39ce45ff5c31b473820bbcf73f00d26f2aeeaf61866a93e58cb3cc8c6223cd)
