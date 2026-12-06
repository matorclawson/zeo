**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD — native execution pending

# Fresh-checkout renderer prerequisite

Independent review of integration `b8aa687c69af77de37b425eca2f1736ccfd54e07` found that the first three `verify-operator-shell` test scripts queried SwiftPM's binary output path without building `ZEOConsoleRenderer`. They then linked against its module and dynamic library before the later app build produced either. A previously built renderer could hide this fresh-checkout failure.

The active successors are `app/Operator/test-summary-insertion-v3.sh`, `test-writing-dictation-v2.sh` and `test-legacy-writing-v2.sh`. Each now runs `swift build --package-path app/ConsoleRenderer -c release --product ZEOConsoleRenderer --disable-automatic-resolution` before the output-path query and test compiler. The query also disables automatic resolution. `set -euo pipefail` makes a failed product build or path query stop before linking or running the test. No cache-presence shortcut is used, so standalone invocations have the same prerequisite as the Makefile gate.

The Makefile selects these successors, putting the first actual locked renderer build before the first new test link. Prior scripts remain unchanged for historical comparison. Compiler flags, source lists, test executables and invocations are otherwise identical to their immediate predecessors. The existing renderer package and lockfile are unchanged; the product build follows the already established command in `app/ZEOPlayground/build-operator-console-v2.sh`.

Host verification was limited to source comparison, shell syntax and the static commit hook. All three successor scripts pass `bash -n`. Fresh-checkout build, dependency resolution under the existing lock, dynamic-library loading and test behavior require the approved isolated macOS venue. This correction does not establish native acceptance.
