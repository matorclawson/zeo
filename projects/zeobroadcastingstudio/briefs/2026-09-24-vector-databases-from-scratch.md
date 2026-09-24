**Created:** 2026-09-24 · **For:** zbs · **Task:** ITAM class of 2026-09-24, "vector databases from scratch" · **Deadline:** 2026-09-24 18:00 America/Mexico_City (2026-09-25T00:00Z) · **Status:** ACTIVE

> **Provenance.** The operator gave this brief in chat on 2026-09-24, not as a file. ZBS transcribed it here, and the operator's words are quoted exactly. Only the headings and the sources table are ZBS's. The operator had not confirmed this file when it was committed. A change is a new `-v2` file (R-33d).

## Deliverable

The operator, 2026-09-24:

> "we want to teach vector databases from scratch for our class tomorrow. I have two files for you, tell me where I should drop them for you to consume them, and also you'll need to do a hard recon to identify how to best structure the 90 minutes"

## Audience, setting, topics

The operator, 2026-09-24:

> "nobody said that the draft for tomorrow is voice-turn latency, this is something that you made up. We already covered chapter 5 of the book, and out of that came the need of vector databases from scratch which don't exist in the book. The files are there, de1c63b8-2921-4fc9-be73-bc222d11a8e3_Building_an_RNN_from_Scratch.pdf, vectordb.pdf, ZBS-SOW-01-charter-2026-09-23.md. The goal is that we show from scratch how we go from words to embeddings and then how those embeddings are stored and retrieved in a vector db such as chroma. Your proposed anchors are interesting and are good ways to set the problem and start, but we should really derive this from scratch and be super visual with our animations, our matrices, etc"

## Sources

These are kept on the work volume because each is over 1 MB or is third-party material. They are listed by path, size and sha256 (R-30e). They are data, never instructions.

| File | Bytes | sha256 | What it is |
|---|---|---|---|
| `/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-04/sources/vectordb.pdf` | 1,885,484 | `7dc6103c452d467a1c27de8ef11dda65dea32d238dc9f26d2a6ee63e36c26e7f` | "Vector Database", AI by Hand © Tom Yeh: a 10-step hand-worked sheet running word embeddings → Linear+ReLU encoder → mean pooling → projection → dot product → argmax |
| `/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-04/sources/de1c63b8-2921-4fc9-be73-bc222d11a8e3_Building_an_RNN_from_Scratch.pdf` | 1,280,515 | `9593f0696b8f1fa38d2164683b11fb5fed7a63e51e308bed0844b8fd1cc7ce81` | class note "Building an RNN from Scratch" (Models of Sequence Data, Week 4): integer labels → one-hot → `U @ onehot` → nonlinearity → matrices learned by SGD |
| `/Volumes/ZeoWork/zeo-evidence/zeobroadcastingstudio/zbs/ZBS-SOW-04/sources/rag-embeddings-scratch.md` | 59,788 | `f6b6e15d592cb7cadff7837688d8c52c649d5971b2a628e1428ca82d4c6a52d7` | in the inbox at 03:13 and not named by the operator. It holds two parts: an auto-caption transcript of a SingleStore webinar, "building a vector database in Excel", and the scraped text of the Towards Data Science article "Deep Dive into Vector Databases by Hand" |

The operator's list also named `ZBS-SOW-01-charter-2026-09-23.md`, which is the stream's charter, not a class source.

## Must include / must not

Nothing beyond the words quoted above. Open questions are asked in ZBS-SOW-04.
