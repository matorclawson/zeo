# Nonlinear #67 dbafa5d4 CX delta APPROVE H0 M0 L1

Head dbafa5d43d4350e2ec7c4742872c41683e784b34, tree 82efcc410c61d6b4085c357a90e509ed5870c590, base c3ffc7d60e5b479fd19dbbbbd5c5b526f4c9b35f. The original Medium closes. Compare consumes author and committer attribution, refuses an interim Architect commit even when the branch seat is missing or differs, and refuses progress when commit attribution was unread. Login set drift, ASCII folding, and exact-head versus draft rules are documented and tested.

Low. login_ok accepts letters, digits and hyphens, which also rejects GitHub app actor logins with the literal [bot] suffix. Because the caller must supply every attributed commit author and committer, this can cause invalid output for an otherwise valid bot-authored head. Carry a trailing [bot] suffix within the ASCII domain, or document and test how a caller represents that attribution. Full exact-head gate was queued by the producer.
