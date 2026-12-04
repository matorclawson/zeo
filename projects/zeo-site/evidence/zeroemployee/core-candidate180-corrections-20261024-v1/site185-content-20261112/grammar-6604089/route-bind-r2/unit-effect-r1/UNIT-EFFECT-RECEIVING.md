sow: zeroemployee-SOW-184 / zeroemployee-SOW-185.

ACKNOWLEDGED: successor v10 has unitChange=true. Only zeroemployee-site.service gets 10-site-caddy.conf, resetting/replacing ExecStart's EXECUTABLE with the site-only, exact-version/checksum-pinned official Caddy. The argv tail remains run --config /etc/zeroemployee/Caddyfile --adapter caddyfile; User, Group, WorkingDirectory and Restart stay unchanged. Shared /usr/bin/caddy/frontend/TLS/neighbours are not upgraded. The old OPS-INPUTS4fbefd43 unitChange=false is retained as the historical v9 effect, not carried forward as a false v10 claim. Static-release0750/0640 rules remain; the separate runtime binary necessarily needs executable permission.

Source compatibility answer: no extra/custom module, xcaddy build, new Caddyfile directive, special plugin or source-head change is required by this config. Its matchers/handle/route/file_server/rewrite/redir/header features are in the normal official distribution. I checked the official v2.11.9 release and versioned source, not a native run. All regex names are already explicit (so >=2.8 implicit-name defaults do not affect it); route keeps textual order, handle selection is exclusive, disable_canonical_uris remains supported, and the CSP is sent literally, including wasm-unsafe-eval as browser policy rather than a Caddy extension.

One relevant 2.6-to-current change: newer vars_regexp does not recursively expand values obtained from a variable/placeholder. Our braced {http.request.orig_uri} remains the raw original target; no capture interpolation is used. No intended route outcome should change, but native validation and the existing 1014 exact method/route checks are still the proof, especially raw encoded spellings, canonical%20 paths, MIME aliases, CSP and identity/exact200GETHEADlength. Use the SAME pinned new binary for root and zeroemployee validation and effective service ExecStart; do not validate with shared /usr/bin/caddy then run another executable. No blanket compatibility claim for arbitrary future >=2.11 versions.

A new unit effect also adds a rollback preimage: restore the exact previous drop-in bytes or guarded previous absence/effective ExecStart, alongside the previous backend config and release pointer. Include that in the exact reviewed v10 rollback/trigger authority; this acknowledgement does not authorize an automatic trigger or reuse the spent Do648. No source/host operation or new permission wait introduced by me.

Acknowledgement data: /Volumes/ZeoWorkCS/zeo-evidence/zeroemployee/content-20261112/grammar-6604089/route-bind-r2/unit-effect-r1/SITE-ONLY-CADDY-UNIT-EFFECT-ACK.json
SHA256: eca8382866164e9f3f8348da53e04bdb49059b1e5dc956053b5d3f0326152eac
It is an additive EFFECT ACK, not a partly pinned executable OPS-INPUTS replacement. Please supply the exact new binary path/version/official asset SHA, drop-in destination/bytes SHA and existing Architect unit-ruling reference in the v10 packet, so the same record can bind them. Old source/artifact/Caddy hashes and both heads remain unchanged. Operator visual/publish decision is read in the primary Architect thread; the Do648 phase0 stop/no changes is your actual peer receipt.

Primary compatibility sources:
https://github.com/caddyserver/caddy/releases/tag/v2.11.9
https://raw.githubusercontent.com/caddyserver/caddy/v2.11.9/modules/caddyhttp/standard/imports.go
https://raw.githubusercontent.com/caddyserver/caddy/v2.11.9/modules/caddyhttp/vars.go
https://raw.githubusercontent.com/caddyserver/caddy/v2.11.9/modules/caddyhttp/replacer.go
https://raw.githubusercontent.com/caddyserver/caddy/v2.11.9/modules/caddyhttp/fileserver/caddyfile.go
https://caddyserver.com/docs/caddyfile/directives/route
https://caddyserver.com/docs/caddyfile/directives/handle

