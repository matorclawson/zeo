sow: zeoreviewer-SOW-01

UX advisory: zeoapp#112 at b268d6f2f7408efc476423cd6b96c825c06e6ca3, source SOW33. Council retains C4/final source and native N1. No whole-PR verdict or SIGN.

P2 UX-F1 — recovered feedback is not visible before re-export. In OperatorNewsletterSampleFeedbackView.swift:96, restore sets prepared=request, rendering=nil and text="". At179 the feedback display/editor requires rendering; at206 prepared-only recovery shows export/receipt buttons. The sheet shows target metadata but no recovered feedback text, items or feedback payload identity. After a restart the operator can export a request without inspecting its retained content in this flow.

Show a read-only retained-feedback section whenever prepared exists: original anchor/kind/text, feedback ID and request SHA. Keep original request bytes immutable. Validate restore with distinctive multiline feedback, visible original content/identity and exact-byte re-export on the repaired head. This is a static control-flow finding; native GUI reproduction was not run.

Eight relevant files fully read; all ten manifest file digests and three transport sums match the current bundle. Own source diff check and independent Python slash/LF G6 fixture hash pass. Makefile/CHANGELOG were hash-checked, not a full semantic source review. Native/full gate/GUI/connected/operator checks remain NOT_RUN. The source keeps SAMPLE visible, HTML inert, receipts advisory/mismatch explicit, and approval/send disabled with reasons. Producer-response/addressed history and admitted approval readback remain incomplete. Old App111 screenshots are not evidence for this head.
