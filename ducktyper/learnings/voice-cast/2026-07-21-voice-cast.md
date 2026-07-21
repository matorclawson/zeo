- date: 2026-07-21
  stream: voice-cast
  sow-ref: SOW-01 rev-d (org 33a8d35); increment-1 commits bc2e6b34 / 43ffc1e8 / bb40ae91
  kind: gotcha
  genre: learnings
  lesson: >
    A green build gate proves the artifact parses, not that behaviour changed. When the
    point of a change is a perceptual output — a voice, a render — the gate is necessary
    and never sufficient; the listen is the verdict, and it must run before "done".
  ground: >
    voice-cast increment 1 (coda enum widen, adapter coda-branch, recast profrod→egbert@coda)
    passed `make verify-full` green three times; the operator's `make voice-audition
    character=profrod` then produced sirius (the narrator fallback), not egbert — the recast
    never reached the hardcoded RIME_CASTING resolver (tts-rime.ts:96) and TTSRequest carries
    no modelId. Three green gates, no sound changed (RULING-037 §4).
