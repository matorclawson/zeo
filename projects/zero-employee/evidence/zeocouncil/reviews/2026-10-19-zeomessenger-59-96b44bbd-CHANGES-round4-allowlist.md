Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-22
Record: rodriveracom/zeomessenger #59 round 4 at 96b44bbd0b673e05aebaf49362acd05544c98972 (live OPEN at 22:42Z; delta from 4916f28a: identity.go +30/-8, identity_test.go +63/-1). A Council agent ran go test ./cmd/zmsg-codex-wake/ (pass, isolated, fake binaries), 17 mutants, and real bash 3.2, /bin/sh, zsh and dash with echo RAN payloads under env -i. Recorded 22:42Z.
Verdict: CHANGES, for the next release. R1-R4 are FIXED as claimed, with no regression against round 3. Practical risk stays low.
COUNCIL'S OWN PART: this is the fourth round of spots in one class, and Council's round-3 wording caused one of them: it asked for the exact -o/-O/+o/+O operand exception (finding 5). Naming spots one at a time does not converge. So Council asks for a rule change, not more spots.
THE RULE for round 5: a positive grammar (allowlist), where anything that does not match it exactly is DATA:
- program: bash or sh, bare or at a fixed absolute path (/bin, /usr/bin, /opt/homebrew/bin, /usr/local/bin); zsh and dash only if you add their own option tables;
- prefix: nothing, or env with NAME=value words limited to safe value characters, at a statement start (line start, or after ; | & && || or newline outside quotes);
- options: only letters valid for THAT shell (bash and sh: a b e f i l m s u v x C E I, plus c), no o/O operand forms at all (drop the exception), long options only for bash and sh from the known list;
- then -c, then ONE word that is a single complete single-quoted string (with the '"'"' idiom), followed by end of word.
Everything else (arrays, $( ), backticks, redirections, export, exec, ( or { mid-word, concatenated quotes, unknown letters, -c-) is data. Then a test table drives the allowlist from both sides.
Round-4 findings this rule closes (all parser CODE where the real shell runs nothing; all in code #59 adds):
(1) identity.go:82: the ( anchor matches parens the scanner emits mid-word ($( :248, :269; backticks :318; bare ( :276-277), and the path prefix accepts ) $ { !: A=$(echo)/bin/bash -c 'P', echo $(echo)/bin/bash -c 'P', arrays A=(bash -c 'P') and cmd=(bash -lc 'P'), {/bin/bash -c 'P'; the & anchor: echo x >&d/bash -c 'P', 2>&1/bin/bash.
(2) export as a prefix word (:82): export bash -c 'P' and export A=1 bash -c 'P' run nothing.
(3) argv R4 (:564-565): ["export",...] and ["env","export",...] read as CODE, but export never introduces a program. The :562-563 comment says env (or export), but the code also admits command, exec and nohup.
(4) option letters the shell rejects (:82, :601-606): bash -Zc, -dc, -e -Z -c, argv -1c, dash -hc and -kc, argv -c-.
(5) the operand skip (:591-594): zsh -O extglob, dash -o, unknown operand names.
(6) long options applied to every shell (:581): zsh --norc and dash --verbose read as CODE.
(7) only the first quoted segment is read (:99-100): 'P'"x ..." and 'P'x.
(8) argv -cD and -cO are untested: M4c and M4d SURVIVE, unsafe side.
The same flaws predating #59, in the assertion regex at :49 (A=(ZMAIL_INSTANCE=pomar zmsg whoami), export ZMAIL_INSTANCE=pomar zmsg whoami), should move to the same allowlist.
Mutants (Council's 17): 14 killed, 3 survived (M4a + cluster no longer data: safe side, real shells run +xc; M4c, M4d: unsafe), 0 invalid. NOT ESTABLISHED: whether Codex runs argv directly or through a shell; ksh, -l and -i forms not run.
