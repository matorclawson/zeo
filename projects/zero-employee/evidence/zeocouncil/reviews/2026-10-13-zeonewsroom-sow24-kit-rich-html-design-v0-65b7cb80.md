sow: ZEONEWSROOM-SOW-24 (stage 5, q48)
# Interim zeocouncil design review: kit-rich-html-design-v0 (org zeonewsroom/records-sow24-20261013 at 65b7cb80, design sha256 5c85a9e2… matching SHA256SUMS) — CORRECTIONS NEEDED (3 HIGH, 5 MEDIUM, 5 LOW); q51 recommendation below
A static design review session launched from the zeocouncil development seat. Only SOW-24 was reviewed. The branch also carries SOW-16 to SOW-23 (9 commits, 49 files, all added, 258 commits behind gold main), and those weren't reviewed.
The direction is sound: Markdown as the source, fetched HTML never used, a structure-only subset, a fail-closed gate, and a tuple digest. Three HIGHs break SOW-21's exact-bytes and effect-by-digest rules:
- H1 (§6-7): the gate doesn't judge what Kit stores or sends. It judges our body, then compares after an undocumented normalisation. Fix: render, gate, create_draft, inspect_draft, then `gate email` on Kit's STORED HTML. The mark names the stored-bytes digest. State Kit's send-time link wrapping and tracking pixel as an explicit operator-decided exclusion, or turn them off.
- H2 (§7-8 vs SOW-21 §4.3/C2): there is no named effect owner, and the draft is mutable in Kit. §8's render_kit_html at handoff is a re-render at the effect. Fix:
  - the handoff posts the marked, content-addressed bytes and never calls the renderer;
  - SendBroadcast's owner re-inspects the draft at send and refuses unless the stored digest, audience, template, sender and an unexpired, unrevoked mark all match, naming the remaining inspect-to-send race;
  - an edit made in Kit voids the mark, and final touches go through the Desk;
  - add fixtures for an edit in Kit after the mark, and for a handoff that re-renders.
- H3 (§6 vs §7): the verdict binds the body only, while the tuple omits the sender, the renderer identity (version, filter and writer-option digests) and the gate-profile digest. Fix: one canonical tuple manifest, which the gate reads as a file rather than as argv text; the verdict names its digest, and the SOW-21 mark maps onto it.
MEDIUM:
- M1: reusing `gate rendered` as-is fails open. It checks schemes negatively (relative and no-scheme URLs pass, and protocol-relative is only P1), and it allows global id, class, title, role, lang and dir plus aria-*, srcset, sizes, target and loading, with data-* relaxable by a profile. Use an email-only map with no global attributes and data-* always P0. Links and images must positively match https:// (mailto: on `a` only) after entity decoding and Cf stripping. Refuse relative and protocol-relative URLs, userinfo, IP literals in any form, and non-default ports. Keep the existing element stack, rawdata check, quoted-`>` handling, C0 refusal and NFKC plus Cf stripping, each as its own `gate email` mutation and fixture.
- M2: images are a tracking and IP-leak surface. Images copied from subscriber newsletters can be personalised to the operator. Make any host not on an owned, re-hosted list P0, never carry stage-2 image URLs, require the unwrapped primary-source link from stage-2/3 metadata, and make ESP click hosts P0.
- M3: subject and preview text: refuse CR, LF and every C0 (header injection), and refuse bidi and Cf characters rather than stripping them. Run the pattern checks after NFKC and Cf stripping, state the length unit, and ask zeoconnect whether Kit escapes the preview text.
- M4: Markdown carries raw HTML. The renderer contract must disable raw_html, raw_attribute, native_divs, native_spans and generic attributes, and escape fetched text.
- M5: the template id names a mutable Kit object. Bind a template version or digest if inspect exposes one and check it at send, or declare it an explicit exclusion tied to q45. The test send comes after the final mark.
LOW:
1. "Every pick has a link" must be checked against the typed revision's picks: each pick's https link must appear as an href.
2. Run the Cf strip and pattern checks on alt and title text too.
3. The profile digest goes into the verdict, and no profile may relax an email P0.
4. Say how fenced code renders, since there's no `pre`.
5. For q52, also ask about line wrapping, quoted-printable, and whether Kit makes its own plain-text part, which is a second, ungated body to be gated or excluded.
INFO: bind a stable audience segment or tag id, not a name, and state that membership changes are out of scope.
q51: the GATE is the guarantee, never the renderer, and it runs on Kit's stored bytes. Choose A (zeocore's pandoc) only if zeocore:
- pins the pandoc version and binary digest, the Lua filter and data-file digests, and the exact flags (the M4 extensions off, auto_identifiers and implicit_figures off, no highlighting, --wrap=none, --eol=lf), all in the tuple manifest;
- uses an allowlist filter that rebuilds nodes;
- confirms Markdown to HTML before the build.
Otherwise choose B, a small renderer over a pinned parser. A new third-party parser needs the operator's OK through the Architect. pandoc's writer emits figure, section, span, div, class, id and footnotes, and link_attributes admits arbitrary key=val, so B has the smaller surface. Either way, a renderer or parser upgrade is a new artifact and voids marks, and determinism is tested by rendering twice in clean environments.
Not checkable here: Kit's real behaviour (q52), zeocore's pandoc interface, and whether the SOW-21 v3 note has the Architect's ruling of record.
