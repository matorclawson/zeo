# The reference sheet for the three moments (adviser note r14 §8.1)

**What this is:** Apple's and Cultured Code's own published screens for the jobs in r14 §4.4. It comes before anything is built. Each moment lists:
- what the reference shows;
- what it leaves out;
- the rules ZEOAPP's prototype takes from it.

The prototype's captures will sit beside these images. Anything ours has and theirs doesn't must earn its place in writing (r14 §4.3).

**Sources, as published:**
- **Notes, with a call recording and its transcript,** and **Notes with highlights:** the images on the Notes User Guide's welcome page, <https://support.apple.com/en-ca/guide/notes/welcome/mac> (assets `40d54ad6…` and `84653af7…`, confirmed on that page on 2026-09-28).
- **Writing Tools on a selection in Notes:** the image on the macOS User Guide's Writing Tools page, <https://support.apple.com/en-ca/guide/mac-help/mchldcd6c260/mac> (asset `1ed59815…`).
- **Things 3:** Cultured Code's published Mac screenshots, filed in [ZEOAPP-SOW-14's evidence](../../ZEOAPP-SOW-14/things-reference/).

## 1. The meeting page, beside Notes

| Notes: a call recording and its transcript | Notes: a document |
|---|---|
| <img src="apple-notes-recording-transcript.png" width="460" alt="Notes, a call recording with its transcript open in a trailing pane"> | <img src="apple-notes-highlights.png" width="460" alt="Notes, a note with a date line, a large title and body text"> |

**What Notes shows:**
- **The note is the page.** It has a quiet date line, a large bold title, then body text with no border, box or focus ring. The text sits straight on the window's background.
- **The recording lives in the note** as one compact card: its name, date and length, back-15, play and forward-15, and a two-line preview of its summary.
- **The transcript opens as a trailing pane** only when wanted:
  - speaker turns in plain text, with the current phrase in bold;
  - a large time readout, and playback at the pane's foot;
  - the pane closes with ×.
- **The toolbar holds glyphs only,** grouped: format, checklist, table, attach, markup and Writing Tools, then share and more. No glyph has a text label, and no shortcut is printed.

**What Notes leaves out:**
- a line explaining how the page works;
- a bank of bordered buttons;
- a permanent split between notes and transcript;
- anything about where the note is stored or in what format.

**The rules the prototype takes from it:**
1. Title, one quiet line of metadata, then the notes: borderless, in a reading column.
2. The recording is one compact card in the page. The transcript opens in a trailing pane from a toolbar glyph, with playback at the pane's foot.
   - *This differs from r14 §4.4.1's wording,* which puts playback in the toolbar. Notes doesn't, and §4.3 asks us to follow the reference unless we can justify the difference.
3. The toolbar is glyphs only, and every glyph's name and shortcut is in its hover and in the menus.

## 2. Asking zeoapp to act, beside Writing Tools

<img src="apple-writing-tools-on-selection.png" width="640" alt="Writing Tools on a selection in Notes: a popover anchored beside the selection">

**What Writing Tools shows:**
- **A popover anchored at the selection's edge,** with its arrow pointing at the selected lines. The selection keeps its ordinary highlight.
- **One field at the top,** "Describe your change". Below it:
  - two prominent choices, Proofread and Rewrite;
  - lists of plain rows, each a glyph and a word.
- **The page behind stays as it was:**
  - the title bar shows the note's title;
  - a centred, quiet date line sits over a large title;
  - tags appear as coloured text.

**What Writing Tools leaves out:**
- any repeat of the selected text inside the popover;
- a sheet, a page title or a footer;
- an explanation of what happens next.

**The rules the prototype takes from it:**
1. **Asking is a popover at the selection,** never a sheet or a page.
2. **The popover opens on its field,** "What should zeoapp do?".
   - *Where it differs from r14 §4.4.2:* the passage appears once, on one quiet line, because r14 asks for it. Writing Tools shows none, so the prototype must earn that line. The case for it: our popover sends the passage somewhere else, where Writing Tools edits it in place.
3. **The destination is one small token** (the project), which he can click to change. **No seat.**
4. **One prominent action:** Send, ⌘↩.

## 3. Coming back to the to-do, beside Things 3

| Things 3: an open to-do | Things 3: Today |
|---|---|
| <img src="../../ZEOAPP-SOW-14/things-reference/5-checklists-mac-2.png" width="460" alt="Things 3, an open to-do: title, notes, checklist, and three glyphs"> | <img src="../../ZEOAPP-SOW-14/things-reference/2-today-mac.png" width="460" alt="Things 3, the Today list"> |

**What Things shows:**
- **An open to-do is one card, lifted off the list by a soft shadow.** Inside it:
  - the checkbox and the title;
  - the notes as plain text;
  - the checklist, as rows with hairlines between them;
  - three quiet glyphs at its foot (when, tags, deadline), with no words.
- **The list around it stays calm.** A date on a row is a small grey token.

**What Things leaves out:**
- a box around the notes;
- a label on any control;
- any history of the to-do.

**The rules the prototype takes from it:**
1. **The open to-do is a lifted card, not a tinted panel.**
2. **Notes are plain text.** Empty, they are one line with the placeholder "Notes".
3. **Its state from the runtime is one line with one action,** for example "Ready for review · PR #219" with **Review**. Sent, delivered and seen go under a collapsed **Activity**. Things has no counterpart for this line, so it has to earn its place. The case for it: a to-do that zeoapp is acting on has a state the operator needs at a glance.
4. **Any other control is a glyph at the card's foot,** as in Things.

## 4. What comes next

The prototype's captures of each moment, in every state and both themes, will be added here beside these images, each with its own list of differences.
