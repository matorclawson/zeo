**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD — simpler hash-check command for Principal review

New `plan-v2.json`, file SHA256
`585cf203c76d0b54223234a55b13e66af03262a40da81218198051c3e6261e2c`,
replaces only the plan ID and third command from the unexecuted v1 plan. The
third command uses the Principal's reviewed literal echo form to feed the
unchanged script pin into sha256sum. All source, binary, corpus, script and
bundle hashes remain unchanged from preparation-manifest-v1.json. The actual
input head remains750116e29ac9681347fdeac4d5e81305b50d257b.

The initial review suspected two literal backslashes before n in the decoded
printf format. A subsequent exact JSON string byte inspection found bytes92,110
once before the closing quote: one backslash followed by n. Thus that suspected
cause was not established. No candidate command was executed for the diagnosis.
The simpler echo form avoids escape interpretation entirely while preserving
the intended hash gate. The original plan and its authoring history remain.

The complete source review is at `worktree/REVIEW-v1.md`, SHA256
`2a032f44d06f1314b11d7f1e770763972ec80bb1033a62c2846bdc23778cf7e9`.
The script remains SHA256a3d6c85e18f03c3ebf876beaa8737adb6e3d92b49452ce9c91c9dfe6cd0b6c98;
the230,416,585-byte bundle remains SHA256
72ea29c91265ade817f0b2e4cd62447f0cfe40e35fc06a6fb4f6fe1a26315431.
No plan has been submitted for this corpus-only packet yet.
