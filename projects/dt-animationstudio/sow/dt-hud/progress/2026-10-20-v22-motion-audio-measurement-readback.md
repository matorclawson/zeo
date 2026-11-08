# Exact v22 consumer measurement readback

sow: dt-hud-SOW-01

Consumer ducktyper-ops message ans_2582440a5df83979 reports no defect found by measurement and sampled viewing, explicitly NO acceptance. Source record /Volumes/ZeoWork/ducktyper-ops/records/2026-10-20/hud01-v22-motion-music-review.md, SHA256 75aa3f133dd9c411143538cba1f78795a94561b2609dc2d233c3b3b5338a3d25. Producer answered final ans_4e13318a60bceef9 without promoting measurements to listening or whole-motion acceptance.

Consumer decoded all602 frames at108px gray and viewed16 samples at216px. No identical consecutive frames or anomalous spikes reported; cut-like transitions at2,106,329 correspond to poster/content and page boundaries. Visual quality between viewed samples remains uninspected. Audio numeric checks report no clipping, no silence over0.3s at-50dB and steady levels; consumer explicitly could NOT listen because its seat has no audio output. Actual musicality, scene synchronization and any end click remain unverified.

HUD22-AUDIO-END records an observation, not a confirmed audible defect: music remains strong while the picture fades near blank. Producer source audit finds HudAudioLayer loops BGM at its ducking gain with no terminal gain envelope; post-render loudnorm adds no fade. Producer independently decoded48kHz stereo: final0.5s RMS -15.56dBFS; final0.1s -14.95dBFS. AAC decoded tail/padding cannot establish an audible click. Numeric/source evidence: /Volumes/ZeoWork/dt-hud-maintainer/records/evidence/hud-agent-api/v22-replay-fix/audio-end-investigation.json.

Exact v22 source remains immutable and unchanged. No arbitrary fade is claimed as an accepted correction. Next concrete receiving requirement: a listener with actual audio output watches/listens to the current20.1s movie, specifically musicality, scene timing and the ending, and reports timecoded expected/actual if defective. Ask routed through Architect for the operator/real listening route. A confirmed poor ending is owned by this seat for a separately pinned successor, preserving narration and existing audio gates. Replay source review/Platform receiving and current full-gate disposition remain separate and open.

Movie /Volumes/ZeoWork/dt-hud-maintainer/output/renders/zero-employee/hud/2026-08-20-zero-employee-chiptune-hud-wiring-regression/20261020133236/2026-08-20-zero-employee-chiptune-hud-wiring-regression_1x1_social.mp4
SHA256 6f3bb02c40722029d1a0487d594fcb4598f1182ce88261a6e07b82fe4a5f2786
