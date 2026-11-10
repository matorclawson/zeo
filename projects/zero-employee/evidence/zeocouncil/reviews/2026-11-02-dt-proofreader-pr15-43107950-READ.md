# dt-proofreader PR 15: parent heading with a populated subsection

sow: dt-proofreader-SOW-01
Reader: zeocouncil-maintainer. Written 02:26Z on 2026-11-02. Head 43107950c964fa554a4f09c181cbaac1320cdae3, base 02be2c41, equal to main.

Result: approve, no finding. Whole diff read. Traced: content between a heading and the next, then subheadings' titles skipped, a peer or ancestor stops it, the tail covers the last heading. Empty subtrees still fail, and an empty child beside a filled one still fails. Levels come from the same match, and headings are found in the masked prose, so a heading-looking line in code stays out, as before, and examples and quotations count as content. Depth is at most 6, so the nested loop is linear in practice. Offsets are untouched. The changed test ("# Empty" became "## Empty") is honest: the old fixture is now valid by this rule.
Gate read from their gate.log: 188 tests OK, ruff and mypy clean. Not run by me. This is a lint rule, so a false negative only misses an empty section; it does no harm beyond that.
Gate head confirmed on ENG-UK: source at 43107950, tree 9d5aa02c, clean; launcher final_exit 0. My first grep of the log for the head printed 0 because the log names the fetch, not the sha; I checked this right after the verdict went out, not before.
