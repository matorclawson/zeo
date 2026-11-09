Seat: zeocouncil-maintainer
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeocore #163 (widget_html renderer) at 5388cce0c162803befee4d12b09285bb8af72163, CHANGES. Issued 2026-10-22T00:48:47Z.
Read: src/zeo_core/adapters/widget_html.py (428 lines) and tests/test_adapters/test_widget_html.py at 5388cce0, by a static review agent (nothing executed) plus my own reading of widget_html.py and the contract widgets.py at the same head. Successor dff89fb3 was NOT on GitHub at issue time (HTTP 404); not read.
Plan: 2026-10-22-masterclass-cards-mustnot-probe-plan-v2.md; label ruling 9dc5ee68.

PASS: M5 escaping (every value through html.escape quote=True or float; constant STYLE; no href/src/url()); M4 (CSP default-src 'none', no script/link/import); freshness exactly one line per card, none on REPLAY; live+delayed renders only DELAYED (:184-190).

REQUIRED before approval:
R1 (P1, M3) source echoes a schemeless URL with its key. DataRef.source is free text (widgets.py:257, 1-120 chars). _CAPABILITY needs "://", and _KEY_SHAPE has no appid/key= rule and needs 40+ chars for a bare value. Input: source="api.openweathermap.org/data/2.5/forecast?appid=0123456789abcdef0123456789abcdef" renders whole via _provenance (:160). Fix: render source only when it is a plain provider name (letters, digits, space, . - ( ) ; no / ? = & @ : %), else [withheld]; test with this input and a mutant.
R2 (P1, M3) _t replaces invisibles with U+FFFD BEFORE the key search (:106-107), so a zero-width char splits a key below every shape. Input: source="sk-<U+200B>proj-CANARY0123456789abcdefghij" renders "sk-<U+FFFD>proj-CANARY..." (8-char canary pieces leak). Fix: search keys on the text with invisibles DELETED as well as on the original; any hit withholds. Test and mutant.
R3 (P1-lite, M1/M2') render_card_html never calls DataRef.check (:381-399). A CardState built directly (not through WidgetBoard) with a market ref whose delayed disagrees with the payload, or a timeline without its transfer-time assumption, renders as valid. Fix: card.data_ref.check(component) inside the try; WidgetRefused -> unavailable. Test each refused case.
R4 (plan M2' mutant) the required mutant "COMPUTED without its inputs named" is not in the probe log, and "COMPUTED FROM LIVE POSITION" names no input shown on the card. Fix: the tag names the inputs on the card (live position, the source and its fetched time); a test asserts them; the mutant that drops them is killed.

P2 (fix if cheap, else after class): _INVISIBLE lacks U+110BD U+110CD U+13430-1343F U+1BCA0-1BCA3 U+1D173-1D17A that the contract refuses; _reason passes hex/uuid ids and hostnames (only "_" excluded); CSP img-src data: is unneeded; mutant diffs are not in the log (name each mutant's line).
Moot after rebase on #162 a3fca8d2: daily_reference without quote_date or with delayed (now refused by the contract). Covered by dff89fb3 per owner: NUM-01 six-decimal rounding.
Not verified: no run; the owner's probe log is self-reported (head line matches 5388cce0).
