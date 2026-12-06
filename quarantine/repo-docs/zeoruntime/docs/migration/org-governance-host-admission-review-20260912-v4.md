**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent protected org hook entrypoint review v4

This follows [v3 caller review](org-governance-host-admission-review-20260912-v3.md)
and preserves all prior findings and evidence boundaries. Exact reviewed org
source: `052661d368743224bbf87aa16ef9b953727b39b8`.
Reviewed the complete proposed entrypoint, complete eleven-case startup instrument,
and `REVIEW-v7-proposed-entrypoint.md`. This review did not execute candidate
code or change an active hook, installation, Git configuration or remote.

**Verdict: no blocking source finding in the proposed entrypoint or instrument
within the declared trusted system-binary, invoking-UID and quiescent-installation
boundary.** The new entrypoint addresses the ambient shell-startup gap left open
by v3. Exact isolated startup results, Darwin receiving results and actual selected
hook invocation remain separate evidence; source review does not invent them.

## Exact bytes reviewed

| Artifact | Observed frozen identity |
| --- | --- |
| `tools/hooks/pre-push-entrypoint-v1.sh` | Git mode100644; blob `963cba994e7fb806ff90f58b6edd3c29528626fd`; SHA256 `e7c7c20d82c91894810b81f47d0c6b9e3c6bb6eb818354bf7362ed17af8536b3` |
| `tools/stream-instruments/org-go-only-pre-push-v1/qualify-entrypoint-v1.sh` | Git mode100644; blob `dbe12cc96c781b4ee7fa634710cb51dc65d65692`; SHA256 `54133c71017c48a3eba6a60c3def1ace545356b914a798be270d275c5dba5d79` |
| Required installed v7 wrapper | Literal SHA256 `6e6922466fe72284a704bb342df4f8f87d56309fda6b3f878ca7e609d0ddc8c2` at the fixed private wrappers path |

The first two hashes were independently computed from Git object bytes using a
trusted hashing tool. Their data mode means neither artifact's presence selects
or executes an active hook. Receiving installation must preserve exact proposed
entrypoint bytes while explicitly assigning the intended executable mode.

## Startup and custody descent

At entrypoint line1, the kernel shebang selects absolute /bin/bash with -p.
Before any PATH lookup or repository read, line5 executes absolute /usr/bin/env
with -i and only explicit HOME, fixed system PATH and LC_ALL=C. It launches
absolute /bin/bash with --noprofile, --norc and -p around a literal command body.
The original two arguments remain separate values; standard input is inherited.

The installed platform manual independently supports the startup mechanism:
[local Bash manual](/usr/share/man/man1/bash.1:7725) describes privileged mode
excluding ENV/BASH_ENV startup files, inherited environment functions and imported
SHELLOPTS. The second shell's explicit empty environment also removes interpreter
configuration from downstream tools such as Darwin's shasum. This is actual
startup protection, not sanitation that occurs after an ordinary Bash startup.

The literal body checks argument count, real/effective UID equality, absolute
canonical invoking HOME and HOME ownership. It validates private canonical owned
pin-root and wrapper directories, then a fixed regular nonsymlink owned mode0700
executable wrapper. It hashes the wrapper against the literal reviewed v7 digest.
All platform/ownership/hash/Git tools are absolute system paths.

The first repository observation occurs after those pin checks and is only an
absolute, controlled Git rev-parse for the checkout root. The entrypoint refuses
a wrapper inside that checkout. It then executes absolute protected-startup Bash
on the verified private wrapper, forwarding the original arguments and stdin.
No checkout tools/hooks file, PATH-discovered wrapper, interpreter fallback or
installation command is selected. The existing v7 helper pin, complete input
preflight and exact remote-base checks remain downstream unchanged.

HOME remains an explicit invoking identity and private installation locator; it
is not a source of new approval. The existing trusted-UID installation contract
must establish custody of its ancestors, pins and executable bytes. Repeated
mode/hash/path checks do not claim atomic protection against hostile same-UID
replacement. The worker review explicitly excludes OS loader injection and
untrusted system binaries; shell code cannot establish those prerequisites.

## Eleven-case instrument descent

The instrument verifies exact proposed entrypoint and wrapper hashes plus the
received helper digest. It restricts itself to the existing isolated Linux venue,
refuses exposed forge/SSH credentials and host socket/mount indicators, and creates
fresh per-case homes/repos. Each fixture contains real commits, actual private
v7/helper copies and the exact pin record. It copies the proposed entrypoint
bytes to an executable file and invokes that file directly: the kernel applies
the real -p shebang. It does not replace this with a convenient bash invocation.

| Success cases | Refusal cases |
| --- | --- |
| clean; BASH_ENV; ENV; imported exec function; hostile PATH; all hostile settings combined | wrapper drift; wrapper symlink; missing wrapper; helper drift; wrapper inside source checkout |

Hostile startup programs create a concrete marker and exit71 if executed.
Each case requires the marker absent, exact expected exit and diagnostic, original
HEAD unchanged, and the actual Git index's before/after SHA256 records equal.
The hostile PATH contains candidate replacements for shell, env, Git and stat/
identity/hash tools. The imported exec function targets the earliest shell
command. Drift cases modify the real private copies after installation. Complete
input/output/exit/index evidence remains in the fixture directory.

These are meaningful actual-entrypoint assertions. Linux results will establish
that venue's startup behavior, not Darwin kernel/shebang or installed-hook
behavior. The separately proposed receiving sequence correctly retains those
steps and preimage rechecks.

## Evidence advancement since v3

I statically compared `qualify-v4.sh` at org `5fb56221` with the v3 instrument:
all27 cases remain; the only substantive addition records the actual index path
and requires equal before/after index digests, including expected refusals.
This directly supplies the instrument requested by v3.

The Principal reports full product gate success at
`856fd733d8e0f68b422240d87cccbd0906ffc812` and all27 wrapper cases passing with
index equality and absent filter canary, after reading and independently
reverifying the complete signed results. Wrapper request:
`5e8b6ed3626a5037b14dc57dbef5392c68512778f3a4d8667539c2dbc4f4825d`;
plan `092983d5dc2a01f644ad201a9d44d60535a8724800b00cef77e29128608e3252`;
log SHA256 `5a8855d2a2ab41256eb23ca27854bdc7ccd24974ee4b28869dc824bad90a3514`.
These are explicitly Principal-reverified observations, not executions performed
by this reviewer.

Under SOW29's finite private host admission, the Principal further reports the
received Darwin helper SHA256
`67c32c2f9910e30f28ecaf328efbcd251c7747aebd649a623d5af877293e662c`
and exact v7 wrapper were installed, then the actual org range dfa22→af0bcb7d
passed and a wrong local HEAD refused with HEAD/index unchanged in both cases.
Receiving valid log SHA256:
`474fa3e3b071a3357ffa66fd63ee2a31eced37172468f6a338000a4ca82b8a34`;
non-HEAD log SHA256:
`210cbd818fdc3213c343d7f3f91d32646ff631d32c44d41eddaf5e192af0b073`.
Those observations qualify the already admitted private invocation. They do not
retroactively qualify this new entrypoint or select it as the active Git hook.

The remaining ordered work is the pinned isolated eleven-case plan, independent
receipt review, finite Darwin receiving admission for these exact entrypoint
bytes, and separately adopted fixed-path replacement with immediate preimage
verification and preserved recovery bytes. Only an observed actual selected-hook
invocation can close that consumer's migration.

