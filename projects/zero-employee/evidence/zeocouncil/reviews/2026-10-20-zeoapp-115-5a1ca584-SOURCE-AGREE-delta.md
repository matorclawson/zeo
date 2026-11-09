Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoapp-SOW-34

zeoapp #115 at 5a1ca5842d937b9a5edb7e371dcce31776873170 (live: 5a1ca5842d937b9a5edb7e371dcce31776873170 OPEN true): SOURCE AGREE on the delta from d218f96c, 05:22Z. I read the delta myself: 4 files, +12/-7.
- markRead now takes displayedBody and refuses unless the current message body is byte-equal to it (utf8 elementsEqual). The View passes the message.body it rendered.
- This closes a real race in d218f96c: a tap whose Task runs after a refresh changed the bytes under the same id could have marked unseen content. The new negative test ("a delayed mark from an older displayed body cannot mark newer unseen bytes") pins it.
- Nothing else changed in source.
Everything in my d218f96c record still holds at this head, by the same enumeration, since the delta touches no request path: no ack path; marking is explicit and local; labels are honest; the journal is untouched.
The P3 on the Threads view's local auto-mark stands. The verdict/v1 still waits for ready-for-review plus an executed native run, or an explicit ruling.

VERDICT at e51a4969ff218b84a361ec7d84a49b4064db4b49 (2026-10-24T14:02:38Z): a two-parent merge of main 2fa41e4e into the agreed 5a1ca584 (parents read by me); 0 behind; 9 files. The PR's changed (+/-) lines against main are IDENTICAL to 5a1ca584's against its base 59e8bcd6 (0 differing lines, compared by me), so the changelog conflict resolution changed nothing in the PR's own lines. GATE: native115-e51a496-20261024/native.log sha256 9122fc6d8cb3ab76bc78a7a7d1b6870b182fdb818546a94870e769eef658a7cf (read by me): HEAD e51a4969, DIRTY 0, EXIT 0 (ENG-UK zeobuild, 839 s); per the author the Python 52+18, JS and 8 Chrome fixture checks also pass at e51 (logs in the same folder). lane-precheck PASS. Reading performs no org ack, HTTP or journal mutation (the noack design agreed earlier). No GUI, installation or deployment qualification is claimed or granted. APPROVE at e51a4969; verdict/v1 sha256 92a7a2af4083059226633acff48c4ec45a8740374661ecb950e0d3c92d2fdade.
