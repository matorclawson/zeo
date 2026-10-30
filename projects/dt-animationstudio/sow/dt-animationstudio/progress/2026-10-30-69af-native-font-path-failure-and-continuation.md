# 69af native font-path failure and bounded continuation

SOW: dt-animationstudio-SOW-01. Actual state at 30 Oct 2026 09:04Z.

The first executed native 69af attempt FAILED before focused tests or the full gate. Product source remains clean and unchanged at 69af747ef70c4fad67a6335543cb4126d018573a, tree 24d93e26f2c9e20d4965f9584354b9bc3a589616, now on ordinary branch ducktyper/comic-browser-pid-20261029. No product PR, native qualification or delivery acceptance is claimed.

## Executed original and custody

Scheduler original sched-Comic69AF-R2-FRESH-FLAT-FOCUSED12-FULL-ONE3600-20261030T085716Z entered at 09:00:41.169589Z, with its original deadline 10:00:41.169589Z. It ended at 09:01:05Z: caller 1, launcher 1, watchdog 0, drain clean, temporary directory removed, archive written, no deadline overrun or fired watchdog. Launcher process-group peak was 386 MiB. Executor awaited the actual foreground return.

Import and fast-forward transfer to the ordinary branch succeeded. Maintained font linking, content generation and image bundle building each returned success under the actual host lock. The subsequent font-target assertion failed. Focused tests and normal full dt verify were NOT_RUN. The earlier local 12-file/88-test pass remains local evidence only.

At 09:01:43Z, positive readback found driver 61179, watchdog 61226, launcher 61227 and process group 61246 absent; temporary directory absent and official host lock free. Source HEAD and ordinary branch were clean at 69af. Requested Scheduler receive terminal and release the 8 GiB/exclusive reservation once; executor does not self-release or replay.

The older 075632 original was UNUSED_NO_START, never had T0/E, and was released once before this fresh original. It is not this failed attempt.

## Exact cause and minimal operational repair

The gate cleared SA_OUTPUT_ROOT in the font-link child's environment, but make includes the checkout's .env. Its Makefile assignments overrode that environment value. The maintained link command therefore created a valid font symlink in the configured output public directory, while the gate expected packages/assets/public/fonts in the checkout. Read-only native inspection confirmed that destination link exists and resolves to the pinned vault source/fonts; the checkout font path is absent.

The bounded successor supplies SA_OUTPUT_ROOT= and the pinned media root as explicit command-line Make assignments for make link-fonts. Make command-line assignments take precedence over ordinary included assignments. The exact font-target assertion remains, now with a useful diagnostic. No blind symlink, guard weakening, profile expansion, source change, dependency replacement or controller change is proposed.

Because import already succeeded, the successor asserts already-imported clean ordinary 69af and its exact tree instead of replaying import or branch transfer. No source reset, checkout or merge is performed.

## Exact successor, pending review and fresh selection

Only gate-steps.py, run-standard.py and profile.json differ operationally. Flat FULL manifest is 1317 bytes, SHA256 e1fccb51fc68aa04f1884bdbe75d5c9e7bd7c373be575e3febf6363d560e99bd; profile SHA256 b136595f0460e89cba3273fa08bd93906a95d3daba2e954630d4d7235fea3efb. The 72 product source pins, focused tests, full verify command, bootstrap, bounded controller 83a9, watchdog b899 and lifeline 0a773 remain unchanged.

At 09:04:32Z, all 10 payloads plus flat FULL were transferred and independently read back as data on the native venue. All lengths/hashes and 72 source pins matched; ordinary 69af was clean and fresh execution directory absent. No successor parser, test or controller ran. Requested the designated reviewer's finite three-file delta read in the existing case; actual acceptance and fresh Scheduler fit/exclusive window remain prerequisites.

Raw gate log: 10774 bytes, SHA256 85492c265fbbc2b9833ce501eeb63f047dc0cedbd80b20720261b0bcf5bc892c. Archive: 4450 bytes, SHA256 db0305b5c4e8241b74bda897921a7623727c93d19fce0550b8b174a712853061. Typed receiving result: 6299 bytes, SHA256 7f9661b2fc5f653cc3e408ecaa0e2f720481b506533df89038f9b940f73130fe. Positive custody readback: 733 bytes, SHA256 49e6f5376ae375f1bb18cab2fa81e26ff54e024909eb5ff474a58be7de0a30d3.

Priority remains unchanged 69af qualification first; scale relay and 1600 format follow its merge. Today's six conditional pilots use the installed newsletter-panel 1200x750 at explicit 1x. The separate cold-material prototype is unapplied and unexecuted; it does not widen this gate.
