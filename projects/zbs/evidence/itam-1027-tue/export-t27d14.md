# ITAM class, 27 Oct 2026: A high score can hide a lost digit, so the assistant must know a field's source — every card as text

Exported from `ep-t27-d14.json`, sha256 `a339b6687b682979a305b6057e0f3c7b85c32a4d48cb2507e1d839cf4b706bce` (53 cards). Draft 14: script v3.8; t2-parse press 2 stages the parser text and frames the source with it. Layout gate on the ENG-UK build: PASS (122 card states, 0 findings). For review only; the source of truth is the episode JSON, built from profrod-ops' script (`src/SRC.txt` names the commit). On screen is what the student sees. Spoken is what Rod reads at the card. The recordings are real outputs and are not changed.

## The class plan

**Title:** A high score can hide a lost digit, so the assistant must know a field's source

**Who it is for:** amanda (practitioner); also priya

**What the student should be able to do:** Follow one delivery note through a document pipeline, name the stage where a missing or misplaced field went wrong, and decide when the assistant may use a number and when it must ask.

**Before the class:**
- Python functions, dictionaries and lists.
- The earlier classes: agent memory and the write decision with Jev, and Monday's Lucy shop case.
- A Google account for the Colab notebooks, or a local Python setup (the notebook says which cells need which).

**Promise:** Trace Lucy's phone number through the stages of a document pipeline on a made up delivery note, locate where it is lost, and finish with a rule for when the assistant may remember a number and when it asks for a better source.

**Misconception it corrects:** A high confidence score from a document reader means the field you need was read completely and correctly.

**Out of scope:**
- Choosing the best OCR or parsing tool: the four tool comparison covers one fixture and is not a ranking.
- Training or tuning OCR, layout or vision models.
- Chunking, retrieval and extraction over a whole packet, which is Thursday's class.
- Placing calls or cancelling orders: the assistant prepares a contact recommendation and nothing more.

**Objectives:**
- **b1** trace one field from the page through the layout region and the reader to the application field, and say what each step produced. *Check:* given the faint patch page, the student says the layout box ends before the faint digits and the field is only Tel. 55.
- **b2** choose a route for a file from what it holds, and compare a text layer with the page picture. *Check:* given three files, the student says which one needs its text layer checked against the picture, and why a perfect parse score does not settle it.
- **b3** name three failures, a box that ends early, a page that is lost, and hidden text that is wrong, and say which signal caught each. *Check:* the student says the incomplete field caught the first, the missing phone line the second, the picture comparison the third, and that the page score warned only for the heavy scan.
- **b4** apply a written policy that separates a candidate from an accepted fact, with Jev recommending and code applying. *Check:* given four reader outputs, the student says the state, which evidence is missing, and what the memory write holds.
- **b5** compare several ways of reading the same page, and report the result with its limits. *Check:* the student picks comparisons that keep the reader's mode and the file type the same, and says why the result supports the crop without proving the cause.

**Beats:**
- **b0** (hook) *Question:* Lucy needs a supplier contact before Saturday, so which number does the assistant have, and would you let it use it? *Payoff:* The class starts with a real contact to find and one puzzling score, 0.985 beside the incomplete line Tel. 55.
- **b1** (mechanism) *Question:* Where on the way from a page to a field can a number disappear? *Payoff:* The same crop of the page under three views: the page, what the parser kept, and the field the assistant gets.
- **b2** (question) *Question:* How does the assistant choose a reading route, and what if the text inside the file is wrong? *Payoff:* Three files for the same note, three routes, and Jev recommending a route while our code keeps the final say.
- **b3** (failure) *Question:* What does each failure look like, and which signal warns us? *Payoff:* Three failures, each with the stage where it happens and what the score missed.
- **b4** (demonstration) *Question:* How does the assistant run all of this itself, and what lets a field become a fact? *Payoff:* A hosted session reports a candidate, Jev recommends, and a written policy applies kinds of evidence to decide what reaches memory.
- **b5** (practice) *Question:* If the reader was never given the digits, what changes the result, and how do we know? *Payoff:* Cropping to the phone line recovered the identifier in two reading modes and enlarging the page did not, with the result and its limits.
- **b6** (payoff) *Question:* Can Lucy's assistant prepare a contact recommendation she can rely on? *Payoff:* A recommendation names a supported identifier or says exactly what evidence is missing, and it never invents the missing digits.

### t00-intro — Opening (intro) — card 1

**On screen:** Where did Lucy's phone number disappear?

**Spoken:** Lucy has to contact a supplier before Saturday. Her assistant has a note from that supplier, and the note has a phone number on it. In this class we follow that number from the page to the assistant, find where it can disappear, and decide when the assistant may trust it and when it must ask.

### t00-join — Join us (cta) — card 2

**On screen:** Join us for Tuesday's class on document pipelines

**Spoken:** Welcome. Today's class starts in a moment. Bring a Google account for the notebooks, or a local Python setup, and the question you will answer by the end: where did Lucy's phone number disappear.

### t00-standby — Starting soon (standby) — card 3

**On screen:** Lucy has to reach her supplier, and the assistant has a number with a high score

**Spoken:** This is the waiting screen, so give people a minute to settle in. Today is about a phone number. Lucy needs to reach her strawberry supplier, and her assistant has a number for them. By the end you can say where a number can get lost on its way from a page to the assistant, and when the assistant should ask for help instead of guessing.

**Rows:**
- 07:00

## Prof Rod

*Question:* Lucy needs a supplier contact before Saturday, so which number does the assistant have, and would you let it use it?  
*Payoff:* The class starts with a real contact to find and one puzzling score, 0.985 beside the incomplete line Tel. 55.

### t00-title — Prof Rod (title) — card 4

**On screen:** A high score can hide a lost digit, so the assistant must know a field's source

**Footer:** Tuesday: where did Lucy's phone number disappear?

**Spoken:** On Monday the assistant remembered everything and still gave the wrong advice. Today we go one step earlier, to the document itself, before anything is remembered. The delivery notes in this class are made up. The results you see come from recorded runs of real tools on those notes. Each time I show a measured result I will say which tool and which file.

### t00-lucy — Opening (cheat) — card 5

**On screen:** Lucy needs the supplier's contact, so the assistant must read it from the note

