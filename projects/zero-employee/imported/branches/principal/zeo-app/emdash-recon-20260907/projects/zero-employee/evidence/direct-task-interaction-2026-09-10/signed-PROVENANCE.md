# Zeo direct task interaction

Source: `5ac5751c65d7dccf57710fd01f335f46f19f589d`. Version 0.4.0 build 10, Apple Silicon, macOS 14 or later.

Developer ID signed by Rodrigo Rivera team 4CY8NU24K8. App and disk image are notarized, stapled and Gatekeeper accepted. No model weights or private user data are bundled.

A single click opens a to-do. Drag its title to reorder; expanded editors support dragging from the open space beside the title, without visible handles. Mixed-project lists can reorder without changing project ownership. A completed task shows its green checkmark and struck-through title briefly before leaving the list. Clicking again reverses completion. Workspace snapshots save on a serial background queue, with pending changes flushed on normal quit.

Live pointer tests exercised dragging in both directions, expanded-editor dragging, single-click opening, keyboard editing, Escape, and completion feedback. Synthetic 5000-task update measurements improved from about 19 ms to 0.2 ms on the main thread; these timings measure the model update path, not total frame latency. Full and native checks passed. Human aesthetic acceptance remains for Operator review. Install by dragging ZEO.app into Applications. Optional components remain separately downloadable from the pinned public asset catalog.
