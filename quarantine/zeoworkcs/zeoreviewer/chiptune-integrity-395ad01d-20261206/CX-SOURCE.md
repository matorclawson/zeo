# Chiptune integrity 395ad01d source APPROVE H0 M0 L1

Exact head 395ad01d473b299f9ba6f855d85bebd62c35382e, tree ab85c12cf24545ab1f9a8e4249cea7cdeb010906, parent a51f828ba504467058417e361a9664730a872310. Carrier SHA-256 da41b6ccaba4aec83bda8952b025425b627a4d45e542b6f8f19d6cb8a4af4a37 verified.

The check executes after sorting generated bed events and before either audio encoding path. It enforces contiguous sections and final return tonic, bounds each voice in seconds, and checks duty and noise parameters against per-channel capabilities. The existing generator uses those shared constants, valid MIDI/velocity ranges, positive bounded note spans, and valid noise mode/decay. The frozen sting follows the separate composition path and no sting bytes are changed by this delta. Compatibility assessment is static.

Low. The tests cover missing sections, duplicate-channel overlap, duty on triangle and an out-of-range noise period. Add a section-boundary or return-tonic reject plus a real reversed ordering of two separated events on one channel so the corresponding rejection branches are independently exercised. Source-only delta under chiptune-engine-SOW-01. Exact runtime qualification remains pending.