**Spoken:** It is Friday. Saturday needs strawberries, and Lucy wants to reach Fresas del Norte to confirm the delivery. The contact is on the supplier's delivery note, so the assistant has to read it from the page. If the assistant has nothing, Lucy has nothing to work with. If the assistant has a wrong contact, Lucy reaches the wrong person and believes she has confirmed. Those are two different problems. The assistant cannot place a call. It prepares a contact recommendation for Lucy.

**Rows:**
- Lucy | Reach Fresas del Norte to confirm Saturday's strawberries
- Where it is | On the supplier's delivery note
- No contact | Nothing to recommend to Lucy
- Wrong contact | Lucy reaches the wrong person
- The assistant | Cannot place a call, it prepares a recommendation

### t00-surprise — Opening (cheat) — card 6

**On screen:** OBSERVED: this page scored 0.985 and the phone line is only Tel. 55

**Spoken:** Here is what one real tool returned for one version of the note. Docling gave this page an OCR score of 0.985. Next to that score, the phone line it read says Tel. 55 and nothing more. In this class the phone identifier is a short classroom identifier, not a number anyone can dial, and a complete one has two digits, a space, and four digits. Would you let the assistant use what it has? And what does that score tell you? Say it in the chat before we go on.

**Rows:**
- page ocr_score | 0.985
- phone line read | Tel. 55
- A complete identifier here | two digits, a space, four digits
- What we have | the first two digits only
- Evidence level | OBSERVED

### t00-fixture — Opening (cheat) — card 7

**On screen:** Monday's missing phone is a reason to look, and today's experiment is how we look

**Spoken:** On Monday the phone number sat in only one of Lucy's records. That told us a number was missing from the others. It did not tell us why, and it did not show that a scan lost it. Today we do an experiment. We take a note whose true number we know, we damage it step by step the way a scan can, and we watch where the number is lost.

**Rows:**
- Monday | The phone is saved in one record only
- What that shows | A number is missing from the others
- What it does not show | Why, or that a scan lost it
- Today | A note with a known number
- The experiment | Damage it in steps, find the stage

## Beat 1

*Question:* Where on the way from a page to a field can a number disappear?  
*Payoff:* The same crop of the page under three views: the page, what the parser kept, and the field the assistant gets.

### t1-note — Beat 1 (cheat) — card 8

**On screen:** One made up delivery note, six versions, and a phone identifier we know is 55 0100

**Spoken:** This is the note. It is from Fresas del Norte, dated October 16, and the phone line says 55 0100. We know that because we wrote it. There are six versions. A clean image, a mild scan, a scan with a faint patch over the last four digits, a heavy scan, a file that is born digital with the text inside it, and a file whose text inside is wrong. We start with the faint patch.

**Rows:**
- Supplier | Fresas del Norte, October 16
- True identifier | 55 0100, written by us
- Clean and mild scan | Easy cases
- Faint patch | Last four digits pale
- Heavy scan | The whole page is hard
- Two PDFs | Text inside, one right, one wrong

### t1-zoom — Beat 1 (image) — card 9

**On screen:** Before any tool runs, look at the digits yourself

**Spoken:** Before a tool shows us anything, look at the page. This is the phone line from the faint patch version, enlarged. The first two digits are clear. The last four are pale, but you can read zero one zero zero if you look. Keep this crop in mind. We use the same crop for everything that follows.

- Caption on screen: The phone line of the faint patch scan, enlarged. Original page.
- Three views (script text): original page: the crop image, no overlay; parser view: (empty, label: what the parser kept); field view: (empty, label: what the assistant gets)

### t1-predict — Your turn (question) — card 10

**On screen:** Where in the pipeline do you think the last four digits will be lost?

**Spoken:** Here is your first job. The page goes through a layout step that draws boxes around text, then a reading step that turns the pixels in a box into characters, then a step that builds the field the assistant uses. Where do you think the last four digits will be lost, and why? Put your guess in the chat.

**Question for the chat:** Where in the pipeline do you think the last four digits will be lost?
**Model answer:** It could be any of the three steps, so we look at what each step produced before we decide.
**Why:** A score at the end of the pipeline cannot tell us which step lost a digit, only an inspection of each step's output can.

### t1-run — Beat 1 (code) — card 11

**On screen:** The code reads the faint patch page with Docling and prints two scores and a line

**Spoken:** This is the code that reads the faint patch page. It asks Docling to convert the file, takes the page's OCR score and its layout score, and prints the phone line Docling read.

Code file: `t1-follow-the-field.py`

```python
r_spot, p_spot, md_spot = read("fn-spot.jpg")
sc = r_spot.confidence.pages[1]
print("page ocr_score   :", round(float(sc.ocr_score), 3))
print("page layout_score:", round(float(sc.layout_score), 3))
tel = [l for l in md_spot.splitlines() if "Tel" in l]
print("phone line read  :", tel)
```

### t1-run-out — Beat 1 (replay) — card 12

**On screen:** OBSERVED: a high page score and a short phone line for the faint patch page

- Press 1: *OBSERVED: a high page score and a short phone line for the faint patch page* — Docling on the faint patch page: ocr_score 0.985, layout_score 0.751, line Tel. 55. Spoken: This is a recorded run of Docling on the faint patch page. It reports the page OCR score, 0.985, and the page layout score, 0.751. The phone line it read is Tel. 55. The score is high and the field is short. Hold on to that, because the score describes the page, and Lucy needs one line of it.
  Terminal shows:
      page ocr_score   : 0.985
      page layout_score: 0.751
      phone line read  : ['Tel. 55']

### t1-box-1 — Beat 1 (image) — card 13

**On screen:** OBSERVED: on the mild scan the box attached to the text holds the whole phone line

**Spoken:** Now the layout step. Docling draws a box around each piece of text. On the mild scan the box attached to the phone line is wide enough to hold the whole line, and the text inside is Tel. 55 0100.

- Caption on screen: Mild scan: layout box [77, 210, 298, 238], confidence 0.76, text Tel. 55 0100.
- Three views (script text): original page: the crop with the red box (two crops stacked); parser view: Box [77, 209, 210, 240] | confidence 0.685 | text: Tel. 55; field view: phone line: Tel. 55 (incomplete)

