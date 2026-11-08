sow: zeo-rt#675 (ask msg-zeo-rt-rt675-7d38-documentary-review). Council DOCUMENTARY review of rodriveracom/org-zeroemployeeorg 7d38976b599d5564f520985acc5fb945a61122e9 (parent exactly 9b1059e3). Verdict id zc-rt675-9b10-7d38-v1.
- 20 files ALL added (+682): SOW-675, DRAFT-native-absence-qualification-receiving-v1 and 18 evidence files. The largest is 6,224 B; no binaries. SHA256SUMS 17/17 covers all but itself; the render17 and render18 wrapper pins are 6/6.
- My review records are published BYTE-IDENTICAL (cmp): …native-v4-absence-api-CONDITIONS.md (3c08220d…, 6,222 B) and …native-qualification-C5-clarification.md (85a4189b…, 2,584 B), declared BINDING over SOW-674's summary. That closes my 9b10 P3-1.
- The draft receiving doc carries C1–C8 and C5 WITHOUT weakening, and is stricter in places:
  - ABSENT is only 0 bytes AND numeric ESRCH 3, after a bound PRESENT read, on a qualified kernel, with two ordered reads agreeing;
  - EPERM, ENOMEM, short or oversized results, unknown errno, malformed identities, an unsupported kernel and context changes are UNKNOWN;
  - selector exactly 1, errno zeroed, buffer exactly sizeof, PRESENT only when pbi_pid == pid; no zero-fill;
  - kern.osrelease, osversion and bootsessionuuid recorded, with the Darwin 27.0.0 target ("observations on 25.6.0 cannot qualify 27.0.0");
  - a different birth is PID_REUSED and a same-birth zombie is PRESENT; bsdinfo birth is checked against kinfo;
  - both UIDs must equal the caller's;
  - GROUP_ONLY coverage, with other-pgrp members not covered and overall UNKNOWN;
  - the full fixture matrix;
  - C5: the poller runs before exit; LIVE then ZOMBIE is required for EACH child (stricter than my "at least one"); stop and join before Wait; the in-wait interval unobserved; any pre-wait error or birth change FAILS; and "No sampled transition means NOT_SHOWN, never a relaxed pass";
  - C8 packaging;
  - an explicit BAN on the legacy arg0/ENOENT behaviour as a new absence witness, which is warranted, since the published darwin-process-identity-v1.py really returns None on ESRCH OR ENOENT.
- "Installed finite steps unchanged": the custody copy is 3fb8a1a6… = every earlier pin, and its two dependencies match their inner pins. The installed copies themselves weren't reachable from this host (P3).
- Readback (observed 16:56:35Z): preflight2 6368 is DONE, normal_release, exit:1; render17 is CANCELLED "cancelled_before_durable_start" (no admission or group); render18 is WAITING on memory_budget. The SOW labels match (render17 NOT_RUN; render18 waiting, with no automatic retry).
- Runtime's SIGINT went only to its own render17 waiter client (pid 22661), after a birth and UID double-check, and the coordinator confirms the cancellation came before admission (info).
- No private bodies; secrets 0; no IPs or key paths. The manifest-not-pinned gap is disclosed, as a future entry requirement.
Verdict: DOCUMENTARY APPROVE at 7d38976b, add-only. Not a native, receiving or source adoption approval. Sent to zeo-ledger directly.
