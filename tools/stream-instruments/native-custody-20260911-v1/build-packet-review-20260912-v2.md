**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Native instrument build packet — revision 2, interpolation correction

PROVES: the reviewed inner build script is encoded through the workflow layer
and hash-checked before the worker shell interprets its variables.
PAID-FAILURE: Principal's review of build-packet v1 found literal `${...}`
inside `su -c`, which Woodpecker may interpolate before shell quoting applies.
proven-at: **UNPROVEN**; static construction/syntax checks only, no CI execution.

This revision supersedes v1 **for execution**. The v1 JSON, source archive,
review and instrument source remain byte-identical historical evidence. The
private sources still bind org `209a24f8a252fd2ed326f2ce1c6dcf4f338be228`;
runtime remains `aff172583c345d01f73814ae89bce17f7aba5679`, image remains
`sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`.
No source/helper fix, dependency change or scope expansion is included.

## Exact revised artifacts

| File | Bytes | SHA256 |
| --- | --- | --- |
| `/tmp/native-custody-instruments-build-20260912-v2.json` | 23632 | `8c1d5134cf5caa9f6b8a09bdc0403bab0a14c9b7649251a742bdedaf5b534fcc` |
| `/tmp/native-custody-instruments-inner-20260912-v2.sh` | 2686 | `70b592578ebf098ce8aa1ebcacc3859adac78ab4ec57bfc652ab82e7a5d17a7e` |
| Unchanged `/tmp/native-custody-instrument-source-20260912-v1.tar.gz` | 13626 | `2297b5ae0409d7b1bd55ae4d8e250b984dba46060f6a9030f8cfd04affcda0ad` |

All files are mode0600. The plan ID is
`native-custody-instruments-build-20260912-v2`. Its canonical JSON body before
the final newline is23631 bytes, expected canonical PlanDigest
`4c41583a0946f78b7ba2386c6e2b887664c85933eeab4d9fd2f3c81678f417d9`.
Principal must confirm the installed runtime's digest as in v1. Preserve these
exact temporary bytes in the private evidence packet before `/tmp` cleanup.

## What changed at the execution boundary

The plan now has **11 commands**, maximum6566 characters. Lengths are
`142,53,6565,6566,5234,116,165,3668,169,87,90`.
No decoded command contains literal `${`, newline, CR or NUL. The first seven
commands retain the exact runtime/architecture checks, archive transport and
archive checksum verification. The private working path is separately versioned
`/tmp/zeo-native-instruments-20260912-v2`.

Command8 writes the complete reviewed inner script from literal base64 to
`build-inner-v2.sh` in that private directory. Command9 checks its exact SHA256
`70b59257…` with strict sha256sum. Command10 transfers ownership of the isolated
checkout and packet directory to `nobody`. Command11 is only:

```sh
su -s /bin/bash nobody -c 'bash /tmp/zeo-native-instruments-20260912-v2/build-inner-v2.sh'
```

The script is decoded only after Woodpecker has processed the plan; its shell
variables therefore are not workflow interpolation inputs. The final `su -c`
string names a fixed file and contains no inner variables. A wrong payload or
checksum fails before invocation. The independently readable `/tmp` script
above exists for Principal review, not for host execution.

Within the inner script, only the private working/output directory suffixes
change from v1. The visible authorized module-cache seed uses the fixed official
proxy and sum database, exact runtime go.mod/go.sum, `go mod download` then
`go mod verify`; the instrument script still runs offline with GOWORKoff and
modreadonly. It still runs as nonroot, checks actual toolchain and absent
credential/mount indicators, prints failure logs without suppressing failure,
cross-builds without Darwin execution, hashes outputs and requires a clean
runtime checkout. Successful copied output goes to ignored
`build/native-instrument-qualification-20260912-v2/`.

## Checks and unchanged limits

The actual written JSON was parsed and checked for command count, lengths,
forbidden control characters and absence of the interpolation token. Its
embedded archive payload was compared to the unchanged archive encoding; its
inner script payload was compared to the encoding of the hashed readable file.
`bash -n` passed independently on the outer command sequence and inner script.
The v1 plan/archive hashes were reread and still match the earlier review.
No build, tests, downloads, credentials, guest lifecycle or signing ran here.

Principal's exact-plan adoption and controller-signed isolated execution remain
required. A passing build will qualify artifact construction only. The actual
guest, all eight R436 custody categories, protected transport evidence and
measured storage admission remain separate. This correction grants no native
PASS and creates no new product command.
