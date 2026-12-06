# Verified daemon stop before restart

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

Continues [shutdown-safe discovery](operator-runtime-operations-v4.md).
`daemon stop` now waits for launchd to report the service unloaded before it
returns success. The wait is bounded by the caller's context and ten seconds.
A still-loaded or unreadable service is an unresolved stop, never success.
This prevents an immediate install/start from kickstarting an old registration
that launchd is still removing. Agent consoles retain their independent lifetime.
