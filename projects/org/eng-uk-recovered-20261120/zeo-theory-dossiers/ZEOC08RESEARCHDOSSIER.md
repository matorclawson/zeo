# ZEO-C08-RESEARCH-DOSSIER

**Module C8 · Engpass: Throughput, Constraints, and the One Bottleneck**
Controlling pillar (C-series) · Zero Employee Organization Theory · Research dossier for session authoring
Compiled 2026-08-05 · Voice: rigorous but alive · Bilingual precision throughout

> Terminology fence honored: this module is framed strictly as operations management, Controlling, and throughput accounting — the steering of a firm under market competition. Planned-economy framing is absent by design; where a cited author flirts with central-allocation language, it is quoted and contextualized, never adopted.

---

## 1. THE QUESTION

**What actually limits the output of a system — and why does improving anything except that one limit make the system worse, not better?**

Every organization is a chain of dependent steps feeding a fluctuating demand. The classic error, taught for a century by full-absorption cost accounting, is to treat every step as an independent cost center and to drive each one toward local efficiency: keep every machine busy, keep every worker loaded, keep every resource "productive." Goldratt's counter-claim is that a system is not a heap of independent efficiencies; it is a chain, and a chain has exactly one weakest link at a time. Output is governed by that link — the **Engpass** (bottleneck / constraint). Optimize a non-constraint and you have, at best, done nothing, and at worst built inventory, hidden the real problem, and consumed the very management attention the constraint needed.

Why this matters **now that AI agents are the workers and every unit of work is metered**: a zero-employee organization (ZEO) is the first firm in history whose entire production chain is instrumented to the token and the second. That transparency is a trap as much as a gift. It invites the operator to optimize *everything at once* — every agent's cost, every prompt's latency, every subprocess's utilization — precisely the local-optimum disease Goldratt diagnosed. And it hides the one resource that is genuinely scarce. In a ZEO, compute is elastic and cheap; agents may sit idle at near-zero cost. The binding constraint is **the operator-minute** — the finite attention of the single human who authorizes, judges, and closes the loop. The whole apparatus is a throughput system subordinated to that one constraint.

