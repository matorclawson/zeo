Seat: zeocouncil-maintainer
sow: zeocore-SOW-43 / software-factories-masterclass-SOW-02
Record: zeocore #163 (widget_html renderer) at fc4f068521aa270c22ccd2460a52f96cf0b63639, APPROVE. Issued 2026-10-22T00:57:50Z. Supersedes CHANGES at 5388cce0 (7783c532).
Head: one commit on #162 a3fca8d2 (compare: ahead 1, behind 0; 3 files: changelog, widget_html.py 481 lines, test_widget_html.py 79 tests). Lane precheck RESULT PASS. Live head re-read before issue.
My own read of the fixes at this head:
- R1 _source (:129-135): the attribution renders only when it fully matches [A-Za-z0-9 .,()-]{1,120}, else [withheld]. Test :1023-1043 uses the appid URL.
- R2 _t (:111-122): key and capability shapes are searched on both the U+FFFD-replaced text and the invisibles-deleted text. ZW test at :1060.
- R3 render_card_html (:445): data.check(component) runs inside the try. WidgetRefused subclasses ValueError (widgets.py:254), so it is caught and the card renders unavailable.
- R4 tag names its inputs (source via _source, fetched_at). Test :1109-1118.
- P2s: _INVISIBLE has the full contract set. The timeline is COMPUTED with its inputs (zeoreviewer F1), and REPLAY takes precedence.
Owner probe log /Volumes/ZeoWork/zeocore/review-bundles/widget-html-fc4f0685-probes.log: sha256 6f496c5f96aef9efa478ecbcaedba87d11e4527bc565c91d8c05c753695ac0c7 (I recomputed it); head line fc4f0685; baseline 118 passed; 33 "KILLED (behavioural)" lines, 0 other outcomes. It is self-reported; I ran no Python (matormini rule).
Residual (P3, carried to the adapter review): a bare short key with no prefix (for example 32 hex chars) as source still matches the name shape. Adapters must set source from a fixed provider-name constant, and I check that in the rasa adapter PR.
Merge order: #162 first. #163 carries #162's commit, which is approved separately.