### t1-box-2 — Beat 1 (image) — card 14

**On screen:** OBSERVED: on the faint patch scan the box attached to the text ends before the digits

**Spoken:** On the faint patch scan the box attached to the recovered text ends right after the 55, and the text inside is Tel. 55. The red box stops before the pale digits. That is what we observed. It is the final layout record, and it does not show exactly what the reader was given.

- Caption on screen: Faint patch scan: layout box [77, 209, 210, 240], confidence 0.685, text Tel. 55.
- Three views (script text): original page: the crop with the red box (two crops stacked); parser view: Box [77, 209, 210, 240] | confidence 0.685 | text: Tel. 55; field view: phone line: Tel. 55 (incomplete)

### t1-explain — Beat 1 (code) — card 15

**On screen:** HYPOTHESIS: the region we hand the reader may have excluded the faint digits

**Spoken:** Here is a possible cause, and I want to label it clearly as a hypothesis. In Docling's code, the text reader works on the regions the layout step found, and it skips areas that already have text from the file. So the region may have excluded the faint digits. We observed that the box attached to the recovered text ends before them. The box in the picture is the final layout record, not the exact input the reader received. We have not shown that this is why they were lost. Two other tools read the whole page and also lost the digits, and one tool, MinerU, read them. Later we compare several ways of reading the page to test the idea.

Code file: `base_ocr_model.py (Docling at commit 2eaca3af55af)`

```python
    def get_ocr_rects(self, page: Page) -> list[BoundingBox]:
        ...
        if (
            self.options.mode == OcrMode.DEFAULT
            or self.options.mode == OcrMode.PDF_AWARE_LAYOUT_REGIONS
        ):
            ocr_rects = self._find_pdf_aware_layout_ocr_rects(page)
```

### t1-check — Your turn (question) — card 16

**On screen:** If the region excluded the digits, which comparison would help you test that?

**Spoken:** Here is a question for later. If the region may have excluded the digits, which comparison would help you test that idea, and what result would support it? Keep your answer. We come back to it near the end, when we compare several ways of reading the same page.

**Question for the chat:** If the region excluded the digits, which comparison would help you test that?
**Model answer:** Read the same page with the same reader and the same mode, once whole and once cropped to the phone line, and compare the two results.
**Why:** Changing the crop, the reading mode and the file together would not tell us which of them made the difference.

## Beat 2

*Question:* How does the assistant choose a reading route, and what if the text inside the file is wrong?  
*Payoff:* Three files for the same note, three routes, and Jev recommending a route while our code keeps the final say.

### t2-files — Beat 2 (cheat) — card 17

**On screen:** Three files hold the same note in three different ways

**Spoken:** Now the same note arrives in three different kinds of file. One is born digital, so the text is already inside the file. One is a scan, so the file is only a picture of a page. And one is a picture of the page with a hidden layer of text behind it, and that hidden text is wrong. How would you read each one?

**Rows:**
- Born digital | The text is already inside the file
- A scan | The file is only a picture of a page
- Wrong text inside | A picture, and a text layer that is wrong
- The question | How should each one be read?

### t2-count — Beat 2 (code) — card 18

**On screen:** The code counts the characters each file already holds, with OCR switched off

**Spoken:** To count what is already inside each file, we convert it with OCR and table recognition switched off, so the reader can only return text that is already there. Then we count the characters of what came back.

Code file: `t2-routes-and-failures.py`

```python
opts = PdfPipelineOptions(do_ocr=False, do_table_structure=False)
text_only = DocumentConverter(format_options={
    InputFormat.PDF: PdfFormatOption(pipeline_options=opts)})
FILES = [("born-digital", FIX / "fn-born-digital.pdf"),
         ("embedded-wrong", FIX / "fn-embedded-wrong.pdf"),
         ("scan", Path("fn-mild-scan.pdf"))]
for name, path in FILES:
    doc = text_only.convert(str(path)).document
    n = len(doc.export_to_text().strip())
    print(f"{name:15} {n:4} characters in the file")
```

### t2-count-out — Beat 2 (replay) — card 19

**On screen:** OBSERVED: the files hold 111 and 202 characters, and the scan holds none

- Press 1: *OBSERVED: the files hold 111 and 202 characters, and the scan holds none* — Characters already in each file: 111, 202, 0. Spoken: The born digital file holds 111 characters. The file with a hidden text layer holds 202. The scan holds none. Zero characters means the text route found nothing here. It does not prove the page is a picture, but for this scan it is the right guess.
  Terminal shows:
      born-digital     111 characters in the file
      embedded-wrong   202 characters in the file
      scan               0 characters in the file

### t2-parse-1 — Beat 2 (image) — card 20

**On screen:** OBSERVED: the page shows the identifier 55 0100

**Spoken:** Here is the page of the third file, enlarged at the phone line. What the page shows is Tel. 55 0100. If you read this with your eyes, you read zero one zero zero.

- Caption on screen: The picture inside fn-embedded-wrong.pdf, phone line enlarged.
- Three views (script text): original page: the picture of the page, phone line enlarged; parser view: Text only read: Tel. 55 O1OO | parse_score 1.0 | Default read: Tel. 55 0100; field view: phone line: conflict, the two readings disagree

### t2-parse-2 — Beat 2 (image) — card 21

**On screen:** OBSERVED: the hidden text layer says Tel. 55 O1OO, with the letter O

**Spoken:** Behind the picture there is a hidden layer of text. A text only read of the file returns Tel. 55 O one O O, with the letter O where the zeros should be. The parse score for this file is 1.0, the top score, the same score as the clean born digital file.

- Caption on screen: Text only read: Tel. 55 O1OO. parse_score 1.0 (the born digital file also scores 1.0).
- Three views (script text): original page: the picture of the page, phone line enlarged; parser view: Text only read: Tel. 55 O1OO | parse_score 1.0 | Default read: Tel. 55 0100; field view: phone line: conflict, the two readings disagree

### t2-parse-3 — Beat 2 (image) — card 22

**On screen:** OBSERVED: a default Docling read gives Tel. 55 0100, so the two readings disagree

