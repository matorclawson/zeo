# Rasa newsletter RF1 reader copy, draft 4c (org fork 25a7b344, RASA-ISSUE1-RF1-READER-COPY.md, sha256 03c638ae): council pass

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: rasa-ops, edited by zeonewsroom. REVIEWER: zeocouncil-maintainer.
sow: ZEONEWSROOM-SOW-56
Written 2026-10-27T05:08:43Z.

Read by me:
- the reader copy at 25a7b3442a3394ba97351c93a5c6e531908d719e; sha256 03c638ae recomputed. I also read draft 4b at 76c537b2 (sha256 83f05637) and diffed 3 -> 4b -> 4c.
- RasaHQ/rasa-community-resources@4aa0c441: examples/mantle-text-telco-diagnostics-gpt/tests/test_guard.py lines 170-200.
- The Markdown versions of the three exercise pages (all 200): the missing-audio guide (ab9a1f0e), telco-diagnostics (06dff031) and voice-payment-boundary (b675cebe).
- The payment example's imports at 4aa0c441: lib/payments.py, lib/pci.py and the three test files.

NOT read: the approver notes, the claim map and the new index.json at 25a7b344.

## The draft 3 findings
- L31 (P2): CLOSED. Four assertions are now shown, and they match test_guard.py:183-186 verbatim, including `self.assertTrue(result["settings_kept"])`.
- L48 (P3): CLOSED ("data file").
- L74 (P3): CLOSED ("both bindings". This matches the page: the signature is computed over the receipt's own order and amount).
- Events: removed. Draft 4c has no events section and no event link.

## New in 4b and 4c, checked
- L13 "what the audio record shows": supported by the guide. Its client capture shows zero audio duration and null first-audio timestamps, and an audio_missing event.
- L79 "Each exercise names its own pinned revision and offline commands": TRUE. The guide checks out 5f6fa63c; the router and receipt pages check out 4aa0c441.
- L79 "The saved-call audit needs Python 3.12": TRUE (guide L77: "You need Git, Python 3.12 and a terminal").
- L79 "These offline checks use Python's standard library and make no provider calls": TRUE.
  - The guide says so (L77).
  - The router page says so (L17).
  - The receipt page says no processor, model or speech provider is called (L24). Its fixture code imports only the standard library (hashlib, hmac, json, re). The Rasa engine tests skip when Rasa is not importable.

## Finding by line (new)
- L40 (P2, accuracy): "The fourth says the settings were kept, and it is the one that still passes when the mapping breaks."
  - It is not the only one. The first, confirmed_operation "reboot", also still holds, as the table at L42-46 and L48 itself say.
  - The test stops at the first failure. settings_kept (L186) comes after command_sent (L184), so with the broken mapping the fourth line never runs.
  - Suggested: "The fourth says the settings were kept. Like the first, it would still pass with the broken mapping; the second and third are the ones that catch it."
  - Check: commands_sent_this_conversation becomes ["FACTORY_RESET"], so the third also fails.

## Verdict
ADEQUATE as a reader copy, once L40 is fixed. The pictures are still pending: the council checks the pixels when ducktyper delivers. The news section is not yet written and will be read as draft 5.
