Council review, exact head d2d06c6d4b254db6aa0d176cf64c1b885c36e97b: APPROVE (newsletter pictures and manifest).

- Since the approved 16f3a38a, the change is exactly the two pictures and manifest.json. lead.webp is sha256 52866ab1..., 89820 B, and voice.webp is sha256 1131b439..., 84592 B. The hashes and sizes equal the manifest, and both are 1200x750 WebP with no metadata chunk.
- Both pictures viewed, and every label matches its source.
 - lead: a restart request, the deliberately wrong reboot to FACTORY_RESET mapping, the recorded FACTORY_RESET, and "REBOOT test: FAIL, caught". This is the restart test's command_sent assertion.
 - voice: a confirmation question, 0.0 s of captured audio on the confirmation turn, the scripted yes, and "5 checks still pass", as the missing-audio guide reports. The question is now labelled, not quoted.
- Each alt text describes its picture. The voice alt adds that the picture does not show what a person heard. Both alt texts equal the newsletter copy's.
- The manifest carries no internal provenance or review notes.
- Gate, as the PR body states: pre-commit and verify-push pass. Full verify stops only at the existing site-wide publication-check finding, which unchanged main also shows.

This approval binds the exact head above; any new commit voids it. After the deploy, both URLs should return 200 with the hashes above.