**Spoken:** Now we convert the same file with Docling's default OCR enabled pipeline. OCR ran on the page picture, and it returns Tel. 55 0100, the identifier the page shows. The text only read and the default read disagree. A perfect score did not warn us. Comparing the two readings did.

- Caption on screen: Default Docling read, OCR ran: Tel. 55 0100. Text only read: Tel. 55 O1OO. They disagree.
- Three views (script text): original page: the picture of the page, phone line enlarged; parser view: Text only read: Tel. 55 O1OO | parse_score 1.0 | Default read: Tel. 55 0100; field view: phone line: conflict, the two readings disagree

### t2-jev-q — Beat 2 (code) — card 23

**On screen:** The code asks Jev how to read each file and prints what Jev recommends

**Spoken:** For each file we pass Jev what we know, such as the number of characters in the file and its parse score, and we print the recommendation Jev gives back. The typed question has three choices: use the text as it is, read the picture with OCR, or check the text against the picture. Jev only recommends.

Code file: `t3-agent-and-jev.py`

```python
for name, state in FILES.items():
    p = ask(f"s03-route-{name}", state, QUESTION)["read"]
    top = max(p, key=p.get)
    print(f"{name:15} Jev recommends {top:16} {p[top]:.2f}")
```

### t2-jev-q-out — Beat 2 (replay) — card 24

**On screen:** Jev recommends the text layer twice and OCR for the scan: 0.88, 0.61, 0.64

- Press 1: *Jev recommends the text layer twice and OCR for the scan: 0.88, 0.61, 0.64* — Jev's recommendations for three files, as recorded. Spoken: For the born digital file, Jev recommends the text layer at 0.88. For the file with the hidden text layer, Jev also recommends the text layer, at 0.61. For the scan, Jev recommends OCR at 0.64. Look at the middle one. The hidden text there is wrong, so the better route is to check the text against the picture, and Jev did not recommend that. That is why our code has the final say.
  Terminal shows:
      born-digital    Jev recommends text_layer       0.88
      embedded-wrong  Jev recommends text_layer       0.61
      scan            Jev recommends ocr              0.64

### t2-code — Beat 2 (code) — card 25

**On screen:** Real tools make this same choice in code, each in its own way

**Spoken:** Real tools make this same decision in code. Marker keeps a page's own text only when the page passes its checks, and otherwise reads the page picture again with its vision model. Unstructured can take the text from the file, run OCR, or use a layout model, and it falls back to the slower route when the fast one is not enough. We look at the exact lines in the notebook, and we do not rank the tools.

Code file: `line.py (Marker at commit 6d40b01930dd)`

```python
            provider_lines_good = all(
                [
                    bool(provider_lines),
                    not document_page.ocr_errors_detected,
                ...
            if provider_lines_good:
                document_page.text_extraction_method = "pdftext"
            else:
                document_page.text_extraction_method = "surya"
```

### t2-takeaway — Beat 2 (cheat) — card 26

**On screen:** The route decides what can go wrong, so the assistant must choose it before it reads

**Spoken:** So the route is the first decision. A file with text can carry wrong text with a perfect score. A picture can lose digits at the box. A heavy scan may give nothing usable at all. Next we look at three ways this goes wrong, one by one.

**Rows:**
- Text inside | Can carry wrong text with a perfect score
- A picture | Can lose digits at the region
- A heavy scan | May give nothing usable at all
- So | Choose the route first, then compare readings
- Next | Three failures, one by one

## Beat 3

*Question:* What does each failure look like, and which signal warns us?  
*Payoff:* Three failures, each with the stage where it happens and what the score missed.

### t3-fail1-1 — Beat 3 (image) — card 27

**On screen:** OBSERVED: the page shows the whole identifier and the box ends after the 55

**Spoken:** Failure one is the faint patch. To a human eye the page shows the whole identifier. We observed that the layout box ends early, right after the 55.

- Caption on screen: Faint patch scan with Docling's layout box in red.
- Three views (script text): original page: the crop with the red box; parser view: Box [77, 209, 210, 240] | confidence 0.685 | text Tel. 55; field view: phone line: Tel. 55 (incomplete) | candidate only

### t3-fail1-2 — Beat 3 (image) — card 28

**On screen:** OBSERVED: the field says Tel. 55, which is not a complete identifier here

**Spoken:** The field the assistant gets says Tel. 55. The page score is 0.985, and nothing in the score says the field is short. The warning is the field itself. In this class a complete identifier is two digits, a space, and four digits, and this field has only the first two digits.

- Caption on screen: Field: Tel. 55. Page ocr_score 0.985. A complete identifier has two digits, a space, four digits.
- Three views (script text): original page: the crop with the red box; parser view: Box [77, 209, 210, 240] | confidence 0.685 | text Tel. 55; field view: phone line: Tel. 55 (incomplete) | candidate only

### t3-fail2 — Beat 3 (code) — card 29

**On screen:** The code reads the heavy scan with Docling and Tesseract and looks for a phone line

**Spoken:** This code reads the heavy scan with two tools, Docling and Tesseract. It prints Docling's OCR score and the first lines each tool returned, and it checks whether either tool found a line with Tel in it.

Code file: `t2-routes-and-failures.py`

```python
heavy = str(FIX / "fn-heavy.jpg")
d = DocumentConverter().convert(heavy)
md = d.document.export_to_markdown()
score = d.confidence.pages[1].ocr_score
print("docling ocr_score:", round(float(score), 3))
print("docling first lines:", md.splitlines()[:4])
cmd = ["tesseract", heavy, "stdout", "--psm", "4", "-l", "eng"]
t = subprocess.run(cmd, capture_output=True, text=True).stdout
first = [l for l in t.splitlines() if l.strip()][:3]
print("tesseract first lines:", first)
by_docling = any("Tel" in l for l in md.splitlines())
print("phone line found by docling:", by_docling,
      " by tesseract:", "Tel" in t)
print("the system stops here and asks for a better source")
```

### t3-fail2-out — Beat 3 (replay) — card 30

**On screen:** OBSERVED: the heavy scan is lost, so the system stops and asks for a better source

