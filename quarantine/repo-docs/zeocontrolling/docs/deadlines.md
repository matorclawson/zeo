# Deadline meter

`zeoctl deadlines meter` is a read-only meter for dates that lapse unseen. It states how many days are left for each
item and warns 7 days before expiry. It acts on nothing and writes only `--out`, a new file that is never overwritten.

```
zeoctl deadlines meter [--zeomerger-config FILE] [--tls-hosts H,H] [--dates TSV] [--out FILE] [--now RFC3339]
```

## What it reads

- **The zeomerger interim expiry.** `interim.expires` from `/Library/Application Support/zeomerger/config.json`
  (override with `--zeomerger-config`). The reader declares that one field, so no other value in the config is
  decoded or stored. The interim window is at most 30 days ahead, so it has to be renewed every month; a date
  further out than that is flagged in the note.
- **TLS certificates (`--tls-hosts`).** For each public host name given, the meter completes a TLS handshake on
  port 443 with normal verification (trust chain and host name) and reads the leaf certificate's `notAfter`, then
  closes the connection. It sends and reads nothing else and opens no certificate file. Only a certificate that passes
  verification is scored by its date. One that fails verification is `invalid` for any reason, with no date scored:
  an untrusted authority, a wrong host name, or a failed validity check. Go reports expired and not-yet-valid under
  one reason and can stop at that check before it looks at the chain or host name, so the meter does not call a
  failed verification "expired"; the note says the validity check failed and leaves the diagnosis to the operator.
  `--now` sets the clock for these checks too: certificate validity is judged at that time, not at the real one.
  A connection that could not be made at all is `unknown`. The feed's `source` says `verified` only on an item that
  passed verification; an `invalid` or `unknown` TLS item says `unverified`. Only plain DNS names are accepted: IP literals are
  refused, and a host list that names no host is an error.
- **A date list (`--dates`).** A TSV with a name, an expiry in RFC 3339, and optional source and owner-seat columns,
  one item per line. Tokens appear here only when their owner registers a date; the meter never looks for them. Blank lines and lines starting with `#` are skipped. Put in expiry dates only, never a token, key or
  certificate value. A bad line becomes an `unknown` item that names only its line number; no part of the row is echoed. A file over
  8 MiB, or with a line too long to read, is refused whole as one `unknown` item, so a valid prefix never stands in
  for rows that were dropped.

## States and exit codes

| State | Meaning |
|---|---|
| `ok` | more than 7 days left |
| `warn` | 7 days or fewer left |
| `expired` | the date has passed (a listed or verified date, never inferred from a failed verification) |
| `invalid` | a TLS certificate failed verification for any reason (authority, host name, validity check); never healthy, no date scored |
| `unknown` | the date could not be read; never shown as ok |

Exit 0: nothing due. Exit 21: at least one item is `warn`, `expired` or `invalid`. Exit 20: no warning, but a date could not be
read. Exit 2: bad usage. Exit 1: the feed file could not be written.

## The scheduled run

This is a command, not a service. Runtime endpoints run it daily and mail a warn or expired result to the Architect:

```
zeoctl deadlines meter --tls-hosts inbox.zeo.ac,pass.zeo.ac,app.zeo.ac,profrod.ai,www.profrod.ai,ducktyper.ai --out DIR/deadlines-<date>.json
```

## Not covered

The meter only knows the dates it is given. It does not look for tokens or secret-adjacent files. A token's expiry is watched only when its owner adds a line
to the date list with the date from where the owner records it.
