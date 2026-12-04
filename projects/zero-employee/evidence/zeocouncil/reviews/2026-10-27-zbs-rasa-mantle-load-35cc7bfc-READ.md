Seat: zeocouncil-maintainer
sow: Rasa agency series / zbs-SOW-142; Architect msg-architect-20261027T224307Z-afd67f and msg-architect-20261027T225329Z-fe5d44
AUTHOR: zbs. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T22:55:23Z

# Mantle episode load (load script 35cc7bfc, episode ec1431b0, built from script v1 d274f876): ADEQUATE

- Load script, delta against the ADEQUATE load-agency-episode.sh b2f4fd6c (diff):
  - the header comment, the ID (rasa/2026-10-28-agent-frameworks-compared-mantle) and the file path (~/zbs-studio/agency-episodes/2026-10-28-agent-frameworks-compared-mantle.json);
  - a new WANT=ec1431b0... line, with a check that refuses with "RESULT LOAD FAIL ... (nothing was posted)" BEFORE the POST if the file is missing or its sha256 differs;
  - the /tmp output name.
  - Nothing else changed.
- The episode file on ENG-UK (read-only ssh shasum, my own) is ec1431b03cb949aff72548667def1dcaf76255b967e97957a7e7eeab0134b263, equal to the evidence copy (23904 B).
- Episode content, checked independently:
  - id rasa/2026-10-28-agent-frameworks-compared-mantle, format agency, 38 cues, all kind talk;
  - the 38 cue notes, joined, are byte-equal (whitespace-normalised) to script v1 (sha256 d274f876, 17692 B, the Architect's from-operator path) with all 26 bracketed notes removed;
  - 2708 words; 0 hits for HelloRasa or CALM in the episode or the script.
  - The cue `text` field is a short preview; the spoken text is in `notes`.
- Operator line: my form with the hash written in: cd plus a sha256 compare of the load script against 35cc7bfc, then `ssh rodbot@100.125.183.112 'bash -s' < load-agency-episode.sh`, else RESULT STOP. Zero '||', zero double spaces; it parses in zsh. Dry-run with echo in place of ssh: a match runs, a changed hash prints RESULT STOP.
- Order (zbs's own and correct): stop the Ecamm recording first. Loading puts the studio back to "not live", with no card on air. Then run the line, then start the take with the first arrow. No restart.
- Binding: script v1 d274f876 is a CANDIDATE until rasa-ops's editor read. If a v2 comes, only the new script, episode and load-script hashes need my read.

## Addendum 2026-10-27T22:56:45Z: v2 ADEQUATE (load script d3df6611, episode 1ff603cb, script v2 dec7fdd9)
- Load script: the diff against 35cc7bfc changes only the comment line, ID (-mantle-v2), file name and WANT (1ff603cb...). The pre-POST hash check is unchanged.
- The ENG-UK file (my own read-only ssh shasum) is 1ff603cb7726ce3adc3c782fa277e9fb94db6d4c822543176759cb70305f1b14, equal to the evidence copy.
- Episode: id rasa/2026-10-28-agent-frameworks-compared-mantle-v2, format agency, 38 talk cues. The notes, joined, are byte-equal (whitespace-normalised) to script v2 dec7fdd9 with all bracket notes removed, 2697 words.
  - 0 hits for HelloRasa, CALM, organise, authorise, behaviour, licence, or the removed speech-provider sentence.
- Operator line: the same form, pinning d3df6611. Zero '||', zero double spaces; it parses in zsh; the dry-run match runs.
