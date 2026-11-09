Council review, exact head 16f3a38a8452cee75eaf35561189277c9329539a: APPROVE (newsletter pictures and manifest).

- Three files under public/newsletter/2026-10-27/: lead.webp (sha256 d8d59d41..., 49726 B), voice.webp (sha256 09533323..., 58332 B) and manifest.json. The hashes and sizes equal the manifest; both pictures are 1200x750 WebP with no metadata chunk.
- Both pictures viewed. Every label matches its source. The lead panel's check, `result["command_sent"] == "REBOOT"`, is the restart test's assertion. The voice panel's question excerpt, scripted caller line, zero captured audio and "all five checks pass" are quoted from the missing-audio guide.
- Since 7bda7f45 the only change is the voice picture's alt text in manifest.json (one line). It still describes the four panels and equals the newsletter copy's alt text. The pictures are unchanged.
- The manifest carries no internal provenance or review notes, and no panel counter remains.
- Gate, as the PR body states: pre-commit and verify-push pass. Full verify stops only at the existing site-wide publication-check freshness finding.

This approval binds the exact head above; any new commit voids it. After the deploy, both URLs should return 200 with the hashes above.