**The one-sentence answer the classic literature gives:** find the constraint, exploit it, subordinate everything else to it, elevate it, and then — before inertia sets in — go find the new one (Goldratt's five focusing steps). Everything not on that list is motion, not throughput.

---

## 2. CANONICAL THEORY

### 2.1 Goldratt & Cox — *The Goal* (1984) and the Theory of Constraints

**Citation.** Eliyahu M. Goldratt and Jeff Cox, *The Goal: A Process of Ongoing Improvement*. Croton-on-Hudson, New York: North River Press, 1984. `[VERIFIED — publisher (North River Press), title, subtitle, authors, and 1984 first-edition year confirmed via North River Press anniversary-edition pages and multiple library/bookseller records; the publisher itself markets 20th/30th/40th-anniversary editions dating the original to 1984.]`

**The argument in plain words.** *The Goal* is a business novel: Alex Rogo has ninety days to save a failing plant. Guided by a Socratic physicist named Jonah (Goldratt's stand-in), Alex discovers that the plant's mountain of work-in-process and its chronic lateness are not caused by lazy workers or old machines but by a mismatch between how the plant is *measured* and what the plant is *for*. The goal of a manufacturing firm, Jonah insists, is to make money — now and in the future — and the local efficiency metrics that reward every station for staying busy actively sabotage that goal. Alex learns to see the plant as a chain of **dependent events** subject to **statistical fluctuations**: because steps depend on each other, the fluctuations do not average out — they accumulate as delay and inventory in front of the slowest step. Two resources, a heat-treat furnace and an NCX-10 machine, are the bottlenecks. Once Alex stops trying to make *everything* efficient and instead protects, feeds, and offloads the bottlenecks, throughput rises and inventory falls. The novel crystallizes into the **five focusing steps**: (1) **identify** the constraint; (2) **exploit** it (wring maximum throughput from it as-is); (3) **subordinate** everything else to that decision; (4) **elevate** the constraint (add capacity only if exploiting was not enough); (5) if the constraint is broken, **go back to step 1** — and do not let inertia become the constraint.

**The 3–5 concepts a student must own.**
- **The constraint / Engpass:** the single resource (or policy) that currently limits the whole system's output. There is effectively one at a time; hunting for it is the first act of management.
- **Dependent events + statistical fluctuations:** the reason local optima do not sum to a global optimum. Made vivid by the "boy-scout hike" and the "matchstick-and-dice" game in the novel — the slowest hiker, Herbie, sets the pace of the whole column.
- **The five focusing steps:** identify → exploit → subordinate → elevate → repeat. The word that matters most for this module is **subordinate**.
- **Local vs. global optimum:** a busy non-constraint is not a productive non-constraint; activation is not utilization.
- **Drum–Buffer–Rope (developed alongside, formalized later):** the constraint (drum) sets the beat; a time buffer protects it; a "rope" signals material release so the front of the line does not overfeed the system.

**Where the argument shows its age.** *The Goal* is a factory book — physical inventory, machine hours, a single plant. Its throughput/inventory framing was built for stamped metal, not knowledge work or software, and Goldratt's later attempts to port TOC into project management (*Critical Chain*) and IT (*Necessary But Not Sufficient*) are weaker and more contested. The "one constraint at a time" claim is a modeling idealization; real systems can have interacting or shifting constraints, and critics note TOC under-theorizes multi-constraint and highly variable environments. And the novel's rhetorical certainty — Jonah is never wrong — masks how hard **identifying** the constraint actually is in a system without a physical conveyor to watch.

### 2.2 Throughput accounting — the deliberately simplified counter-model

**Citations.**
- Eliyahu M. Goldratt, *The Haystack Syndrome: Sifting Information Out of the Data Ocean*. Croton-on-Hudson, New York: North River Press, 1990. `[VERIFIED — title, subtitle, publisher confirmed via North River Press, Internet Archive scan, and MAAW article summary; first-edition year 1990 per North River Press and Internet Archive. NOTE: English Wikipedia lists 1991 — a one-year discrepancy, most likely printing vs. copyright year; treat 1990 as the first edition and flag if a page-exact citation is needed.]`
- Eric W. Noreen, Debra A. Smith, and James T. Mackey, *The Theory of Constraints and Its Implications for Management Accounting*. Great Barrington, MA / North River Press, 1995. ISBN 0-88427-116-1. `[VERIFIED — authors, title, publisher, ISBN confirmed via Amazon, AbeBooks, and library records; this is the independent IMA-commissioned study of TOC's accounting claims.]`
- Thomas Corbett, *Throughput Accounting*. North River Press, 1998. `[NEEDS-CHECK — book exists and is widely cited as the standard TA monograph, but I did not confirm the exact publisher imprint line and first-edition year against a catalog record in this pass; verify ISBN and year (commonly given as 0-88427-158-7 / 1998) before quoting.]`
- John Galloway and David Waldron, "Throughput Accounting" (a four-part series), *Management Accounting* (CIMA, UK), 1988–89. `[NEEDS-CHECK — this British CIMA series is the usual origin citation for the *term* "throughput accounting" as distinct from Goldratt's "throughput"; I confirmed the attribution pattern in secondary literature but not the exact issue numbers and page ranges. Verify against CIMA/*Management Accounting* archives before citing page numbers.]`

**The argument.** Full-absorption cost accounting answers "what did this unit cost?" by spreading fixed overhead across units via allocation bases. Goldratt's charge is that this produces *decision-relevant lies*: it makes idle capacity look expensive, makes building unneeded inventory look profitable (because absorbed overhead is capitalized into stock), and makes the constraint invisible. Throughput accounting replaces the whole apparatus with **three numbers**:
- **Throughput (T)** — the rate at which the system generates money through sales: revenue minus **truly variable cost** (usually just raw materials). *Not* production; unsold output is not throughput.
- **Inventory / Investment (I)** — all the money tied up in things the system intends to sell (and the assets to make them).
- **Operating Expense (OE)** — all the money the system spends turning Inventory into Throughput (labor, most overhead — treated as largely fixed in the decision horizon).

The decision rule is brutally simple: a good action **raises T** while holding or lowering I and OE. Net profit ≈ T − OE; return relates T to I. Because labor is dumped into OE rather than allocated per unit, throughput accounting refuses to reward local busyness — exactly the behavior full costing rewards. The triad is *deliberately* crude: Goldratt argued that a simplified, constraint-aware measure that points at the right action beats a precise measure that points at the wrong one. Noreen–Smith–Mackey's independent study concluded that TOC's operational logic was sound and its accounting critique substantially fair, while cautioning that "throughput" thinking is a short-run decision tool, not a full replacement for financial accounting.

**Concepts to own.** Throughput (T) vs. output; the T/I/OE triad; **truly variable cost** vs. allocated cost; *net profit = T − OE*; why maximizing T-per-constraint-minute (not T-per-unit) is the right product-mix rule.

**Where it shows its age.** The "raw material is the only truly variable cost" assumption is a factory artifact; in service, software, and agent work the variable cost is something else entirely (tokens, API calls, compute-seconds). Throughput accounting also deliberately ignores long-run cost structure — useful for a decision, dangerous as a full control system. And its polemical framing ("cost accounting is the number-one enemy of productivity") overshoots: modern activity-based and time-driven costing recovered much of what Goldratt attacked.

### 2.3 Wolfgang Mewes — *Engpasskonzentrierte Strategie* (EKS): the independent German lineage

**Citations.**
- Wolfgang Mewes, *Die kybernetische Managementlehre (EKS)* — distributed as a closed correspondence course (*Fernlehrwerk*), Frankfurt am Main: Mewes-Verlag, from 1971 onward. The method was first taught from **1970**, initially under the name *Engpasskonzentrierte Verhaltens- und Führungsstrategie* and from 1971 as *Kybernetische Managementlehre (EKS)*; Mewes also used the labels *Energo-Kybernetische Strategie* and *Evolutionskonforme Strategie*. `[NEEDS-CHECK — biography, naming history, and course dates confirmed via German Wikipedia (Mewes and EKS articles); a catalog ISBN 3-922062-00-8 is cited on Wikipedia for the Mewes-Verlag edition. I could NOT confirm against the Deutsche Nationalbibliothek directly (portal.dnb.de returned an access-denied page during this pass). Because EKS was sold as proprietary correspondence lessons rather than trade books, no clean first-edition catalog line exists — this is exactly the honest-NEEDS-CHECK trail the module block anticipated.]`
- Wolfgang Mewes, earlier trade writings: *Das Goldene Buch des Berufserfolges* (1958) and *Alle Bilanzen sind falsch* (1959). `[NEEDS-CHECK — titles and years per German Wikipedia; not independently confirmed against DNB/WorldCat in this pass. The 1959 title "All balance sheets are false" is notable as an early anti-full-costing polemic and worth verifying for the session.]`
- Secondary/standard modern treatment: Kerstin Friedrich, Fredmund Malik, and Lothar J. Seiwert, *Das große 1×1 der Erfolgsstrategie: EKS® — Erfolg durch Spezialisierung*. Offenbach: Gabal. ISBN 978-3-86936-001-0. `[VERIFIED — authors, title, publisher (Gabal), ISBN confirmed via multiple bookseller and library records; this is the most-cited accessible synthesis of EKS. Note: several editions exist (the work traces back to earlier Friedrich editions in the 1990s); verify the specific edition year before quoting a page.]`
- Hans Bürkle (Hrsg.), *Mythos Strategie: Mit der richtigen Strategie zur Marktführerschaft*. Wiesbaden: Gabler / Springer Fachmedien, 2010. Book DOI 10.1007/978-3-8349-3597-7. `[VERIFIED — editor, title, publisher, and SpringerLink DOI confirmed; this is a Gabler volume in the EKS/Mewes lineage.]`

**The argument in plain words.** Independently of Goldratt, and earlier, Wolfgang Mewes built an entire strategy doctrine around the bottleneck. His root metaphor is not the factory but **Liebig's law of the minimum** (*Minimumgesetz*) from plant nutrition: a plant's growth is governed not by the nutrient in greatest supply but by the one in *shortest* supply; add more of an abundant nutrient and nothing happens — only relieving the scarcest one lets the plant grow. Mewes generalized this into a law of organizational growth: an enterprise (or a career, or a product) grows by finding and dissolving its **Engpass** — the single most constrictive limiting factor — rather than by broad, diffuse improvement. From this he derived the four EKS principles: **concentrate forces** rather than fragment them; orient everything to a sharply defined **target group** (*Zielgruppe*); find and occupy a **niche** (*Marktnische*); and develop deep **problem-solving competence** for that group's most pressing constraint, driving toward niche market leadership. Crucially, Mewes framed this cybernetically — the firm as a self-steering system reading feedback about where its binding constraint has moved — which is why his course sat under the title *Kybernetische Managementlehre*. His provocatively titled *Alle Bilanzen sind falsch* prefigures Goldratt: conventional balance-sheet and cost accounting, Mewes argued, measure the wrong things and hide the real constraint on growth.

**Concepts to own.** *Engpass* (the limiting bottleneck) as the master variable; the *Minimumgesetz* generalized from biology to strategy; **Kräftekonzentration** (concentration of forces); the *Zielgruppe/Nische* pairing; the cybernetic, feedback-steered view of where the constraint sits.

**Where it shows its age (and its evidentiary problems).** EKS was sold as proprietary correspondence material, not peer-reviewed or trade-published scholarship, and its claims of adoption by German *Hidden Champions* (via Hermann Simon and Bernd Venohr's later work) are suggestive rather than controlled evidence. The biological analogy is powerful but loose — "the minimum factor" is cleaner in a hydroponics tank than in a competitive market with many moving scarcities. And the doctrine's near-cult following in the German *Mittelstand* means secondary literature is often promotional. For a top-school session, EKS earns its place precisely as the **independent, earlier, German-language rediscovery of the same law** Goldratt would later dramatize — a genuine case of parallel invention, honestly caveated.

### 2.4 One further classic, justified: Liebig's *Minimumgesetz* itself

Because both lineages rest on it, the session should own the actual scientific source. **Justus von Liebig**, *Die organische Chemie in ihrer Anwendung auf Agricultur und Physiologie* (Braunschweig: Vieweg, 1840) popularized the law of the minimum; historians credit **Carl Sprengel** (1828) with the prior formulation, making "Liebig's law" itself a mild misattribution. `[VERIFIED — the Sprengel-vs-Liebig priority question is documented in F. Gröger, "Das Gesetz vom Minimum. Liebig oder Sprengel?", *Chemie in unserer Zeit*, 2010, and in van der Ploeg et al., *Soil Science Society of America Journal*, 1999.]` The wink for the module: the foundational law of bottleneck thinking is itself a story about crediting the wrong originator — a lesson the dossier applies to itself in §10.

---

## 3. THE MODERN LITERATURE (~2015–present)

1. **Victoria J. Mabin & Steven J. Balderstone, *The World of the Theory of Constraints: A Review of the International Literature*, Boca Raton: St. Lucie Press / CRC Press, 2000 (reissued Routledge).** `[VERIFIED — authors, title, publisher confirmed via Routledge/Taylor & Francis and CRC series listing.]` Slightly pre-window but the standard evidence base: a meta-review of documented TOC implementations reporting large median improvements in lead time, inventory, and due-date performance. Cite it to answer the faculty question "does TOC actually work, or is it just a novel?" — the answer is a reasonably strong evidence base, with publication-bias caveats.

2. **Marcelo Ikeziri et al., "Theory of constraints: review and bibliometric analysis," *International Journal of Production Research*, 57(15–16), 2019, 5068–5102.** `[VERIFIED — journal, volume, issue, year, and page range confirmed via IDEAS/RePEc listing for Taylor & Francis.]` A modern bibliometric map of four decades of TOC scholarship; useful for showing the field's shape, its concentration in operations/production journals, and its thin penetration of mainstream management-accounting theory.

3. **Eliyahu M. Goldratt, "Standing on the Shoulders of Giants: Production Concepts versus Production Applications — The Hitachi Tool Engineering Example," *Gestão & Produção*, 16(3), 2009, 333–343.** `[VERIFIED — author, title, journal, volume/issue, year, and pages confirmed via SciELO Brazil (pid S0104-530X2009000300002).]` Goldratt's own late positioning of TOC relative to Ford's flow and Ohno's TPS/lean — he argues all three are the same underlying logic (protect flow, subordinate to the constraint) applied under different conditions. The bridge text for connecting C8 to lean and to any "just use Kanban" objection.

4. **Utz Schäffer & Jürgen Weber, "Die Digitalisierung wird das Controlling radikal verändern" [Digitalization will radically change controlling], *Controlling & Management Review*, 60(6), 2016.** DOI 10.1007/s12176-016-0093-9. `[VERIFIED — authors, title, journal, and DOI confirmed via SpringerLink; an English version, "Digitalization will radically change controlling as we know it," appears in a 2019 Springer volume.]` From the leading German Controlling journal: as data becomes total and real-time, the controller's scarce resource shifts from *producing* numbers to *directing attention* to the few that matter — a direct analogue to subordinating a fully-instrumented system to one human's judgment.

5. **Klaus Möller, Utz Schäffer & Frank Verbeeten, "Digitalization in management accounting and control: an editorial," *Journal of Management Control*, 31(1–2), 2020, 1–8.** `[VERIFIED — authors, title, journal, year confirmed via SpringerLink/PMC.]` Frames the research agenda for management accounting when every process emits data; relevant to the ZEO claim that Controlling's instruments apply *more* cleanly to a fully-logged firm.

6. **Katherine C. Kellogg, Melissa A. Valentine & Angèle Christin, "Algorithms at Work: The New Contested Terrain of Control," *Academy of Management Annals*, 14(1), 2020, 366–410.** `[VERIFIED — authors, title, journal, volume/issue, year, and pages confirmed via the Academy of Management and the authors' posted PDF.]` The state-of-the-art on algorithmic management of *humans*. Cite it as the boundary marker: it catalogs the harms of instrumenting people — and by contrast sharpens why instrumenting *agents* (machines) in a ZEO is a different ethical object. Essential for §6's Taylorism trap.

---

## 4. WHAT THE AI DISCOURSE NEVER LEARNED (AND CONSTRAINT THEORY KNEW)

**4.1 "Optimize the whole pipeline" re-derives the local-optimum disease.** The reflex in agent engineering is to shave latency and cost at every stage — cache this, batch that, quantize the model on step 4 — treating each subprocess as an independent efficiency to maximize. Goldratt's matchstick-and-dice game showed forty years ago why this fails: in a chain of dependent steps with fluctuation, speeding up a non-constraint does not raise system throughput; it just piles work in front of the real limit. If the binding constraint is the operator's review capacity, making the agents 30% faster produces 30% more work queued for the same human — measurably *worse*. TOC named the cure (subordinate the non-constraints; do not activate what you cannot pull through) before "AI pipeline optimization" existed as a phrase.

**4.2 Token dashboards reinvent full-absorption costing's overhead-allocation mistake.** The instinct to compute a fully-loaded "cost per agent" or "cost per task" — spreading fixed compute, subscription, and tooling overhead across tasks — is exactly the absorption accounting Goldratt and, earlier, Mewes (*Alle Bilanzen sind falsch*) attacked. It makes idle-but-cheap agent capacity look "expensive," rewards keeping agents busy to "absorb" their allocated cost, and buries the one number that governs the system: throughput per operator-minute. Throughput accounting's answer — measure T, I, and OE; treat elastic compute as OE, not as an allocated per-unit charge; maximize throughput per *constraint*-minute — is the correct decision frame, and the agent-cost discourse is busily rediscovering the wrong one.

**4.3 "More agents / more parallelism" ignores the constraint-subordination rule.** Scaling laws of the agent-ops world assume adding workers adds output. In a chain governed by a single human bottleneck, adding agent capacity past the constraint's absorption rate elevates the *wrong* resource — step 4 (elevate) applied before step 3 (subordinate) is even satisfied. Goldratt's sequence is strict for a reason: you exploit and subordinate to the current constraint *before* spending to elevate anything, and you never elevate a non-constraint at all. The AI-scaling narrative has no equivalent of "don't elevate a non-constraint," which is why ZEO practice needs the explicit standing law in §8's receipt slot.

Each of these is sourced on both sides — the AI practice from the agent-ops literature and tooling conventions, the correction from *The Goal*, *The Haystack Syndrome*, Noreen–Smith–Mackey, and Mewes — and none is offered smugly: the AI field is re-deriving hard-won lessons at speed, which is admirable; the point is that a 1984 factory novel and a 1970 German correspondence course already hold the answer key.

---

## 5. TEACHING CASES

**5.1 The Goldratt–Hitachi Tool Engineering case (documented).** In "Standing on the Shoulders of Giants" (2009), Goldratt walks through Hitachi Tool Engineering's application of TOC/DBR to a metal-cutting-tool operation, reporting substantial lead-time and throughput gains from subordinating the plant to its constraint and comparing the logic explicitly to Ford's flow lines and Ohno's TPS. `[VERIFIED — source citation confirmed via SciELO.]` *Demonstrates:* the five focusing steps in a real plant, and that TOC, lean, and Ford flow are one logic under different conditions. *Where it breaks down:* it is the theorist's own account of his method's success — persuasive but not independent; pair it with the Mabin–Balderstone meta-review for arms-length evidence.

**5.2 The Mabin–Balderstone evidence base (natural meta-experiment).** Rather than one firm, use their review of ~80+ documented TOC cases across industries, which reports median double-digit improvements in cycle time, inventory reduction, and due-date adherence. `[VERIFIED — source confirmed via Routledge/CRC.]` *Demonstrates:* that constraint subordination generalizes beyond a single anecdote. *Where it breaks down:* publication bias (failed implementations rarely get written up), and the cases are overwhelmingly physical manufacturing — the very gap a ZEO's knowledge-work application must bridge.

**5.3 The German *Hidden Champions* / EKS lineage (contested field case).** Hermann Simon's *Hidden Champions* research and Bernd Venohr's *Wachsen wie Würth* (Campus, 2006) document German *Mittelstand* world-market leaders who grew by extreme focus on a narrow niche and its most pressing customer constraint — the EKS pattern in the wild. `[VERIFIED — Simon, *Die heimlichen Gewinner* (Campus, 1996) and the English *Hidden Champions* (Harvard Business School Press, 1996); Venohr, *Wachsen wie Würth* (Campus, 2006) confirmed via publisher and library records.]` *Demonstrates:* concentrating force on one bottleneck/niche as a growth engine, independent of Goldratt. *Where it breaks down:* the EKS-adoption claim is retrospective and correlational; these firms may embody the principle without having run Mewes's course, so present it as illustration of the *pattern*, not proof of the *doctrine*.

---

## 6. MISCONCEPTIONS & TRAPS

- **"Improve everything and the system improves."** The single most expensive intuition in the room. The matchstick-and-dice demonstration exists specifically to kill it: local improvements at non-constraints add cost and inventory, not throughput.
- **"The bottleneck is a machine/tool problem — find the slow component."** The constraint is often a *policy* (a batch rule, a sign-off gate, a metric that rewards busyness), not a physical resource. In a ZEO the constraint is a *person's attention*, which no profiler will surface.
- **"Throughput accounting is just contribution margin with a new name."** Related but not identical: contribution margin is per-unit; throughput accounting maximizes throughput *per constraint-minute* and treats labor as fixed OE rather than a variable per-unit cost. The constraint denominator is the whole point.
- **"Idle capacity is waste."** Full-costing thinking says yes; TOC says a non-constraint *must* have protective idle time, or it cannot recover fluctuations and feed the constraint reliably. In a ZEO this flips a moral intuition: **agents idling is correct and cheap; a maxed-out human is the actual failure.**
- **The pillar's recurring trap — "isn't measuring everything just surveillance/Taylorism?"** The honest answer distinguishes the *object* of measurement. Kellogg, Valentine & Christin (2020) document real harms when algorithmic control is aimed at *people* — opacity, intensification, loss of autonomy. A ZEO measures **agents**: software processes whose work is legitimately, fully instrumented, with no dignity interest, no fatigue, no coercion. The instrument that would be oppressive pointed at a human is simply telemetry pointed at a machine. The one human in the system is measured *only* to protect their constraint — to keep them from being the idle-maker or the overloaded machine — which is the opposite of Taylorist intensification. Instructor must draw this line explicitly; it is the module's ethical spine.

---

## 7. GLOSSARY (German · standard English · ZEO rendering)

| German | Standard English rendering | ZEO rendering |
|---|---|---|
| **Engpass** | bottleneck / constraint | the operator-minute — the one human's finite review-and-authorize capacity |
| **Engpasskonzentration** | concentration on the bottleneck | subordinating the whole agent org to the operator's throughput |
| **Minimumgesetz** | law of the minimum (Liebig) | growth is set by the scarcest resource — here, human attention, not compute |
| **Durchsatz** | throughput | closed, accepted work product per operator-session — not tokens emitted |
| **Durchsatzrechnung** | throughput accounting | steering by T, I, OE with the operator-minute as the constraint denominator |
| **Deckungsbeitrag** | contribution margin | value of accepted output minus truly variable cost (compute/API), per constraint-minute |
| **Leistungsgrad / Auslastung** | activation / utilization | agent utilization is nearly free and may run low by design; only operator utilization is protected |
| **Kräftekonzentration** | concentration of forces | point all agent capacity at the task currently gating the operator's throughput |
| **Bestand** | inventory / work-in-process | queue of agent output awaiting human review — the ZEO's most dangerous accumulation |
| **Betriebskosten** | operating expense | elastic compute, subscriptions, tooling — treated as OE, never allocated per task |
| **Unterordnung** | subordination | the standing rule that every non-constraint yields to the operator's production session |
| **Kybernetische Steuerung** | cybernetic control / feedback steering | the org reads its own logs to detect where the human constraint has shifted |
| **Puffer** | buffer | protective idle agent capacity and time-slack that shields the operator from fluctuation |
| **Nachhaltige Taktung** | sustainable cadence | throughput accounting applied to a one-human firm: a pace the constraint can hold indefinitely |

---

## 8. THE 90-MINUTE SESSION ARC

**0:00–0:10 — Cold open.** Project two dashboards from a ZEO week. Dashboard A: agent utilization at 47%, "1,900 tasks generated." Dashboard B: 61 of those tasks reviewed and closed by the human; 1,839 sitting in a review queue; operator worked 11 hours. Ask: *which number is the throughput?* Let the room chase agent utilization for a minute, then land Herbie the slow hiker: the system's output is 61, and everything upstream of the human just built inventory.

**0:10–0:35 — Case discussion.** Primary case: the Goldratt–Hitachi Tool Engineering example (§5.1), with the Mabin–Balderstone evidence base (§5.2) as the "does this generalize?" foil.
Three discussion questions, verbatim:
1. "Hitachi had a physical furnace as its constraint. Name the constraint in an organization whose workers are AI agents and whose compute is elastic — and defend why it is *not* any machine."
2. "You can make every agent 40% faster tomorrow at trivial cost. Under the five focusing steps, when is that a mistake — and what does it do to the review queue?"
3. "Throughput accounting treats labor as fixed operating expense and refuses to allocate it per unit. In a one-human firm, whose 'labor' is the constraint — and what breaks if you try to compute a fully-loaded cost per agent-task?"

**0:35–0:60 — Theory lecture.** The five focusing steps, with **subordinate** as the load-bearing verb. Dependent events + fluctuation (why local optima do not sum). The T/I/OE triad and throughput accounting as the deliberately simplified counter-model to full costing. Then the twin lineage: Mewes's *Engpasskonzentrierte Strategie* and the *Minimumgesetz*, presented as the earlier, independent, German rediscovery of the same law — with the honest caveat that EKS's evidence is a correspondence course and a following, not a controlled trial.

**0:60–0:80 — ZEO application, built around the receipt slot. THE NUMBERS MOMENT.** Give students a ZEO week's data shape:
- Operator available time: 600 minutes/session.
- Mean human review+authorize time per agent deliverable: 8 minutes.
- Truly variable cost per deliverable (compute/API): $0.40. Accepted-deliverable value: $50.
- Agents produced 1,900 candidate deliverables this week; compute for all of them: $760 (OE-ish, elastic).

Students compute: **constraint capacity** = 600 / 8 = **75 deliverables/session** — the hard ceiling, independent of how many the agents emit. **Throughput** = 75 × ($50 − $0.40) = **$3,720/session**, *not* 1,900 × anything. Then the punchline calculation: halving review time to 4 min (better agent output quality → less human rework) doubles constraint capacity to 150 and throughput to ~$7,440 — whereas *doubling agent output* to 3,800 candidates changes throughput by **$0** and grows the queue by 1,825. This is exploiting/elevating the constraint vs. elevating a non-constraint, in one arithmetic. The receipt lands here: the ZEO's **standing law that engineering yields to the operator's production session** — the constraint-subordination rule in the org's own words — is the institutional form of "subordinate everything to step 3."

**0:80–0:90 — Synthesis + design-journal prompt.** Synthesis: a ZEO is a throughput system with exactly one constraint — the operator-minute — and Controlling's oldest counter-model, throughput accounting, is the missing manual for steering it; the human must be neither the idle-maker nor the overloaded machine.
Design-journal prompt, verbatim: *"Name your organization's current constraint in one sentence, and state the resource you are most tempted to optimize instead. Then write the standing rule — in your org's own words — that forces every non-constraint activity to yield to the constraint's production session. If you cannot write that rule, you do not yet know your bottleneck."*

---

## 9. CONNECTIONS

- **M2 (growth constraint):** C8 supplies the mechanism — a firm grows by dissolving its one binding constraint (Mewes's *Minimumgesetz*), so M2's limit-to-growth is a bottleneck to be found and subordinated to, not a wall.
- **M15 (pathologies):** the queue of unreviewed agent output is a named ZEO pathology — inventory masquerading as productivity; C8 gives the diagnostic (throughput ≠ output).
- **M16 (capstone):** C8 is the pillar's synthesis and hands the constraint-subordination law up to the capstone as the organizing principle of a one-human firm.
- **C1 (the pillar's opening / steering-by-numbers):** C8 closes the loop C1 opened — the promise that Controlling's instruments fit a fully-instrumented firm is cashed out here as throughput accounting on the operator-minute.
- **C5 (cost accounting / GPK / contribution margin, per pillar sequence):** C8 is the deliberate counter-model to C5's full-cost machinery — throughput accounting is what you reach for when allocation hides the constraint.

---

## 10. OPEN QUESTIONS FOR ROD

1. **Receipt wording.** The module needs the ZEO's *actual standing law* that "engineering yields to the operator's production session." Please supply the rule verbatim from your org's docs; the session's numbers moment and design-journal prompt are built to frame it but must not invent it.
2. **Anchor flag — Mewes/EKS is thinly citable, as expected.** The German-Wikipedia-sourced details (course dates, ISBN 3-922062-00-8, the 1958/1959 trade titles) could not be confirmed against DNB in this pass (portal.dnb.de blocked access). Do you want me to push a second verification pass via WorldCat/DNB before the session goes to German-speaking faculty, or is the honest NEEDS-CHECK trail acceptable as scholarship-in-progress? Recommendation: verify at least *Alle Bilanzen sind falsch* (1959), since it is rhetorically central.
3. **Anchor flag — better originating text for throughput accounting's triad.** The module block points to *The Haystack Syndrome* for the T/I/OE triad; that is correct as the fullest statement, but the triad first appears in *The Goal* (1984) and the *term* "throughput accounting" is arguably owed to Galloway & Waldron's 1988 CIMA series, not to Goldratt. Recommend crediting Goldratt for the *concept* and Galloway/Waldron for the *label* — both flagged NEEDS-CHECK on exact page/issue. Confirm you want both credited.
4. **Anchor flag — minor date discrepancy.** *The Haystack Syndrome* first edition: North River Press and Internet Archive give 1990; English Wikipedia gives 1991. Using 1990; flag if you need a page-exact quotation (edition matters for pagination).
5. **Liebig vs. Sprengel.** The *Minimumgesetz* is conventionally "Liebig's law" but priority is Sprengel's (1828). Worth a one-line aside in the session (it mirrors the module's own citation-hygiene theme) — include it, or cut for time?
6. **Scope of the ethics segment.** §6 draws the agents-vs-people line using Kellogg/Valentine/Christin. Confirm how hard you want to press the "measuring agents is not surveillance" claim in a top-school room that will include labor-studies faculty; I have written it defensibly but not defiantly.

---

*End of dossier. Citations tagged [VERIFIED]/[NEEDS-CHECK] inline per the German-source protocol. No fabricated citations, page numbers, or translations; where a German passage is characterized, it is rendered from secondary literature and marked as such.*
