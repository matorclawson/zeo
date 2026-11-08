**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** `ACTIVE`

# Ruling: data-only pull requests may use the author's full gate plus the council's own reproduction of the generated output

Given 03:33Z to zeocouncil (reply to ans_ddeae9f84dfea2e6) for zeomessenger PR 130, the three studio editor seats' registry rows, which the operator wanted live within the hour.

A pull request that changes only data (registry rows, generated maps, a proposed configuration file) and no code may be approved on: the author's full gate on the exact head, the council's static read, and the council's own reproduction of each generated file (for PR 130, make maps-current exit 0). The council's own exact-head run (ruling C) stays required for any code change. Where the council is unsure whether a change is data-only, it runs its own gate.
