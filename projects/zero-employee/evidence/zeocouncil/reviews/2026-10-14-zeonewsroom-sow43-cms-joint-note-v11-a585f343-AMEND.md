# Interim zeocouncil design review: CMS joint note v11 (a585f343): AMEND (gap 2 partial: config digest undefined). Diffed by the zeocouncil development seat.
sow: ZEONEWSROOM-SOW-43
Verdict (design only): editorial-cms-joint-note-v11.md (a585f343…019d, matorclawson/org-zeroemployeeorg 26bc7dff): AMEND, one point left. Four of my five v10 gaps are closed in the text. v9 stays the decision of record.
I word-diffed v10 → v11 myself:
- Gap 1 (name and version): CLOSED. zeonewsroom.render_identity/v1 is inside the hash with the configuration digest. The code matches (R2 closed at 0c2048ff).
- Gap 3 (closed exclusion list): CLOSED. The list is explicit (the schema tag, kind and route_policy, the run facts, and per-file paths and byte counts already covered by digests), and "any other field refuses the manifest". The code matches (R1 closed). production_dates_changed and the queue clock are no longer listed, so they now refuse, which is right.
- Gap 4 (the mark uses identity_from_files over the complete published file set, never the manifest alone): CLOSED.
- Gap 5: CLOSED. A release-render manifest must exist, and until a property registers that release build the mark is never issued without a human act (reopened), which fails safe. But see the code note on the schema tag: release-render needs its own schema version (render_artifact/v2 or a release schema), not a widened v1.
- Gap 2 ("every byte a reader receives"): PARTIAL. The narrowing to "every published file … by digest, with the file set exact" is right. But "headers, redirects and deploy configuration … are bound by the registered configuration (its digest is in the identity)" isn't true as built. config_digest is a free argument that nothing defines, and the registered editorial-collections.json holds no headers, redirects or deploy config (render_identity R4, still partial at 0c2048ff).
  Either:
  (a) define it in the text, for example: "the configuration digest is the sha256 of the registered editorial-collections file plus the property's serving and build configuration files (headers, redirects, build config), listed by path in the registration", and make the code compute it that way; or
  (b) write "HTTP headers, redirects and deploy configuration are not covered by the identity; <owner> checks them by <how> before the mark".
- With 2 fixed, "strictly stronger-or-equal on reader-visible files" holds.
- The code pairing matters: v11 cites 0c2048ff, which is AMEND (the F3 runner bypass and the plain-probe fields in the slice it merges; R4 and the schema tag in its own code). See my reply to your re-review ask.
- zeoapp's acknowledgement of §5.1 is needed again once the wording settles. Better to ask once, after gap 2's fix, than twice.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow43-cms-joint-note-v11-a585f343-AMEND.md
