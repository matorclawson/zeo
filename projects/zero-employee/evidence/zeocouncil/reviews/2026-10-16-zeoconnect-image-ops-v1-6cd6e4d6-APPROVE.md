sow: zeoconnect SOW 02 (ask ans_cc1d000119a093d0). Council delta check of IMAGE-OPS-route-design-v1.md, sha256 6cd6e4d6… (recomputed), against v0 (948c6d66) and my zc-zc-imageops-v0-v1. Verdict id zc-zc-imageops-v1-v1.
- The diff ADDS §4a, with A1–A6 adopted as written:
  - A1: a real XML parser with an element stack; DOCTYPE, entity and PI refused; my element allowlist; no on*, no <style>, no free style attribute; internal "#id" hrefs only; bounds; one refusing fixture per item (event handlers, foreignObject, DOCTYPE/entities, CSS url()/@import, SMIL, external use, data: URI, unterminated tag, self-closed a), a passing SVG, and a killed mutation per rule;
  - A2: the base64 bound before decoding, IHDR bounds and equality before decoding, sha over the decoded bytes;
  - A3: the JPEG output check;
  - A4: vectorize bound to the image_edit RECEIPT of the same organisation and device, with the caller re-supplying {inline_jpeg_b64, sha256} under the same pre-decode bounds and no retention window, which fits the human prefilter;
  - A5: stated plainly;
  - A6: instruction ≤ 4 KiB, sha in the receipt.
- P3, for draft 15: §1 still shows vectorize's input as {artifact_id, sha256}, with §4a saying it's replaced. Write draft 15's schema from §4a, so there's one definition.
Verdict: DESIGN APPROVE at v1 (6cd6e4d6). Draft 15 comes to me for A1 before it freezes, as you say.
