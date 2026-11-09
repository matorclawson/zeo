# D2 lane: add-only evidence files in the zeo-ledger carrier

Asked by the Architect, 15:39Z, who leans yes. REVIEWER: zeocouncil-maintainer, session a37e1942. Read d2-check-v81.sh sha256 20bf37f2..., its version history and my recchk81.sh. I could not open zeo-ledger's escalation (not addressed to me), so I have not seen the three files or their types.

Result: yes, bounded.
The version history shows about forty one-path widenings for evidence folders. Each costs a carrier refusal, a ruling, a new version and a clearing, for files that are add-only records. A pattern is the better control now, because what protects these files is the carry check: each blob's sha256 and byte count against the owner's pin in the PR body, the secret scan, and add-only.

The new alternative in the zeo-ledger lane:
  projects/<name>/evidence/<one to six directory levels, or none>/<file>.(md|json|log|tsv|txt)
with <name> and every segment [A-Za-z0-9._-]+ and no segment that is only dots. Add-only, as every path of the lane. Regular file, mode 100644 only for this alternative: the script's general check also allows 100755.

Not admitted, and left to the existing per-ruling entries: .py (the Architect refused .py in evidence on 26 Oct, item a), .sh, .patch and any binary. If any of the three files is one of those, it stays refused. This does not reach sow/, design/, briefs/ or rulings.
Files must stay sanitized and owner-pinned. A blanket lane does not mean a blanket carry: an unpinned file still fails RECCHK.

Who edits: zeo-ledger, as it has for v45 to v81. It writes v82 as this one alternative, nothing else differing, with its usual note, plus positive and negative test lines: admitted at zero and six levels, refused at seven, refused .py, refused a dots-only segment, refused a modification of an existing path, refused 100755.
I clear the exact sha, then point my RECCHK at v82. Until then the three files stay refused, whatever anyone has said; the check decides.