- Press 1: *OBSERVED: the heavy scan is lost, so the system stops and asks for a better source* — Heavy scan: Docling ocr_score 0.641, garbled first lines, no phone line found. Spoken: This is the recorded run. Docling gives an OCR score of 0.641 and its first lines are mostly garbage. Tesseract's first lines are garbage too. Neither one found a phone line. Here the system should not try to rescue the number. It should stop and ask for a better photo. A confident guess from this page would be an invention.
  Terminal shows:
      docling ocr_score: 0.641
      docling first lines: ['## FRESAS DEL NORTE', '', 'M0ta 06 066v99a.7
          0m|1v877', '']
      tesseract first lines: ['FRESAS DEL NORTE', 'Ole af ektnein 7d
          tetieaty ante', 'Fei']
      phone line found by docling: False  by tesseract: False
      the system stops here and asks for a better source

### t3-fail3 — Beat 3 (cheat) — card 31

**On screen:** OBSERVED: the hidden text looks valid, is wrong, and scores a perfect 1.0

**Spoken:** Failure three is the file with a hidden layer of wrong text. The parse score is 1.0. The field from the text layer is Tel. 55 O one O O, with the letter O in place of zero, which is not a valid identifier. If our code only checks that something is there, it passes. If it checks the shape, two digits, a space and four digits, it fails, and that is the check that catches it. Even a value that passes the shape check can still be wrong, so we look at more evidence soon.

**Rows:**
- Page shows | Tel. 55 0100
- Hidden text says | Tel. 55 O1OO, with the letter O
- parse_score | 1.0, the top score
- Shape check | Fails: not two digits, space, four digits
- Default read | Tel. 55 0100, so they disagree

### t3-table — Beat 3 (cheat) — card 32

**On screen:** The failures leave different evidence, and a page score alone does not diagnose them

**Spoken:** Put the three together. The faint patch hides behind a high score. The heavy scan has a lower score in this example. The wrong text file has a perfect score. One run each does not give us a warning threshold. A score describes how sure a tool is about its own reading. It does not tell you whether the field you need is complete or right.

**Rows:**
- Faint digits | Possible region or reading failure, score 0.985
- Heavy scan | Page unreadable, score 0.641 in this run
- Wrong hidden text | The file itself, score 1.0, picture differs
- A score says | How sure a tool is of its own reading
- A score does not say | The field is complete or right

### t3-predict — Your turn (question) — card 33

**On screen:** What evidence would you want before the assistant treats an identifier as a fact?

**Spoken:** Here is a question. Given what you have seen, what evidence would you want before the assistant treats an identifier as a fact? Put your list in the chat.

**Question for the chat:** What evidence would you want before the assistant treats an identifier as a fact?
**Model answer:** It has the right shape, we can point at where on the page it came from, a second reader returned the same value, it matches what we have on file when we have something on file, and it is the right kind of contact, not a billing line.
**Why:** Each item answers a failure we saw: the shape catches wrong letters, the region and the second reader catch a short field, and the role keeps a readable but wrong number from being used.

## Beat 4

*Question:* How does the assistant run all of this itself, and what lets a field become a fact?  
*Payoff:* A hosted session reports a candidate, Jev recommends, and a written policy applies kinds of evidence to decide what reaches memory.

### t4-session — Beat 4 (code) — card 34

**On screen:** A hosted session reports a candidate from four readers, and it accepts nothing

**Spoken:** Now the assistant runs the work. We start a hosted session with the OpenAI Agents API. The session has one tool, a function that returns the phone line a named reader returned. The four readers are Tesseract, Docling, Granite Docling and MinerU. We ask the session to call the tool once for each reader and to report the identifier as a candidate, with which readers returned all of it and which only part of it. We tell it not to guess missing digits and not to accept anything. What leaves this machine in the recorded calls is extracted text only. No images are sent. The tool returns the recorded strings of our research runs, so this is not a live parser run.

Code file: `t3-agent-and-jev.py`

```python
agent = {"model": "gpt-6-astra",
         "instructions": (
    "You are Lucy's ingestion operator. Call parse_note once per "
    "tool for the note, then report the phone identifier as a "
    "CANDIDATE: the value if a tool returned it whole, which "
    "tools agreed, and which tools returned only part of it. Do "
    "not guess missing digits. You do not accept or remember "
    "anything; you only report. You have no file tool: do not "
    "say you saved anything."),
         "tools": [PARSE_TOOL]}
run = lucy_session("s03-agent-1", agent,
                   "Report the phone candidate for fn-spot.",
                   {"parse_note": parse_note})
print(run.final_output)
```

### t4-reads — Beat 4 (cheat) — card 35

**On screen:** OBSERVED: of four readers, only one returned the whole identifier

**Spoken:** These are the four readers on the faint patch page. The middle part is exactly what each one returned. The last part is what our code makes of it, using one rule, two digits, an optional space, and four digits. Tesseract returned Tel, a colon, and S5. Docling and Granite returned Tel. 55. MinerU returned the whole identifier. One reader out of four returned it. This is one note and one setting for each tool, so it tells us nothing about which tool is better in general.

**Rows:**
- Tesseract | raw Tel.:S5, normalised none
- Docling | raw Tel. 55, normalised none
- Granite Docling | raw Tel. 55, normalised none
- MinerU flash | raw Tel.55 0100, normalised 55 0100
- The rule | two digits, optional space, four digits

### t4-session-out — Beat 4 (replay) — card 36

**On screen:** The session reports a candidate, and says which readers agreed

- Press 1: *The session reports a candidate, and says which readers agreed* — The hosted session's report, as recorded: candidate 55 0100 from MinerU only. Spoken: This is what the hosted session reported. It called our function four times, once for each reader. Its report says the candidate is 55 0100, returned whole by MinerU. Docling and Granite Docling both returned only 55, which agrees with the start of the candidate. Tesseract returned only S5, a partial result that does not agree. It says no other reader returned the whole candidate. It did not guess the missing digits, and it did not claim to accept anything.
  Terminal shows:
      **CANDIDATE: `55 0100`** for `fn-spot`, returned whole by
          `mineru_flash`.
      - `docling` and `granite_docling` both returned only `55`, agreeing
          with the candidate’s prefix.
      - `tesseract` returned only `S5`, a partial result that does not
          exactly agree.
      - No other reader returned the whole candidate.

### t4-jev — Beat 4 (code) — card 37

**On screen:** The code asks Jev what to do with the candidate, then applies the written policy

**Spoken:** Jev gets the four readings as text and a typed question with three choices: accept the identifier, read the line again, or ask Lucy for a better photo. The code prints Jev's recommendation, then hands the readings to the written policy, which returns a state, a candidate and an accepted fact, if there is one.

Code file: `t3-agent-and-jev.py`

```python
p = ask("s03-decide-fn-spot", state, DECIDE)["recommendation"]
top = max(p, key=p.get)
print("Jev recommends:", top, f"{p[top]:.2f}")
# asserted: the layout box of the research run (t1 cell03)
REGIONS = {"docling": {"page": 1, "box": [77, 209, 210, 240]}}
j = judge("Fresas del Norte", READS_BY_TOOL, REGIONS,
          page_readable=True)
print("raw reader output  :", j["raw"])
norm = {t: v["value"] for t, v in j["normalised"].items()}
print("normalised values  :", norm)
print("policy result      :", j["state"], "|", j["action"])
print("candidate          :", j["candidate"],
      "| candidate evidence:", j.get("candidate_evidence"))
print("accepted fact      :", j["accepted_fact"])
written = "yes" if j["accepted_fact"] else "no"
print("application writes accepted facts only:", written)
```

### t4-jev-out — Beat 4 (replay) — card 38

**On screen:** Jev recommends reading the line again, at 0.57, and the readings show why

- Press 1: *Jev recommends reading the line again, at 0.57, and the readings show why* — Jev: re_read 0.57. Raw and normalised reader output. Spoken: Jev recommends reading the line again, with a probability of 0.57. Here are the readings the code gave to the policy. Raw, exactly as each reader returned it. Normalised, with the rule applied. Only one reader returned the whole identifier.
  Terminal shows:
      Jev recommends: re_read 0.57
      raw reader output  : {'tesseract': 'Tel.:S5', 'docling': 'Tel. 55',
          'granite_docling': 'Tel. 55', 'mineru_flash': 'Tel.55 0100'}
      normalised values  : {'tesseract': None, 'docling': None,
          'granite_docling': None, 'mineru_flash': '55 0100'}
- Press 2: *The policy keeps a candidate, accepts no fact, and nothing is written* — Policy: not accepted. Candidate 55 0100. Accepted fact: none. Nothing written. Spoken: Our code applies the written policy. The policy result is not accepted. The identifier stays a candidate, because only one reader returned it whole and no reader gave a region for it. The accepted fact is none, and the application writes accepted facts only, so nothing is written to memory. It does not matter how sure Jev is if the evidence is not there.
  Terminal shows:
      policy result      : not accepted | keep as a candidate only; ask
          for a better source or a second reader; missing: source_region,
          corroboration
      candidate          : 55 0100 | candidate evidence:
          {'readers_with_the_whole_value': ['mineru_flash'],
          'readers_with_a_region': []}
      accepted fact      : None
      application writes accepted facts only: no

### t4-five — Beat 4 (cheat) — card 39

**On screen:** Five kinds of evidence feed one written policy, and they are not five locked doors

**Spoken:** Here are five kinds of evidence, the same list we made. They are not five locked doors that all must open. They feed a policy, and the policy for this exercise is written in the code. Format must pass. The value must be returned by at least two readers and at least one of them must give a source region. If we have a supplier record it can only confirm or contradict, and a mismatch means a person investigates, we never replace the record automatically. Having no record is not a failure, because a new supplier has none. And a billing line is not the right contact. Two readers agreeing is corroboration, not proof, because two tools can make the same mistake. In this class the record is the identifier card 21 wrote, so a match is weak evidence.

**Rows:**
- Format | A complete identifier in this shape
- Source region | Can we point at where it came from
- Corroboration | A second reader returned the same value
- Supplier record | If we have one, does it agree
- Role | A line Lucy can use, not a billing line

### t4-states — Beat 4 (cheat) — card 40

**On screen:** Four named states say what to do next, and only an accepted fact reaches memory

**Spoken:** A field that is not accepted is not just no. It has a state, and the state says what to do. Not present means the page was readable and no reader found a phone line. Unreadable means no complete identifier could be read, or the page itself could not be read. Conflicting means readers disagree or the record does not match. Not yet processed means nothing has run. There is one more distinction. A candidate is what a reader returned. An accepted fact is what the policy let through. The code that acts reads accepted facts only.

**Rows:**
- Not present | A readable page, no phone line: record it
- Unreadable | No complete identifier: read again or ask
- Conflicting | Readers or record differ: investigate
- Not yet processed | No reader has run: run the readers
- Candidate | What a reader returned, for people only
- Accepted fact | What the policy let through, code reads it

### t4-judge — Beat 4 (code) — card 41

**On screen:** The code applies the policy to each page's four readings and prints the result

**Spoken:** For each page, mild, faint patch and heavy, the code loads the four readers' phone lines, takes the layout region Docling reported if there is one, and decides whether the page was readable from its OCR score. Then it asks the policy for a state and prints the raw lines, the normalised values, the candidate and, on the line labelled memory write, the payload prepared for memory. The regions and the readability threshold are teaching inputs we supplied, and the code does not measure them. That payload is only printed. Nothing is saved to a database, and it does not yet carry the document identifier.

Code file: `t4-repair-and-decide.py`

```python
for case in ["fn-mild", "fn-spot", "fn-heavy"]:
    reads = reads_for(case)
    ocr = SUMMARY[case]["ocr"]
    readable = ocr >= 0.80
    j = judge("Fresas del Norte", reads, tel_region(case),
              page_readable=readable)
    print(case, "page ocr_score", round(ocr, 3),
          "| page readable:", readable)
    print("   state:", j["state"], "|", j["action"])
    print("   raw       :", j["raw"])
    norm = {t: v["value"] for t, v in j["normalised"].items()}
    print("   normalised:", norm)
    print("   candidate :", j["candidate"],
          "| candidate evidence:", j.get("candidate_evidence"))
    print("   memory write:",
          json.dumps({"accepted_fact": j["accepted_fact"]}))
```

### t4-judge-out — Beat 4 (replay) — card 42

**On screen:** OBSERVED: on the mild scan the identifier is accepted, with its sources

- Press 1: *OBSERVED: on the mild scan the identifier is accepted, with its sources* — Mild scan: accepted, with a payload prepared for memory. Spoken: On the mild scan, all four readers agree and a region is given, so the identifier is accepted. The payload prepared for memory carries the readers, their raw lines, the region and the uncertainty.
  Terminal shows:
      fn-mild page ocr_score 0.984 | page readable: True
         state: accepted | remember with provenance
         candidate : 55 0100 | candidate evidence: None
         memory write: {"accepted_fact": {"value": "55 0100", "readers":
          ["docling", "granite", "mineru_flash", "tesseract"], "raw":
          {"docling": "Tel. 55 0100", "granite": "Tel. 55 0100",
          "mineru_flash": "Tel. 55 0100", "tesseract": "Tel. 55 0100"},
          "regions": {"docling": {"page": 1, "box": [77, 210, 298, 238]}},
          "role_observed": ["supplier line, role not stated"],
          "uncertainty": ["readers share tools and can make the same
          mistake", "the supplier record is what card 21 wrote, a weak
          check"]}}
- Press 2: *OBSERVED: on the faint patch page the identifier stays a candidate* — Faint patch page: not accepted. Candidate only. Spoken: On the faint patch page the identifier stays a candidate, because only one reader returned it whole, and no region goes with it. Nothing is accepted, and the payload prepared for memory holds no accepted fact.
  Terminal shows:
      fn-spot page ocr_score 0.985 | page readable: True
         state: not accepted | keep as a candidate only; ask for a better
          source or a second reader; missing: source_region, corroboration
         raw       : {'tesseract': 'Tel.:S5', 'docling': 'Tel. 55',
          'granite': 'Tel. 55', 'mineru_flash': 'Tel.55 0100'}
         normalised: {'tesseract': None, 'docling': None, 'granite': None,
          'mineru_flash': '55 0100'}
         candidate : 55 0100 | candidate evidence:
          {'readers_with_the_whole_value': ['mineru_flash'],
          'readers_with_a_region': []}
         memory write: {"accepted_fact": null}
- Press 3: *OBSERVED: on the heavy scan the state is unreadable* — Heavy scan: unreadable, ocr_score 0.641. Spoken: On the heavy scan we do not even know whether the page has a phone line, so the state is unreadable. So on the faint patch page the assistant remembers nothing, and the contact recommendation says what is still needed.
  Terminal shows:
      fn-heavy page ocr_score 0.641 | page readable: False
         state: unreadable | the page could not be read, so we do not know
          whether it has a phone line: ask for a better source
         candidate : None | candidate evidence: None
         memory write: {"accepted_fact": null}

## Your turn

*Question:* If the reader was never given the digits, what changes the result, and how do we know?  
*Payoff:* Cropping to the phone line recovered the identifier in two reading modes and enlarging the page did not, with the result and its limits.

### t5-exercise — Your turn (question) — card 43

**On screen:** Which comparison would show whether the crop matters, and what do you expect?

**Spoken:** Now your repair exercise, and this is the question from earlier. On the faint patch page, you could crop the phone line, you could enlarge the page, you could tell Tesseract to read one line, or you could try a grayscale copy. Pick the comparison that helps you decide whether the crop matters, say what you expect it to return, and put your prediction in the chat before I run anything.

**Question for the chat:** Which comparison would show whether the crop matters, and what do you expect?
**Model answer:** Read the crop with the same mode as the whole page, and compare it with the whole page read from a grayscale copy, so the mode and the file type stay the same.
**Why:** If the crop, the mode and the file type change together, we cannot say which of them made the difference.

### t5-run — Beat 5 (code) — card 44

**On screen:** The code reads the faint patch page with Tesseract in six different ways

**Spoken:** This code reads the faint patch page with Tesseract six ways and prints one line for each. The whole page from the original file. The whole page from a grayscale copy. A crop of the phone line in the same mode. The crop in the one line mode. The whole page enlarged three times. And the crop enlarged three times in the one line mode.

Code file: `t4-repair-and-decide.py`

```python
JPG = FIX / "fn-spot.jpg"
RUNS = [("whole page, original JPG, mode 4", JPG, 4),
        ("whole page, grayscale PNG, mode 4", "page-gray.png", 4),
        ("line crop, mode 4", "region-only.png", 4),
        ("line crop, mode 7 (one line)", "region-only.png", 7),
        ("whole page, 3 times, mode 4", "scale-only.png", 4),
        ("line crop, 3 times, mode 7", "line.png", 7)]
for label, path, psm in RUNS:
    print(f"{label:36}", tel_lines(tess(str(path), psm)))
```

### t5-run-out — Beat 5 (replay) — card 45

**On screen:** OBSERVED: the whole page returns Tel.:S5, from the file and from a grayscale copy

- Press 1: *OBSERVED: the whole page returns Tel.:S5, from the file and from a grayscale copy* — Whole page, mode 4, original file and grayscale copy: Tel.:S5 Spoken: Here is the recorded run, and it is on one page with one reader, Tesseract. Reading the whole page gives Tel, a colon, and S5. A grayscale copy of the whole page, read the same way, gives the same. That is the loss we observed.
  Terminal shows:
      whole page, original JPG, mode 4     ['Tel.:S5']
      whole page, grayscale PNG, mode 4    ['Tel.:S5']
- Press 2: *INTERVENTION: cropping to the phone line returns Tel. 55 0100 in the same mode* — Line crop, mode 4. Result: Tel. 55 0100. Spoken: Now we crop to the phone line and keep the same mode as the whole page. It returns Tel. 55 0100 with a period at the end.
  Terminal shows:
      line crop, mode 4                    ['Tel. 55 0100.']
- Press 3: *INTERVENTION: reading the crop as one line returns the same* — Line crop, mode 7, one line. Result: Tel. 55 0100. Spoken: Now we also tell Tesseract to read the crop as one line. It returns the same, Tel. 55 0100 with a period at the end.
  Terminal shows:
      line crop, mode 7 (one line)         ['Tel. 55 0100.']
- Press 4: *INTERVENTION: enlarging the whole page three times does not help* — Whole page, 3 times, mode 4. Result: Tels--5S | Spoken: Next we enlarge the whole page three times and read the whole page again. That returns Tel, an s, two dashes, a five and an S. It does not help.
  Terminal shows:
      whole page, 3 times, mode 4          ['Tels--5S |']
- Press 5: *INTERVENTION: the crop enlarged three times returns Tel. 55 0100 with an underscore* — Line crop, 3 times, mode 7. Result: Tel. 55 0100_ Spoken: Last, the crop enlarged three times, read as one line. We get Tel. 55 0100 with an underscore at the end.
  Terminal shows:
      line crop, 3 times, mode 7           ['Tel. 55 0100_']
- Press 6: *HYPOTHESIS supported, not proven: cropping the phone line recovered the identifier* — Tesseract on one faint patch page. Not a proof of the cause inside Docling. Spoken: On this page, for this reader, the crop recovered the identifier in two reading modes, and the whole page did not, from the file or from a grayscale copy. Enlarging the whole page did not help. That supports the idea that the crop matters. It does not prove the cause inside Docling, which is a different tool from Tesseract, and it is one page and one reader.
  Terminal shows:
      whole page, original JPG, mode 4     ['Tel.:S5']
      whole page, grayscale PNG, mode 4    ['Tel.:S5']
      line crop, mode 4                    ['Tel. 55 0100.']
      line crop, mode 7 (one line)         ['Tel. 55 0100.']
      whole page, 3 times, mode 4          ['Tels--5S |']
      line crop, 3 times, mode 7           ['Tel. 55 0100_']

### t5-contrast-1 — Beat 5 (image) — card 46

**On screen:** INTERVENTION: the enlarged line crop reads Tel. 55 0100 with an underscore

**Spoken:** Here is the enlarged line crop again, with the result we saw, Tel. 55 0100 and an underscore.

- Caption on screen: Line crop, enlarged 3 times. Tesseract: Tel. 55 0100_

### t5-contrast-2 — Beat 5 (image) — card 47

**On screen:** INTERVENTION: boosting the contrast did not help, the label got worse

**Spoken:** Now an intervention that did not help. We boosted the contrast of the same crop automatically and read it again. The digits come back the same, 55 0100. But the word Tel is now read as Tei, followed by a colon. So the boost fixed nothing that needed fixing and damaged something that was fine. More processing is not always a repair. You test it, and you keep what the evidence supports.

- Caption on screen: After an automatic contrast boost. Tesseract: Tei.:55 0100_

### t5-explain — Beat 5 (cheat) — card 48

**On screen:** The raw output and the application's normalised value are two different things

**Spoken:** Look at the line we got back. The raw output is Tel. 55 0100 followed by an underscore. The application does not store that. It applies one written rule and keeps 55 0100. Keeping the raw and the normalised value apart lets a person see exactly what a reader returned and what our code did to it. One honest limit. I chose the crop from the layout trace. A real pipeline has to find the line itself, for example by finding the label Tel and reading to the margin. A second reading is also not yet a fact. The policy still decides.

**Rows:**
- Raw reader output | Tel. 55 0100_
- Normalised value | 55 0100
- Rule | two digits, optional space, four digits
- Why keep both | A person sees what was returned and what we did
- A second reading | Still needs the policy to decide

## Close

*Question:* Can Lucy's assistant prepare a contact recommendation she can rely on?  
*Payoff:* A recommendation names a supported identifier or says exactly what evidence is missing, and it never invents the missing digits.

### t6-lucy — Close (cheat) — card 49

**On screen:** A recommendation names a supported identifier, or says what evidence is missing

**Spoken:** Back to Lucy. The assistant cannot place a call, so it prepares a contact recommendation. On the faint patch page, the whole page gave a complete identifier from only one reader, and the line crop gave one more reading. That is a candidate and a second reading, and the policy has to look at them before anything is accepted. If the evidence passes, the recommendation names the identifier and where it came from. If it does not, the recommendation says what is still needed, a better photo of the note, or one more reader that sees the whole line. It never makes up the missing digits.

**Rows:**
- The assistant | Cannot place a call
- Supported identifier | Recommendation names it and its source
- Missing evidence | Recommendation says what is needed
- What is needed here | A better photo, or a reader that sees the line
- What it never does | Make up the missing digits

### t6-takeaway — Close (cheat) — card 50

**On screen:** A pipeline that knows where fields came from can say what it lost and when to ask

**Spoken:** So here is the day in one breath. A score describes a tool's reading of a page, not whether Lucy's field is complete or right. We followed one identifier through the page, the layout box, the reader and the field. We saw three ways it fails, a box that ends early, a page that is gone, and text that is wrong with a perfect score. We compared several ways of reading the same page and saw what moved. Then we put a written policy around the field, so the assistant can say what it recovered, what it lost, and when it needs help.

**Rows:**
- A score | Describes a reading, not the field
- Three failures | A box ends early, a page is gone, text is wrong
- Comparisons | Show what moved the result, with limits
- A written policy | Decides what reaches memory
- The assistant | Says what it recovered, lost, and needs

### t6-check — Your turn (question) — card 51

**On screen:** On Thursday a packet has two contacts and a cancellation rule: what must we know?

**Spoken:** Last check, for you at home. On Thursday a supplier sends a packet with an ordering contact and a billing contact, a cancellation rule, and a price table that runs onto a second page. Lucy wants to know whether she can still cancel Saturday's order, and whom to contact to change it. What would the assistant need to know, and what would stop it from answering? Keep your answer. We start there on Thursday.

**Question for the chat:** On Thursday a packet has two contacts and a cancellation rule: what must we know?
**Model answer:** It needs the scheduled delivery date and time, the cancellation clause, any exception that applies, the current time with its timezone, and the ordering contact, not the billing one.
**Why:** Each is a fact a decision depends on, and a wrong or missing one changes the answer or blocks it.

### t6-outro — See you next time (outro) — card 52

**On screen:** Next time: what is safe to remember from a document

**Spoken:** That is all for today. We followed one phone identifier from a page to the assistant, found three ways it can be lost, and put a written policy around it. Next time, on Thursday, we take a whole supplier packet and ask what is safe to remember from it. Thank you for joining, and see you then.

**Rows:**
- profrod.ai/book
- profrod.ai/community

### t6-end — Recap (cheat) — card 53

**On screen:** Thank you for joining

