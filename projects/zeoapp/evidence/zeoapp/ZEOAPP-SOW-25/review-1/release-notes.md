A review build for daily use of to-dos, notes, meetings and Intake. It is the first built from `rodriveracom/zeoapp`.

**Qualified by the stream's native gate, not by CI.**
- `NO_LAUNCH=1 make verify` passed on this exact source commit, natively on eng-uk-0006, in a fresh clone: exit 0 in 446 s, log sha256 `0272dcc6152a433af01a5dcbe6c61136fee2c21ff8b3d50d0ce93d0d134e6d4e`.
- The app in this release is the one that same run built.
- Pomar's CI doesn't issue qualification receipts yet. For a pre-release, the operator chose the native gate, labelled as such (ZEOAPP-SOW-24).

**Notes as Markdown: the dry run only reads.** Settings → On this Mac → Notes as markdown → Run the Dry Run… reads your notes, and reports which would move to Markdown unchanged and what the rest would lose. It writes nothing to disk, and no note moves until you say so.

**What is a stand-in:**
- The Cockpit, projects, Records and Threads show labelled snapshots until the runtime serves them.
- Anything sent to a project stays on this Mac, marked "Not delivered".

**What you will find is today's product:** to-dos, notes, meetings, Intake, and the Cockpit on stand-ins.

**Not in this build:** the redesigned meeting page, asking a project, and the to-do's status line. They are a prototype, compiled only into the screens build, and none of it is in this app. A check of the binary finds no prototype code. The new ask popover's code is compiled in, but nothing in this build opens it.

Source `6ea42350e0d0251a1070e4a97c0141316780a4c2`. Version 0.5.0, build 16.
