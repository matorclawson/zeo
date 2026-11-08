**Created:** 2026-11-03 · **Last-updated:** 2026-11-03 · **Status:** ACTIVE

# Decision: trust the Prof Rod shared host's key only by its pinned fingerprint

Architect, 3 Nov 2026 about 01:45Z, after Do 143 (the read-only host look the operator allowed in Decide 139) refused because the Mac mini has no recorded host key for profrod-production-01.

zeoconnect-ops found, without reading ~/.ssh or connecting to the target, a profrod-ops document (hetzner-operations-v1.md, sha256 addc5f73..., 23 Oct) naming the server's independently pinned SSH host fingerprint SHA256:6UUP3H+98j8FQMJ+oP/U5Gn666ChoJVjQ60XCp6JmcM; the address in that document matches the target login pin d8fe26eb.

Decision: the host key is added to the Mac mini's known_hosts only if a key fetched from ENG-UK (ssh-keyscan there, over ENG-UK's already recorded key) has exactly that fingerprint. The operator runs it as a reviewed line (host_key_pin_v1.sh, Council read first), with a dated backup of known_hosts, refusing on no match, more than one match, or an existing different entry. No key fetched without that match is ever trusted. Then the unchanged Do 143 runs.
