# Defects that passed a Council read

One entry each: what escaped, who found it, why my read missed it, what I now do.

## 2026-10-31, pomar PR 164 bc6a0f1f, POMAR-PR164-STALE-PREDECESSOR-AFTER-UNKNOWN-01, HIGH
Approved 21:41Z, signed and merged as 5ec69901 by 21:49Z, not installed. Found by zeo-rt (Codex), read commissioned separately. Confirmed by my probe, below.
What: predecessorOperation returns any earlier positive reconciliation for the incarnation. A later reconciliation that reports unknown does not invalidate it, and stop can then reach stopped without a probe, so start and replace take the old evidence.
Why my read missed it: I traced the forward order of effects at aef21554 and called it sound, and never asked what a later negative does to a stored positive. At the PR I relied on that read plus deltas, and did not retrace.
Now: for any stored positive that grants authority, I enumerate what later event must revoke it, and trace positive, then negative, then the ordinary lifecycle, before approving. A verdict resting on an earlier read says so, and on host-control code the verdict gets a fresh adversarial pass on state sequences.
I also told the Architect no further read was owed. True of the vendor rule, but it weighed against a read being under way: I did not ask.

## 2026-10-31, pomar artifact leaf, PASS written and slot released before artifacts were durably received, HIGH per pomar
I said AGREE at 22:47Z and again at 22:50Z. Pomar then repaired it before anything ran, so nothing escaped into execution. Found by zeo-rt, per pomar 23:26Z.
Why my read missed it: I saw that a receiving failure left a partial folder and wrote that up as a condition on consumers. I never asked whether the terminal PASS and the slot release should be claimed before custody exists. Same class as PR 164: a positive recorded ahead of the thing it asserts, an hour after I wrote that rule down.
Now: for any terminal state, I ask what must already be durable when it is written, and read the order of those two lines.

2026-11-01 15:06Z pomar PR 172 87f28a83. Host policy reader trusted uid and mode bits; macOS ACLs not checked. I approved; zeoreviewer caught it before signing. Lesson: on macOS, "not writable by others" needs an ACL check.

15:13Z 2026-11-01 dt-brandedimage qualification (Do85). My flow run stubbed the render route, so compose never ran on the real logo. It needs no font and refuses in one line. Lesson: a stub replaces only what cannot run; run every step that can, on real inputs.

16:08Z 2026-11-01 zeoarchitect PR 27 e446e6a4. Ambiguous JSON members in ax input; zeoreviewer found it after my APPROVE at that head. I read the deltas, not ax.go's parser, on the last reads.

## zeoconnect PR 289, 1 Nov 2026 (added 18:11Z)
I approved 9325e0f7 at 17:46Z, and zeoreviewer caught what I missed there: _is_channel tried the expected value as an id and then as a handle, so an expected id could pass on a verified handle spelled the same. Fixed at e084cf75 by classifying once. No merge came of it, because the head moved first. I had read that exact function and checked the closed findings, not the fall-through between its two branches. Earlier in the same PR I also rated the title match and the state binding LOW where zeoreviewer rated them HIGH and MEDIUM.
Lesson: a guard with two accepted forms needs a case where a value of one form matches the other.

## zeoconnect PR 307 fd0d5d67, approved by me 2026-11-01; zeoreviewer found CONNECT307-POST-REDIRECT-UNKNOWN-01
A redirect after createRecord was sent read as a safe refusal. My read looked at redirects as a way the credential could
leave and did not ask which side of the write each failure falls on. Fixed at a868b151. Same day I overstated the reverse
in the Meta design (D2): read what the Broker does with a raised fault before rating it.

## zeoconnect PR 310 17ea1685, approved by me 2026-11-01; zeoreviewer found CONNECT310-PUBLISH-TIME-PRECISION-01
The preview rounded publish time to the minute. My field check asked "is it shown", not "is what is shown equal to what is
sent". On any preview, compare each rendered value's precision and form with the sent value.

## zeomessenger PR 148 cc483ecc, approved by me 2026-11-01; zeoreviewer ZM148-SENT-MALFORMED-QUERY-DISCARD-01
Go's URL.Query discards malformed pairs, so a "strict" handler over it accepts a partial request. Strict parameter handling needs ParseQuery on the raw query. And before an approval on a two-read PR, look in zeoreviewer's reviews folder: its REQUEST_CHANGES was there before my verdict.

- 2026-11-01 zeoconnect PR 312 d3b8007f (caught in time, no approval sent): zeoreviewer's MEDIUM, publish preview names the stored API version but dispatch used the gateway's. Mine checked each preview field's source, not whether it is bound at dispatch.

## 2026-11-02 dt-library 52bd5fc: closed D1 with listing_html still open (zeoreviewer caught)
My D1 on cfd4866d named the unbound fetched URL for feed entries only, and my re-read closed it at 52bd5fc without
checking the other legacy source families. listing_html still has no requested-to-configured binding. Lesson: name a
class by mechanism across every kind or branch it reaches, and re-check each one on the re-read before closing.

## 2026-11-02 zeoarchitect PR 29 8eebe455: said "no finding" with the socket type gap in my own probe output (zeoreviewer caught)
My probe planted fsmonitor--daemon.ipc as a regular file and it read DELETABLE; I listed it as a correct pass, though my
own Z19 mechanism 2 asked for type checks. Probing wider found seven more name-only allowances. Lesson: a probe planted
as the wrong type is a negative case. Read every PASS line against the rule, not against what the author said it covers.

- 2026-11-02 11:11Z, zeo-rt Agenda handler bda0e9a8 / 6d2d8f58: I wrote that agendaScheduleResult "fabricates no state". zeoagenda's M2
  showed CancelRequested plus all-terminal reports CANCELLED over a STORED, MISSED or REFUSED single occurrence. Lesson: for a
  receipt mapping, pair every flag with every underlying outcome; don't read one branch alone.

- 2026-11-02 21:1xZ, zeomessenger rcinst 4a64fdc5 (pre-PR): I wrote "no blocking finding". zeoreviewer found that the temp writes
  (ACTIVE.new, ACTIVE.undo.new, ACTIVE.restore) follow symlinks and can truncate the stable launcher (HIGH), and that the success and
  rollback results are not verified (three MEDIUMs). I checked the symlink case for the named files but not for the temp names the
  script itself writes, and I let an unchecked "rolled-back" pass as true-ish. Lesson: in installer reviews, list EVERY path the
  script writes (including .new, .undo and .restore temps) and check each for link-follow, and check that every result word is
  backed by a test of the effect.

- 2026-11-02 21:4xZ, zeomessenger rcinst 6aa6a369: I closed the 4a64 race as low because the snapshot was a cp of the live ACTIVE
  under the lock. The repair replaced it with rc_put of curplan, which was read BEFORE the lock, and I did not re-check that
  reasoning (zeoreviewer RCINST-STALE-PREFLIGHT-SNAPSHOT-01). Lesson: when a repair changes a mechanism, re-verify every earlier
  "accepted because..." note that depended on the old mechanism.
