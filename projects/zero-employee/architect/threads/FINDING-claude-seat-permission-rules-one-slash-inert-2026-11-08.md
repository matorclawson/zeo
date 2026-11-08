# Finding: the seats' Claude path rules written with one leading slash guard nothing

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** ACTIVE
Found by zeo-rescue while preparing the zbs move (its note to the Architect, pasted by the operator about 04:25Z on 8 Nov). Recorded by the Architect.

## What was found

- Claude Code reads a permission path that starts with one `/` as relative to the folder that holds the settings, that is, the seat's own folder. Only `//` is an absolute path. (The Claude Code permissions docs say the same: "Where a pattern anchors".)
- So a rule such as `Edit(/Volumes/AIPEMedia1/code/zeroemployeeorg/**/.git/**)` means `<seat>/Volumes/AIPEMedia1/…`, and it matches nothing.
- **zeo-rescue's test,** on Claude 2.1.318 and 2.1.319, in a private config with a local stand-in API that asks for one Write:
  - one-slash deny and ask rules had no effect;
  - `Edit(//…)` deny refused, and `Edit(//…)` ask prompted;
  - `Write(…)` rules had no effect in either form.
- **For the zbs seat:**
  - none of its 20 guard rules under that prefix protects its folder;
  - its 66 `//` rules each name another repository's hooks;
  - its `.git` is guarded only by Claude's own protected paths in auto mode.
- The probe: zeo-rescue's scratchpad `rp/probe.sh`. It runs on this machine only.

## What it means

The deny and ask rules seats rely on to keep them out of `.git`, hooks and Makefiles may be inert across the fleet wherever they are written with one slash. This is the kind of prompt-level guard the 6 Nov direction already called insufficient: enforced hierarchy, with OS write limits.

## Decided now

- **The zbs move goes as ordered, form 2a.** The rules are mirrored with one slash, so the seat's protection is exactly what it is today. The move does one thing.
- **A separate, fleet-wide fix follows,** as its own reviewed change for all seats:
  - inventory every seat's path rules;
  - rewrite the intended ones as `//` deny rules;
  - add no ask rule that would stop an unattended seat at a prompt;
  - prove each with the probe.

  It does not wait on the zbs move, and it does not ride inside it.
- The lasting guard remains OS-level write limits under the dedicated-users work. Permission rules are a second layer.
