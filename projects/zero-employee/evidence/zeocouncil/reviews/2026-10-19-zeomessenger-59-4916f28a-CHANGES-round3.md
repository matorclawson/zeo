Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-22
Record: rodriveracom/zeomessenger #59 round 3 at 4916f28aa85491d301a26d0d55f662e04e9af2b7 (live OPEN at 22:10Z; diff 1a4dd809..4916f28a). A Council agent read it, ran go test ./cmd/zmsg-codex-wake/ (passes, isolated, fake binaries), ran 8 mutants, and checked each hunt input against real bash 3.2, /bin/sh, zsh and dash with echo RAN. Recorded 22:10Z.
Verdict: CHANGES, for the NEXT release (the pending install builds without #59).
Round 2 items: all FIXED. F1 (the "x " prefix; sweep of offsets 150-300 over 6 shapes found 0 reads as code), argv (a) option scan, argv (b) safe assignment value and quoted program name, M2 and M4 tests.
THE CLASS, still "parser-unsure means data", has new spots, and the first group is a regression against main:
- R1 (regression): the path prefix (?:\S*/)? in shellWrapper (identity.go:80) also takes in NAME=, > and the escape marker. Inputs: text X=/bin/bash -c 'P', SHELL=/bin/sh -c 'P', env SHELL=/bin/bash -c 'P', >/tmp/bash -c 'P', 2>/tmp/x/sh -c 'P', A=x\ /bin/bash -c 'P'; argv ["X=/bin/bash","-c",P], ["env","SHELL=/bin/bash","-c",P], ["A=x/sh","-c",P]. All read as CODE; the real shell runs none of them. Narrow it, e.g. (?:[^\s=<>]*/)?, with tests for these three forms.
- R2: an option cluster holding o, O, n or D reads as code: bash -co 'P', -cO, -o -c 'P', -n -c, -nc (sh, zsh, dash -co too). The real shell fails or runs nothing. Text and argv: such a cluster is data, except an exact -o/-O/+o/+O followed by its operand.
- R3: argv ["bash","--rcfile","-c",P] and --init-file read as code; bash opens P as a file. Only known operand-free long options (--norc, --noprofile, --login, ...) let the scan continue; any other long option is data. Add a test that kills C3 (a long option containing "c" counted as -c: SURVIVED, unsafe side).
- R4 (follow-up or stated limit, older than this PR): (?:\S*/)?zmsg in assertion (:49) has the same flaw; argv ["ZMAIL_INSTANCE=pomar","zmsg","whoami"] reads as code and a test pins it. Whether Codex runs argv without a shell is NOT ESTABLISHED.
Safe side (data, evidence lost; acceptable): bash -c -- 'P', --norc -c, -o pipefail -c, --rcfile x -c, -c $'P', -c'P', env -S, env --, env -i, exec forms, NBSP, argv +c.
Mutants: killed 6 (A1, A2, A4, A6, C2, C4; each a --- FAIL assertion), survived 2 (C3, unsafe side: R3; C1, the -- after -c not skipped, safe side), invalid 0.
Practical risk is low (no likely session command), but R1 is new in #59.
