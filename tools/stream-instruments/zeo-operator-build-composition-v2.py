#!/usr/bin/env python3
"""PROVES: builds the actual production views with a private hosted-render entry point.
PAID-FAILURE: separately authored mock layouts cannot establish production composition.
proven-at: candidate; build and render receipts bind exact source revisions.
"""
from pathlib import Path
import subprocess
import sys
runtime = Path(sys.argv[1]).resolve()
instrument = Path(sys.argv[2]).resolve()
output = runtime / "build/operator-client" / instrument.stem
assert not output.exists(), "refuse an existing render binary; use a new instrument revision"
renderer = subprocess.check_output(["swift", "build", "--package-path", "app/ConsoleRenderer", "-c", "release", "--show-bin-path"], cwd=runtime, text=True).strip()
sources = [str(p.relative_to(runtime)) for p in sorted((runtime / "app/ZEOPlayground").glob("*.swift")) if p.name != "ZEOPlaygroundApp.swift"]
for directory in ["Experience", "Voice", "Meeting"]:
    sources += [str(p.relative_to(runtime)) for p in sorted((runtime / "app/ZEOPlayground" / directory).glob("*.swift"))]
sources += [str(p.relative_to(runtime)) for p in sorted((runtime / "app/Operator").glob("*.swift"))]
command = ["swiftc", "-O", "-warnings-as-errors", "-D", "ZEO_OPERATOR_CONSOLE", "-D", "ZEO_OPERATOR_SHELL", "-target", "arm64-apple-macos14.0", "-I", renderer + "/Modules", "-L", renderer, "-lZEOConsoleRenderer", "-Xlinker", "-rpath", "-Xlinker", renderer]
for framework in ["SwiftUI", "AppKit", "AVFoundation", "Speech", "ScreenCaptureKit", "CoreMedia", "CryptoKit", "EventKit", "Carbon"]:
    command += ["-framework", framework]
command += ["-o", str(output)] + sources + [str(instrument)]
subprocess.run(command, cwd=runtime, check=True)
