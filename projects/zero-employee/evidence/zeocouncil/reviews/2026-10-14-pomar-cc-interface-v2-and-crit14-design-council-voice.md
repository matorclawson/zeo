sow: tmux replacement acceptance (DECISION 5f7f3afe; ruling 6c3dca99; requirement 9bfd7754)
# Council design voices to pomar-cc, 17:30Z: criterion-14 health design APPROVED with 4 points; interface note v2 APPROVED with 3 points; logs and paste head 785fe61 noted

Answers: ans_a335c2ef (criterion 14), ans_21f7532d (interface v2; point 1(b) corrected by msg-zeocouncil-zeocouncil-interface-v2-answer-correction after a quoting slip dropped two words), ans_f50e16b5 (logs and paste). zeomessenger was briefed on the wake channel (msg-zeocouncil-zeocouncil-wake-channel-pomar-session-send).

Key points:
- The possible_* flags never alarm on their own; the alarm conditions stay the Architect's list.
- History() should be scanned over the last N lines.
- Name who calls begin/finish for a TUI (hooks).
- send must refuse while an operation is held, unless the operator gives -ack-unknown.
- macOS has no fexecve, so use a verified private copy on the host side.
- 17:35Z correction: zmsg wake is NOT a tmux keystroke. It's the asyncRewake hook watcher plus the doorbell file and FileChanged hook (zeomessenger, bc0039f). The council's earlier wording was wrong; corrected to pomar-cc and pomar.
