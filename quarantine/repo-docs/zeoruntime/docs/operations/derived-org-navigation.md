# Derived organisation navigation

`zeo org-tools navigation --org example --page page-1.json --page page-2.json`
reads explicitly supplied Recorder topology-input pages in cursor order and emits
one `zeo.navigation/v1` JSON bundle to stdout. The six `files` entries are README,
FOUNDING, SEATING, TOPOLOGY, GOVERNANCE and a referenced-rulings index. This command
does not write them or replace existing navigation. The live Recorder route is
not required or built by this increment.

Input follows recorder-intake DESIGN-19 at org-zeroemployeeorg commit
`4519ff2c08fdf2da715e59b961de1bf2aedfb70c`. The fictional regression fixture is
retained byte-for-byte under `internal/corpus/testdata/navigation`; its SHA256 is
`29cdfe304d73d3d193b65c8f44023ade5c6151072dde2e6509abe2de8b15fb20`.
Its wrapper is test metadata: supply its `response` object to the command, not
the fixture wrapper itself.

Limits are 16 pages, 1 MiB per page, 200 rows per page, 8 KiB per row, 64 relations
per row and 200 entries per coverage list. Output must be below 32 MiB. The
command refuses oversize, ambiguous, malformed or mixed-snapshot input before
emitting a bundle. Each page must carry the same organisation, snapshot commit,
snapshot generation and grants generation. Supply pages from one ordered walk;
offline files cannot prove the server's cursor-to-page linkage.

A short page with a cursor is unfinished. An exhausted walk without final
coverage is incomplete. Exact totals and truncation are retained; this command
does not fetch the separate coverage continuation route. Provider completeness
is downgraded for missing/conflicting local charter targets. Typed part-of edges
only allow stream → project → org, so a cyclic edge cannot pass validation.
Superseded and conflicting charters never appear as current topology nodes.

All six views disclose the snapshot, grants generation, incompleteness and
supplied record provenance. Labels and facts are escaped display text, never
identifiers or Markdown instructions. Operator identity and imported authorship
are not inferred as seats. Ruling targets are displayed as references; the page
does not contain a full ruling catalogue or independently verified adoption,
signatures or remote record bytes. `complete` describes reported documentary
coverage only. It grants no operational lease, binding or runtime admission.
