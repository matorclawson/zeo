# Verdict cases (`cases/verdict`)

The council's signed verdicts: `zeocouncil verdict keygen`, `verdict sign` and `verdict verify`, as
`native/zeocouncil/internal/verdict` and `native/zeocouncil/cmd/zeocouncil/main.go` do them on main at
`80fa412df2b088f34f7f264da0f6b1cec36ec8b2`. These cases come first; the Rust row follows. Like the approver
cases, they are marked `external_engine`: `cmd/nonlinear-conform` cannot reach that module's internal package,
and no Go driver is added. Every expectation was run against the built `zeocouncil` binary through a temporary
driver that is not in the repository: `verdict_sign` and `verdict_verify` ran the real commands, and
`verdict_key` repeated keygen's checks and its print for a fixed seed.

All operations are pure: a step carries everything it needs. Keys are fixed test seeds, so every signature
is reproducible (ed25519 signs deterministically).

| op | takes | returns |
|---|---|---|
| `verdict_key` | `id`, `role`, `identity`, `seed` (base64 of a 32-byte ed25519 seed) | `line` (what keygen prints, newline included), `public` |
| `verdict_sign` | `seed`, `key_id`, `text` (the verdict document as given to sign) | `envelope` (what sign prints, newline included), `verdict` (the signed bytes), `digest` (their sha256), `sig` |
| `verdict_verify` | `trust` (the trust file's text), `envelope` (the envelope's text) | `output` (what verify prints, newline included), `key_id`, `digest` |

- The signature is ed25519 over `zeocouncil-verdict-v1\n` followed by the signed verdict bytes.
- `sign` re-encodes the verdict before signing, so the signed bytes are Go's encoding of the verdict struct:
  field order as declared, empty optional fields left out, `packet_digest` always written, `findings` written
  as `null` when the input has none, `<`, `>`, `&`, U+2028 and U+2029 escaped, other text as UTF-8, integers
  exact (a `repo_id` above 2^53 included), and a lone surrogate escape such as `\ud800` read as U+FFFD.
- `verify` checks the signature over the bytes exactly as they appear in the envelope, whitespace included,
  and only then decodes them. Its `digest` is of those bytes; its `output` re-encodes the verdict.
- Which signatures verify is Go's `crypto/ed25519` `Verify` (case 106): a small-order public key is accepted
  (the identity, the order-2 point, and the identity's non-canonical encodings y = p + 1 and x-sign set); the
  check is cofactorless (with the order-2 key, R = identity and S = 0 verify only when the challenge is even);
  S must be canonical (S + L and a set high bit are refused); R must be the canonical encoding. A Rust engine
  must use the verification call that agrees with every one of these steps, and name it in its code; a
  cofactored or "strict" call (one that refuses small-order keys) does not.

Error codes:
- `not_authorized`: a key id the trust file does not hold, a malformed public key, a signature that does not
  verify, a role or identity the key does not sign for, or a key with no identity. These are exit 3 (refused).
- `invalid`: everything else: a field rule, an unknown field, a wrong JSON type, a duplicate or case-folded key,
  a non-ASCII key, text that is not JSON, a trust file that is not a list of keys or holds an unknown field, a
  missing flag. These are exit 1 or 2.

The order matters and is pinned: the key is found, then the public key read, then the signature checked, then
the bytes decoded strictly, then role and identity bound to the key, then the field rules applied. A verdict
with a bad signature and a bad field is `not_authorized`; one with a duplicate key and the wrong role is
`invalid`.

## Not covered here

- keygen's custody: the seed file is created with `O_EXCL` at mode 0600, and sign refuses a key file that its
  group or others can read. These need their own cases, with the Rust row, against real files.
- `Seal` (the blind-review commitment), `ValidateReview`, and key scopes (`ValidateScope`, `ScopeAllows`).
  Serve calls them, not these three commands.
- The flag parsing of the command line itself.

## Differences to settle (not pinned)

Each of these was run against the Go binary. No case pins any of them. The proposal is that Rust refuses
each one, and that the Go code gets the same fix with a case, under rule 1 (a bug fix only).

1. `sign` reads its input loosely. It accepts a case-folded field name (`"HEAD"` is read as `head`), keeps
   the last of a repeated key, and ignores anything after the first JSON value. The signed bytes come out
   canonical, so `verify` accepts what was signed, but a signer can sign something other than what it
   reviewed in the text.
2. `sign` checks no finding field. A finding with severity `whatever` and empty text is signed. Serve checks
   findings later, through `ValidateReview`. Case 102 pins that sign accepts it: that is the current contract
   of this command, not a proposal.
3. `verify` reads the envelope loosely. It ignores an unknown envelope field and accepts a case-folded one
   (`"KEY_ID"`). It does refuse trailing text.
4. `verify` does not check a trusted key's scope or vendor. A trust entry with `"repositories": null` and the
   vendor `BAD VENDOR` verifies. Serve applies the scope when it decides.
