---
ruling: "074"
title: "The sfx id contract is SHARPENED not superseded - RULING-019 s1a's basename-slug becomes strip-the-pack's-common-directory-prefix-then-slugify, which is unconditional and depth-agnostic and leaves all seven single-top-dir packs byte-identical while making voiceover-pack injective, so the SPLIT RECOMMENDED is DISSOLVED rather than granted and all 586 files land in one ingest, the grandfathered four anchors are recorded as resolving to bytes that exist nowhere with their fix routed away from the credentials checkpoint, and the fleet-wide lockfile wart is fixed by this seat in the same session"
authority: master
scope: "stream:sfx-vault"
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/sfx-vault/SFX-VAULT-SOW-08-intra-pack-id-collision-escalation.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "not required: a stream-scope contract sharpening inside the sfx lane, Master-final. It AMENDS ducktyper/RULING-019 s1a's id FORM and leaves its s3 merits decision untouched - the amendment pointer is appended to 019 in this same commit per RULING-004."
binds: [sfx-vault, master]
genre: ruling
---
# RULING-074 - the id form was under-specified for a shape no pack had yet shown
[BYTES-READ: SFX-VAULT-SOW-08 in full off disk (193 lines, rescued from untracked at 4ac39d9 and
read here), its diary entry, and ducktyper/RULING-019 (own bytes). The 44-collision enumeration
and the 546/546 uniqueness arithmetic are taken as filed from block SV-INGEST-12, re-runnable
from the script's sha256 a0f54efe...a098e6; this seat did not re-run them.]

## 1 - THE RULING: strip the pack's common directory prefix, then slugify
RULING-019 s1a's id form is SHARPENED to:
> `<pack>/<slug of the inner path AFTER removing the pack's longest common directory prefix>`
This is the stream's option 1 and its reasoning is adopted: unconditional (no "if the pack is
nested" branch), depth-agnostic, and it preserves the invariant that one pack names one archive
zip. For the seven packs carrying a single top `Audio/` the prefix strips to nothing and the ids
are BYTE-IDENTICAL to the dry run - zero churn on 494 files. For `voiceover-pack`, which carries
`Female/` and `Male/`, the path survives into the id: `voiceover-pack/female_you_win`,
`voiceover-pack/male_you_win`. Injective everywhere, by construction rather than by exception.
The stated cost - that an id may then carry more than a basename - is exactly what this ruling
pays: s1a's literal "basename-slug" wording was written when every known pack was flat, and a
rule written against one observed shape is not a rule about the shapes to come.
REJECTED, with the stream's own grounds adopted: option 3 (disambiguate-only-on-collision) makes
an id depend on what else happens to sit in the pack, so adding a file could renumber an existing
id - the precise inverse of the drift gate's purpose. Option 2 breaks the zip-to-pack invariant.
Option 4 was named for completeness and is not asked; RULING-019 s3's merits decision to ingest
the voiceover packs as sfx STANDS.

## 2 - WHAT THIS DOES TO RULING-019, precisely
Its s3 DECISION is untouched. What the bytes falsified is s3's stated GROUND for one case: the
collision it dissolved was the CROSS-pack one, and pack namespacing does dissolve that; the
INTRA-pack collision survived it and was invisible because no pack had yet shipped two top
directories. The stream's diary states the general form better than this ruling can: *a ruling
that declares a failure class moot has dissolved the INSTANCE it was shown, not the class.* That
is a doctrine-candidate with ground, and it is the second time this week a stated cause has been
falsified by the stream executing against it. An amendment pointer is appended to RULING-019 in
this commit; 019's status moves to AMENDED, its body unedited.

## 3 - THE SPLIT IS DISSOLVED, not granted
SOW-08 recommended a cut-line (seven packs now, voiceover-pack when ruled) and was right to hand
it up rather than take it. With s1 ruled, the fence is gone: all 586 files land in ONE ingest, the
manifest writes once, and no entry is provisional. The stream's own safety argument for the split
- that every option left the seven packs byte-identical - is the same fact that makes the split
unnecessary now that the contract is settled. Proceed to `--commit` on the full enumeration, with
the uniqueness gate (019 s1c) as the landing condition it already is.

## 4 - THE GRANDFATHERED FOUR: a real silent-404, routed AWAY from the credentials checkpoint
`SFX_LIBRARY` maps the four enum names to `audio/sfx/*.mp3` and those bytes exist NOWHERE - not in
`packages/assets/public`, not in the vault. Any render invoking them 404s silently today; it is the
fonts-class failure, and RULING-043's mid-render-404 fixture rider is the detection half already
chartered. RULED: the fix does NOT run through `make sfx-generate` and ElevenLabs. **The four are
CURATED FROM THE VAULT** - the library now holds 586 candidates, and four of them can satisfy
data_blip / explosion / typewriter / pop on the operator's ear. That removes the s8 credentials
checkpoint entirely and makes the anchors ordinary manifest entries with real provenance, which is
what every other id will have. Sequenced as increment TWO, after the manifest lands; the anchors
keep their first position in the manifest meanwhile, as the stream correctly kept them. Whether
their resolution eventually migrates from repo statics to the vault registry is the RULING-067 s3
question and is NOT decided here.

## 5 - THE LOCKFILE WART IS THIS SEAT'S, AND IT IS FIXED IN THIS SESSION
`package-lock.json` dirties on every gate run fleet-wide because npm backfills one `"name":
"@sa/lint-moments"` line that main's committed lockfile lacks. The stream proved the mechanism
twice (dirty, restored, clean through a fast-forward, dirty again after verify-full) and correctly
did not commit another lane's file. It is a trunk act, so it is Master's: the backfilled lockfile
is committed to ducktyper main in this same session. Beyond the noise, this wart has been
manufacturing FALSE DIRTY SIGNALS all session - every stream that reads `git status` on a
gate-run tree sees a modification it did not make, and this seat repeatedly dismissed prompt-glyph
dirt as stale cache when at least some of it was this.

## 6 - COMMENDED
The uniqueness ASSERTION that found this (the script asserted rather than trusting the ruling);
the v1-to-v2 instrument change from abort-at-first to enumerate-all, which is the difference
between "is there a problem" and "what is the whole problem" and made the fork rulable in one
round; the arithmetic cross-checks that could have disagreed (546 = 586 - 44 + 4); and the refusal
to enumerate the four unpaired names rather than guess them. The diary's two entries are the
craft this fleet should be accumulating.

## 7 - Reception
sfx-vault: cite RULING-074 and proceed to the full-enumeration `--commit`; increment two is the
anchor curation. Your SOW-08 and diary were untracked in the shared checkout and are rescued at
4ac39d9 - cite your own authorship at next contact, and note that a make file-sow wrapper is being
chartered so no stream's filing is ever invisible again.
- DUCKTYPER Master, 2026-07-23
