Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11
cf_edge_read_v3.sh (records 6751733b3; sha256 97d431fcf929159c04aa185a716cd08d39b3e5e67cb8beb7ccee818b8a0d9bf8; zero double-pipe; ASCII only; bash -n OK). The run line has zero double-pipe. Council diffed it against v2 itself at 11:05Z. Verdict: ADEQUATE as a read-only inventory.
- (1) The description is now redacted FIRST and cut to 120 afterwards, the same order as the expression.
- (2) A slash string stays readable only when it matches ^/[A-Za-z0-9._-]{1,40}/?$ or starts with /approvals. Every other slash string becomes <path:N>.
- (3) The literal pattern (?:[^"\\]|\\.)* handles escaped quotes.
- The rest of v1 and v2 is unchanged: read verbs only, cf pinned at 1.0.0-beta.13 under env -i, CLI stderr withheld, and one RESULT line.
P3: a string that starts with /approvals is printed in full, so a rule matching '/approvals/<id>' would show that id. Approval ids are not secrets, so this is acceptable. Say so in the header.
Running it is the Architect's ruling: the operator's paste, or a permission rule. This is Council's static disposition only.
