**Created:** 2026-11-01 · **Last-updated:** 2026-11-01 · **Status:** ACTIVE

# Operator direction: build for Swift 6.3.3, move all seats to pomar, only then macOS 27

Received about 2026-11-01T04:51:24Z in the Architect window, answering Decide 72. His words: "i'll step away from the keyboard for a few hours, so, we can proceed by first building for swift 6.3.3. Upgrading to macos27 means stopping everything, and this means that we need to have a way to recover and have all in pomar, etc. Last time we suffered an outage, we did not have a straighforward way to bring the organization back. Ideally, we first migrate all the tmux to pomar instances, and only then we upgrade macos"

Order: 1. pomar-host built for the Mini's Swift 6.3.3 and SDK 26.5. 2. All tmux seats moved to pomar instances. 3. A proven way to bring the organization back after a stop. 4. Only then macOS 27 on the Mac mini, with his hand. No restart of the Mac mini before step 3 is shown to work.
