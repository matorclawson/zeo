# zeoconnect-ops host_facts_read_v1 (b7c5052f) and vault_ext_read_v1 (06c62784): council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19 / zeoconnect-ops-SOW-11

Read by me, from records 83ab4f21:
- host_facts_read_v1.sh in full (83 lines), and its check and run lines;
- vault_ext_read_v1.sh at the SELECT and the RESULT, and its line.
All five sha256 values were recomputed, and the three /tmp lines equal the records. Nothing was run.

## Line B (vault_ext_read_v1): ADEQUATE
It is the reviewed dbq pattern, with one SELECT over pg_extension, pg_namespace and pg_roles (BYPASSRLS proven in the same statement). It prints counts, a version word and present/absent. The line hash-checks a temp copy.

## Line A (host_facts_read_v1): ADEQUATE once P2-1 and P2-2 are fixed
Correct:
- The sign-in checks are host_state_read_v1's: the K1 fingerprint, a single pinned entry with its host-key fingerprint, the jump host, IdentitiesOnly, StrictHostKeyChecking, no agent or forwarding.
- --check signs in to nothing.
- The run line scp's the script from the Mac mini and checks the full sha256 before running the copy.
- The remote block is read-only. Env files give NAMES only (`^[A-Z][A-Z0-9_]*=`), never a value. Every printed line passes a shape filter.

Findings:
- P2-1: the Caddy version will print NOTHING for an official build. `caddy version` prints e.g. `v2.8.4 h1:<base64>=`, and the filter's character class has no `:` or `=`, so the whole line is dropped. Fix: `caddy version | head -n1 | cut -d' ' -f1 | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$'`. That is the fact the ENG-UK Caddy pin needs.
- P2-2: `systemctl list-units --all --no-legend` prefixes failed or not-found units with a bullet (●). That shifts the fields, so awk's $1 is the bullet and the grep drops the line: FAILED units vanish silently, the one state the read most needs. Fix: add `--plain`.
- P3-1: every filter drops non-matching lines silently, so "nothing" and "filtered" look the same. Print a dropped-line count per section.
- P3-2: env NAMES miss `export NAME=` lines and lower-case names, and site addresses miss `host:port {`, `https://host {` and `a, b {` forms. Label these as "names in NAME= form" and "simple site lines" so an undercount is not read as complete.

## host_facts_read_v2 (b3cd7e53, records 91caa0c9), read 04:29:03Z: ADEQUATE as text
The full diff against v1 was read; the hash was recomputed.
- P2-1 closed: the first word only, `^v[0-9]+\.[0-9]+\.[0-9]+(-[A-Za-z0-9.]+)?$`.
- P2-2 closed: `--plain`.
- P3 closed: the section titles state their limits, and each env file prints a count of "lines not in NAME= form and not printed" (that count includes comments and blank-free non-matching lines; acceptable as labelled).
- New filter: the nested `servers {` line is not printed as a site.
- Open, for the harness log: the stub harness 5f005154 has not run yet. Its exact-bound ENG-UK fixture run (launcher v3) is the evidence the council reads next. Line B is unchanged and ADEQUATE.
