# Native typing and full-app paste — 2026-09-11

Source8eff4fc, same native component and arm64 macOS14 deployment target. Native benchmark compiler uses -O -whole-module-optimization like the shipping app. Actual machine: Apple M4 Pro,12 logical cores,64GiB,macOS26.6.2. This is not Rod's M3 iMac.

Actual200 keyboard events at60ms spacing in the native writing field. Baseline20896 characters, nested lists/checklist,5x5 table,10 distinct generated1500x1000 images,2 generated PDFs, and one rendering-only recording link. The link is not recording/playback qualification. The event monitor records NSEvent timestamps through the final beforeWaiting run-loop observer after transaction observers. It measures a native responsiveness signal, not display-photon latency.

Optimized component:200 samples,p95 17.208709ms,max33.830209ms,all200 edits retained,final Saved,canonical revision101. Screenshot confirms the final typed lines and visible caret. Full-app/100000-character/10000-body search/cold-capture benchmarks remain open. No benchmark was run against the user's private corpus.

Unoptimized calibration: p95 4219.32ms,max4944.66ms,all200 edits retained. Do not quote this as shipping-build performance. First instrument compilation failed because its MainActor.assumeIsolated closure returned non-Sendable NSEvent; revision2 returns the event outside that closure. Revision3 uses shipping compiler options. The optimized initial automatic focus did not land; the target was actually clicked and focus verified before CmdDown and the200-event run. The first click-offset attempt was safely refused because the tool's offset starts at the very tall field's center. Actual pointer coordinates were corrected from its measured rectangle; no AX setter was used.

The actual full app buildv7,process90476/window4704, has now pasted browser HTML into project/writing-project with the final source. Its table, code and caret are visibly inside the detail viewport. Native CmdZ removed that paste while preserving earlier writing and originals; CmdShiftZ restored the exact pre-Undo semantic document at revision5. Original financial/task fields were not edited. These actual full-app artifacts are separate from the component benchmark.

All40 issue681 scenarios remain the charter. This checkpoint adds evidence; it is neither full NW37 nor signed-release acceptance. SOW89's scoped runtime and capture integration decision remains next, with the remaining mixed-Undo, attachment open/export, search, migration and accessibility qualification retained.
