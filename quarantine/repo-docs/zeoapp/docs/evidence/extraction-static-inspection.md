# Extraction-only static inspection

Source df65a6c714497e45f1b7b7ed8f25824173de0caa app tree and filtered c3e8500 app tree both identify ddd5d190fd99d772041cd39eaa91ccd74cfbb461. Extraction baseline is byte-identical; the only app change in this extraction candidate replaces diagnostic Go compilation with explicit artifacts.

Destination main22f994b3c47b7fcfc41bec86796b6370a32271b7 remains an ancestor; README remains byte-identical. Root license matches source. No Go source exists. 38 retained shell scripts pass bash syntax inspection and 24 protocol JSON documents parse. These are static checks, not execution of native tests.

Native build/test/UI qualification is pending. See verification-status.md for exact missing venue. The source-side cutover is a local documentation-only branch; main, Runtime owner worktree and all live routes are preserved.
