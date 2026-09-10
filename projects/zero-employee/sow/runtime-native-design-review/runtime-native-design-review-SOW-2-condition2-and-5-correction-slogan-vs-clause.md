---
sow: runtime-native-design-review
n: 2
schema_rev: 17
project: zero-employee
genre: sow
status: FINDING
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-design-review-SOW-1-independent-review-of-sow10-sow11-composite.md
restaufwand: 11
done_when: "This rev's corrected condition 2 and condition 5 text stands as the chain's current word; SOW-1's original condition-2/condition-5 wording is superseded (not deleted) by this rev; Master's routing message is quoted verbatim in body s0 as the SOW-chain record of the disposition, satisfying the channel-discipline rule that a decision affecting this review lives in the SOW, not only in chat"
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 coordinator message, received mid-task: review accepted, conditions 1/3/4 routed unchanged, condition 2 named as an overstatement (reasoned from RULING-433 s1's slogan sentence rather than its own qualifying second sentence) requiring a correction rev, condition 5 named as mandating a platform-specific mechanism (fexecve) by assumption rather than stating the requirement outcome-shaped"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 32918acb4d0c367df2ca9a4a6e7fa005a5c717e5
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
ledger:
  - claim: condition2-overstatement-conceded-and-corrected-against-the-rulings-own-exception-clause
    state: SELF-CORRECTION
    commit: none
    check: "none - a self-correction record, not a runnable check. SOW-1's condition 2 and its s3 Finding B text treated ANY in-guest report as unsound attestation, citing only RULING-433 s1's first sentence ('Nothing inside the guest may attest the guest'). The ruling's own second sentence, quoted in full in body s0 below, states the actual rule: an in-guest artifact is not evidence UNLESS produced by a principal the candidate provably cannot become - an exception, not a categorical bar. Master caught, and this rev concedes without qualification, that SOW-1's condition 2 taken literally would reject the protected root runner this same review's own obligation-1 answer (s2 of SOW-1) endorsed as sound - a self-contradiction. Corrected condition 2 is restated in body s1 against the exception's actual test (name the principal, prove the candidate cannot become it, name the test), not a blanket prohibition inferred from the title."
    gate: "none - self-correction, verified by re-quoting RULING-433 s1's exact two sentences in body s0 and cross-checking SOW-1's own s2 (obligation 1) against SOW-1's own s3 condition 2 for the contradiction Master named"
  - claim: real-finding-inside-condition2-preserved-narrowed-to-the-exceptions-actual-precondition
    state: FINDING
    commit: none
    check: "none - body s1 restates the genuine SOW-11 s4 step-3 ambiguity ('host-observable absence') narrowly: the unsound reading is specifically an in-guest self-report produced by, or reachable/tamperable through, a principal the candidate CAN become (uid-shared with or otherwise influenceable by zeobuild) - that reading fails the RULING-433 s1 exception's own precondition, not the slogan. A report from an independently-verified, candidate-provably-cannot-become principal (the same protection class as the root runner) is a permissible, exception-satisfying shape, PROVIDED the composition requirements in body s1c (protected pre-candidate provisioning, sealed configuration, no respawn path, bounded endpoint tests, all explicit) are met - none of which SOW-11 currently states explicitly for the RPC-v2 absence check specifically."
  - claim: condition5-fexecve-mandate-withdrawn-restated-outcome-shaped
    state: SELF-CORRECTION
    commit: none
    check: "none - self-correction. SOW-1's condition 5 named `fexecve` (or 'the platform equivalent') as the required mechanism for TOCTOU-safe candidate-artifact execution. `fexecve(2)` is a Linux/BSD POSIX interface; Darwin/XNU (the guest OS, confirmed macOS 14.8.7) does not implement it - this review is not aware of a direct fexecve equivalent shipped in the Darwin syscall surface. Naming a specific interface by assumption, on a platform this exact chain has already been burned by assuming things about (the Apple-OpenSSH-fork finding, SOW-10 s2), is the same class of error being corrected in condition 2, applied to a different clause. Corrected condition 5, body s2, states the requirement outcome-shaped: prove verified bytes cannot be substituted through the ACTUAL macOS-supported execution path in use, naming protected immutable staging as an explicitly acceptable equivalent mechanism, not a weaker fallback."
    gate: "none - self-correction; the absence of fexecve on Darwin is stated as this review's own current understanding, not independently verified against Apple's syscall documentation this session - named as itself a HYPOTHESIS in body s2, settling test named"
  - claim: conditions-1-3-4-and-verdict-stand-unchanged-cited-not-relitigated
    state: FINDING
    commit: none
    check: "none - conditions 1, 3 and 4 from SOW-1 s1, and the ACCEPT-WITH-CONDITIONS verdict itself, are ROUTED UNCHANGED per Master's message (quoted body s0) and are not re-argued in this rev - re-litigating a settled disposition would itself violate the orient-in-the-decided-state discipline this correction is already an instance of getting right. Body s3 cites them by reference only."
---

# SOW-2 — Correction rev: condition 2 restated against RULING-433 s1's own exception clause; condition 5's mechanism-mandate withdrawn

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING (lifecycle: SELF-CORRECTION)

**Supersedes** SOW-1 in this same chain (append-only; SOW-1's own bytes stand,
annotated by this correction, not deleted, not rewritten). Binds
`operator-runtime-restoration`. **Same boundary as SOW-1: review only. No
code, no `go test`, no host mutation, no guest lifecycle command, no probe
against the proof VM. This remains an independent design review and is
still NOT a Sparring verdict** - Runtime Sparring is retired and absent and
is credited with none of this correction either.

## 0 — Master's routing message, quoted for the record (channel discipline)

Per this project's own rule that a decision affecting a filed SOW belongs IN
the SOW chain, not only in chat, the operative clauses of Master's
coordinator message are recorded here rather than left to a transcript a
resuming Claude would not read.

**Disposition:** "Your review is accepted and four of its five conditions
are routed unchanged. Condition 2 is an overstatement and needs a correction
rev. The error is not only yours - I quoted the same truncation to the owner
with added force." Conditions 1, 3 and 4 "stand as written and are routed
unchanged." The verdict (ACCEPT-WITH-CONDITIONS) stands; only condition 2's
reasoning and condition 5's mechanism change.

**RULING-433 s1, in full** (this review's own earlier read had access to
these same bytes and quoted only the first line - the error is not a missing
citation, it is an incomplete one):

> **Nothing inside the guest may attest the guest.**
>
> Once untrusted candidate code executes inside the VM, no artifact produced
> inside that VM is evidence about the run **unless it is produced by a
> principal the candidate provably cannot become.**

**The method note, kept because it will recur:** both this review and
Master's own earlier message to the design's owner reasoned from the
remembered slogan (the bolded first sentence, which is genuinely the part
that is memorable and gets repeated) rather than the qualifying second
sentence sitting directly beneath it. This corpus's own standing rule -
*a precedent reached for by name is an instrument; its bytes are the
ground* - covers exactly this case, and a ruling's own headline is as much
an instrument subject to that rule as any external citation. **Quote the
operative sentence, not the heading.** This review failed its own stated
method on this one point, and names it plainly rather than folding it
quietly into the correction, per this corpus's own SELF-CORRECTION
discipline.

## 1 — Condition 2, corrected

**SOW-1's original condition 2** ("State explicitly, and only accept the
sound answer... a host-external dial-and-expect-refusal, never an in-guest
self-report relayed to the host") and its supporting s3 Finding B text
treated **every** in-guest report as unsound attestation. Taken literally,
this rejects the protected root-runner result collector that this SAME
review's own s2 (obligation 1) endorsed as the correct answer to a
DIFFERENT question - an in-guest process (the root runner) reporting the
candidate's kernel-delivered exit status is exactly the shape RULING-433 s1's
own exception describes: a principal (the root runner, `zeoctl`-invoked,
immutable, root:wheel-owned) the candidate provably cannot become. **SOW-1
argued from the slogan and did not apply its own exception clause
consistently across its own two obligations. That is a real self-
contradiction, correctly caught, and conceded without qualification.**

**Corrected condition 2, replacing SOW-1's wording:**

> **Name the actual trust boundary and its test obligations for whatever
> produces the RPC-v2-absence fact - which principal produces it, why the
> candidate provably cannot become that principal, and what test
> demonstrates that** - not a blanket prohibition on any observation that
> happens to originate inside the guest.

This decomposes into two compliant shapes, either of which satisfies
RULING-433 s1's exception, and one shape that does not:

**(a) Host-external.** The host, from OUTSIDE the guest, directly attempts
the connection (no guest-resident principal participates in the observation
at all) - trivially satisfies the exception because there is no guest-side
attestor to distrust in the first place. **But per Master's point 3, this is
not automatically sufficient on its own terms** - see s1a below.

**(b) In-guest, by a principal the candidate provably cannot become.** An
in-guest report is permissible if it is produced by a principal with the
SAME protection class this review's own obligation-4 answer already demands
of the root runner: distinct, non-`zeobuild` UID, DAC-verified unreachable
and unsignalable by the candidate, immutable and not candidate-writable -
**provided the composition requirements in s1c below are also explicit and
verified**, because a correctly-protected principal checked at the wrong
TIME, or without covering the right SURFACE, still fails the design's actual
need even though it satisfies the exception's identity test.

**(c) What remains unsound - the real finding, kept, narrowed to its actual
precondition.** An absence check produced by, relayed through, or otherwise
dependent on a principal the candidate CAN become or influence - e.g., a
check run as `zeobuild` itself, or one whose result path is writable or
signalable by `zeobuild` before the host consumes it - fails RULING-433 s1's
exception on its own terms, **not because it originates inside the guest**,
but because the specific principal producing it is not one the candidate
provably cannot become. SOW-11 s4 step 3's "host-observable absence" phrase
does not currently state which principal (if any, beyond the host itself)
produces or relays that fact, and until it does, **this specific,
narrower** reading stays open and unresolved by SOW-11's own text - this is
the genuine finding SOW-1 was reaching for, stated now against the correct
clause instead of the slogan.

**s1a - host-external probes need named-interface, named-endpoint,
persistence proof, not a single refusal.** Per Master's point 3: a refused
connection or a transport timeout from one probe is not proof that every
root-RPC path is closed, nor that it stays closed. A compliant host-external
answer must name: the real supported interface actually used (e.g. a direct
vsock dial via Tart's own host-side API against the guest's CID, not an
unspecified "connection attempt"); the exact candidate-reachable endpoint
set it covers (RULING-436 s2's own measured set - CID 0/2/3, port 8080 - not
merely one of them, and not merely the one this design's own SOW-06/07
history happened to name); and a persistence argument (no `KeepAlive`-style
respawn path reopens the same endpoint later without the check re-firing -
this review's own SOW-1 s3 Finding C(ii) already raised the 7200-second-
window version of this same requirement and it folds in here rather than
standing as a separate item).

**s1b - the in-guest shape's composition requirements, all explicit, all
verified, none assumed from adjacency.** Per Master's point 3: protected
pre-candidate provisioning (the check runs and is trusted only in the window
before any candidate byte exists on the guest - matching the existing
sequence's own step ordering, SOW-11 s4 steps 1-4); inspection via an
independently verified controller (the checking principal's own protection
is proven by the SAME DAC/uid tests obligation 4 already requires of the
root runner, not assumed by analogy); sealed configuration (the fact being
checked is itself pinned at template-seal time where possible, per
RULING-433 s7's "seal after identity" philosophy, rather than re-derived
freshly and trusted each clone); no respawn path (as s1a); bounded endpoint
tests (the same named-interface, named-endpoint discipline as s1a, whether
the observation is host-external or in-guest). **Every element of this list
must be explicit in whichever design text closes this condition - none of
them may be assumed true because the general design "sounds careful"
elsewhere.**

## 2 — Condition 5, corrected

**SOW-1's original condition 5** required the new candidate-artifact-path
digest recheck to use `fexecve` "or the platform equivalent" so that
verification and execution bind to the same open file descriptor rather than
a re-opened path. **`fexecve(2)` is a Linux/BSD POSIX call; this review has
found no evidence Darwin/XNU implements it or a direct equivalent** -
naming it as the required mechanism risks mandating something that may not
exist on the actual target platform, which is the same class of error
condition 2 was corrected for (assuming a fact about a specific platform/
fork without checking it against THIS one - the same lesson SOW-10 s2 itself
already drew from the Apple-OpenSSH-fork finding, now caught recurring in
this review's own text rather than the reviewed design's).

**Corrected condition 5, replacing the mechanism mandate with an outcome:**

> **Prove that verified bytes cannot be substituted through the ACTUAL
> macOS-supported execution path in use, by whatever mechanism that
> platform actually offers** - an fd-bound exec primitive if one exists and
> is used; **protected immutable staging is an explicitly acceptable
> equivalent** (verify the artifact, then move or bind it into a location
> the candidate cannot write to and that nothing between verification and
> `exec` can retarget, before invoking it) if no such primitive exists or is
> not the mechanism actually chosen. **This does not weaken the TOCTOU
> requirement** - the design still owes proof that no substitution window
> exists between verification and execution; it only stops this review from
> mandating a specific syscall by assumption rather than by confirmed
> platform support.

**HYPOTHESIS, named rather than left implicit:** this review's own claim
that Darwin lacks `fexecve` is itself stated from recollection, not from a
citation fetched this session - exactly the discipline this whole
correction exists to enforce, applied honestly to itself. **Settling test,
low-cost, no guest access needed:** confirm against Apple's published
Darwin/XNU syscall table (or `man 2 fexecve` behavior on the actual guest
build once reachable) whether an fd-bound exec primitive exists on this
platform at all; if one does, condition 5's "actual macOS-supported path"
language already accommodates using it, and only the MANDATE (treating it
as the sole acceptable shape) was ever the defect.

## 3 — Conditions 1, 3, 4 and the verdict: unchanged, cited not relitigated

Per Master's explicit routing, these stand exactly as SOW-1 s1 wrote them
and are not re-argued here:

- **Condition 1** (SOW-1 s3, Finding A) - the `runner.go:383` `v1`->`v2`
  rename and the presence->absence polarity flip must land as one atomic
  change. Master independently verified the bytes and named this "the kind
  of finding an independent review exists to produce." Stands as written.
- **Condition 3** (SOW-1 s2) - scope the descendant-lifetime barrier by
  build-user UID, reusing this codebase's own existing RULING-433 s5.2-
  compliant mechanism, not the weaker `killpg`. Stands as written.
- **Condition 4** (SOW-1 s4) - add the alternate-authentication-path closure
  test and the `PermitTunnel no` confirmation+test to SOW-11 s6's seven.
  Stands as written.
- **Verdict: ACCEPT-WITH-CONDITIONS.** Unchanged. Only condition 2's
  reasoning and condition 5's mechanism-mandate are corrected by this rev;
  the overall disposition on the SOW-10+SOW-11 composite design is not
  reopened.

## 4 — What this correction does not do

It does not reopen SOW-1's obligation-1, obligation-3, or the independently-
reproduced TOCTOU judgement on `runner.go:93-94` - none of those were named
as defective by Master's message and none are re-examined here. It does not
touch code, config, accounts, keys, sudoers rules, or `sshd` state. It does
not run `go test`, mutate the host, issue a guest lifecycle command, or
probe the proof VM. The only writes this rev makes are this file and its
own commit.

## 5 — Restaufwand (unchanged from SOW-1 s8; none of it is this correction's to close)

Carried forward verbatim from SOW-1 s8, items 1-11, with item 1 now
partially answered (Master's routing IS the ruling on conditions 1/3/4 and
the verdict; item 3's own text is now the corrected s1c above) and items 2
and 7 restated per s1/s2 above rather than closed - none of the eleven items
becomes this stream's own outstanding unit; they remain Master's,
Principal's, or a later implementation rev's, exactly as SOW-1 s8 already
stated of all eleven.
