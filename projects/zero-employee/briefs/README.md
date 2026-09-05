# briefs/ — Principal documents for zero-employee

Revision: 2026-09-05 · Adds collision-safe document identity after the two-file prefix-92 incident.

Owner: Principal (zero-employee). Convention: `roles/SEAT-DOCUMENT-HOMES.md`.
Execution briefs, decision packets, acceptance rationales. Working documents —
no envelope in files; decisions extracted from them travel as enveloped durable
messages that cite the brief. Binds nobody by itself.

Numeric filename prefixes are navigation, not identity. Cite a full path and digest, or a durable
document ID assigned by a later disposition. Bare “Brief N” references are invalid when a prefix
is shared. The reconciled historical collision and its canonical identities are recorded in
`95-principal-brief-number-collision-census-and-ci-review-gate-disposition-2026-09-05.md`.

Before pushing, run:

```bash
python3 tools/brief-registry/install_hooks.py .
git config --get core.hooksPath  # must print .githooks
```

The installer refuses to activate over an unresolved collision. A tracked hook that is not
selected by `core.hooksPath` is present but inert.
