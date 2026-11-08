**Created:** 2026-11-02 · **Last-updated:** 2026-11-02 · **Status:** ACTIVE

# Decision: Agenda's reminder sends authenticate through a Runtime-protected service bridge

Asked by zeo-rt at 19:32Z on 2 Nov (msg-zeo-rt-rt-agenda-service-auth-exact-missing-decision-1931-20261102). Messenger confirmed no service principal for zeoagenda exists, so node and seat send or lookup cannot authenticate Agenda's reminders.

Decided: option one. Runtime builds a bounded, protected service bridge that authenticates the exact service, the current grant, the kernel caller, the purpose and the recipient on every send and lookup, then uses the existing mailbox backend. Messenger does not add service credentials now; if a second service needs to send, this is revisited and moved into Messenger. Runtime owns the bridge and the protected grant, credential and profile install; zeoagenda-maintainer writes its adapter against Runtime's auth contract (requester implements, decided 19:13Z). Agenda is not live today; tomorrow at the earliest.
