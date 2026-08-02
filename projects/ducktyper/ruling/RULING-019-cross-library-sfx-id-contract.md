---
ruling: "019"
title: "The cross-library sfx id contract - mechanical pack-namespaced ids index every entry, curation authors the meaning-token where the mechanical id is unusable as vocabulary, one name per sound at all times, the music manifest is the shipped precedent - qualifies 008 A1 Fork 1 beyond Kenney, reverses nothing"
authority: master
scope: org
status: AMENDED
supersedes:
requested_by: ducktyper/sow/sfx-vault/SFX-VAULT-SOW-01-recon-and-design.md, ducktyper/sow/sfx-vault/SFX-VAULT-SOW-02-id-collision-escalation.md, ducktyper/sow/sfx-vault/SFX-VAULT-SOW-03-cross-library-id-contract.md
created: 2026-07-18
updated: 2026-07-18
landing_commit: self
binds: [all-streams, sfx-vault]
genre: ruling
---
# RULING-019 - the id is a cross-library contract, ruled on the measured bytes
[BYTES-READ: SFX-VAULT-SOW-03 to EOF (192 lines) incl its eight FINDING checks; RULING-008
incl Amendment 1 to EOF (104 lines), both this session. The id-length table, the 818-sum
count, the filelist URL column, and the 0xF9 encoding facts are the stream's fingerprint-
gated recon and are taken as ground.]
**0 - THE CLAIMED TENSION, DISSOLVED ON THE BYTES.** SOW-03 read A1 Fork 1 and the music
precedent as disagreeing. They do not, read closely: Fork 1 REJECTED an id-to-id renaming
map - one sound, two NAMEABLE names. The music shape (authored id + file location) is one
name plus a storage address; a path is a location, not a name, exactly as SOW-03's own lean
argued. The rejection STANDS and does not reach the music shape. What Sonniss's bytes DO
falsify is Fork 1's unstated premise that a derived id is readable - true at Kenney's median
26 chars, false at Sonniss's median 96 / max 185. This ruling qualifies that generalization;
it reverses no landed decision, and 008's Forks 2 and 3, F1/F2/F3, the grandfathered four,
and the jingles routing all stand byte-unchanged.
**1 - THE CONTRACT.** The manifest id is a sound's ONE name at any moment; `file` is where
its bytes live. (a) At INGEST every entry receives the MECHANICAL id `<pack-or-group>/
<basename-slug>` - Fork 1's rule, extended to every library as the INDEX identity.
(b) At PROMOTION (`curated: true`) the id must serve as authoring vocabulary: where the
mechanical id already does (Kenney), it stays - Fork 1 unchanged; where it cannot (Sonniss),
curation AUTHORS a slugified meaning-token that REPLACES the mechanical id in that entry at
the moment of promotion, music-manifest pattern. Nothing references an uncurated id (the
fail-closed enum generates from curated entries only, F3), so the replacement happens before
the name is load-bearing - one name per sound at all times, never two.
(c) UNIQUENESS is enforced by a manifest lint in the gate (id-unique across the whole file),
alongside F3's enum drift check. Collision-proof by GATE for the curated set, by construction
for the mechanical set.
**2 - FORK 2 DECIDES THE MANIFEST-SCOPE SUB-FORK.** SOW-03 offered curated-only-manifest vs
mechanical-ids-until-curation and left the choice here. Curated-only would reverse 008 A1
Fork 2 (one manifest, the flag IS the promotion mechanism) and F2's index-first design - the
manifest with curated:false entries IS the searchable index. So: ONE manifest, all 1195
entries, mechanical ids until promotion. The Sonniss 609 index from the ONE bundle-wide
filelist (the stream's F2 finding), tags from UCS where present (328/609), sourceUrl from
the filelist URL column for Sonniss and honestly absent for Kenney.
**3 - VOICEOVER PACKS: INGEST AS SFX, ruled on merits with the convenience motive dead.**
The Female/Male collision that forced SOW-02's routing lean is MOOT under pack namespacing -
voiceover-pack-fighter/choose_your_character collides with nothing. On merits: these are
static per-moment audio assets authored by name, which is precisely sfx usage; the voice
lane (RULING-011) is the CAST/TTS lane - generated speech, voiceIds, auditions. A canned
announcer clip is not cast speech. They ingest as sfx under their pack namespace.
**4 - ENCODING, BINDING ON THE INGEST.** Raw byte 0xF9 lives in shipped filenames and
neither locale renders it safely (C substitutes and cannot extract; UTF-8 silently skips in
text tools - measured cost 24 files). The ingest reads RAW FILENAME BYTES (python zipfile),
slugifies from those bytes with a declared source encoding, and never trusts a locale-
rendered name for extraction. Analysis scripts run LC_ALL=C. This is 008 F2's slugify
mandate made mechanical against the measured hazard.
**5 - CORPUS FACT CORRECTED.** F3's "the uncurated thousands remain searchable library"
overstates by roughly an order of magnitude: the corpus is 1195 sounds (Kenney 586 +
Sonniss 609; 22G is ~36MB/file of multichannel masters, not count). The DECISION F3 rests
on is unaffected; the fact is corrected here so no future stream sizes work against it.
**6 - CLOSURE.** SOW-01 was answered by 008 Amendment 1 (whose requested_by predates the
exact-path rule); SOW-02's fork is subsumed by this ruling per SOW-03's own supersession.
Both are named in requested_by so the board closes what the chain settled - the RULING-018
closure shape. SOW-02's findings stand as byte facts; only its framing was superseded, by
the stream itself, correctly.
**7 - CLEARED.** Increment one proceeds on 008 A1 Forks 1/2/3 as qualified by section 1.
The stream's two adopted instrument gates (LC_ALL=C for analysis; every count carries a
cross-check that can disagree with it) are NOTED for the CLAUDE.md candidate round - org
doctrine is Sparring's zero-growth bar, not this ruling's reach.

---
## AMENDMENT - 2026-07-23 (ducktyper master): s1a s id FORM is sharpened; s3 s DECISION is untouched
The id form becomes pack-slash-slug-of-the-inner-path-after-removing-the-packs-longest-common-directory-prefix, ruled in full at the ruling landed in this same commit (see the sfx-id-contract-sharpened file in ducktyper/ruling/). Ground: sfx-vault SOW-08 enumerated 44 intra-pack collisions inside kenney_voiceover-pack, which carries TWO top directories where every other pack carries one - so s1a s basename-slug is not injective there. WHAT THIS DOES NOT CHANGE: s3 s merits decision to ingest the voiceover packs as sfx STANDS, and pack namespacing still dissolves the CROSS-pack collision exactly as s3 said. What the bytes falsified is s3 s stated ground for the INTRA-pack case, which was invisible when 019 was written because no pack had yet shipped two top directories. Body unedited per append-dont-revert; only status and updated mutate.
