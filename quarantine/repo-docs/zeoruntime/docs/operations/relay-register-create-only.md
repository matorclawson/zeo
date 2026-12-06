# Create-only relay registration

Use `zeo relay register --create-only` when onboarding requires a new instance:

```sh
zeo relay register --root CANONICAL_STORE --managed-relay-root CANONICAL_STORE \
  --seat stream --instance EXACT_ID --runtime claude --write-authority none \
  --create-only --json
```

The caller still needs the existing store-owner execution boundary. This flag
adds no host, service, filesystem, or registration authority.

`Store.Register` checks the raw instance inside the same principal lock as the
write. An existing valid record in any state (active, faulted, or retired)
returns an error wrapping `relay.ErrInstanceAlreadyExists` before updating the
record. Read, decoding, validation, and confinement errors also refuse without
replacing the record. Concurrent create-only calls for the same absent ID have
one winner; later calls refuse instead of refreshing or reactivating it.

The CLI returns exit 1 with an `instance already exists` diagnostic on stderr
and no stdout for a collision, including with `--json`. Malformed flags return
exit 2. `--create-only` is a value-free flag, valid only for `register`; duplicate
flags and `--create-only=true` are rejected. Successful JSON output retains the
ordinary instance record shape. Omitting the flag preserves normal upsert behavior.

A source merge does not deploy the binary, register any seat, start a watcher,
or prove that a seat received mail. Onboarding must bind the deployed binary and
this command contract separately before using the new flag.

Store lock creation opens an existing lock or creates it exclusively. If another
creator wins, it opens that existing lock before flocking it. Any other open or
creation error refuses before the registration callback. This also preserves
mutual exclusion during simultaneous first registrations in a new store.
