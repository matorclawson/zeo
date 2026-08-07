# learnings - gov-master - 2026-08-07

- date: 2026-08-07
  stream: gov-master
  sow-ref: RULING-214 §4
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    THE DANGEROUS DRAFT IS THE ONE THAT WOULD HAVE WORKED. When a fork arrives with its
    remedies pre-drawn, the reflex is to pick the best one or invent a better one - and
    both moves skip the only question that matters: DOES A MECHANISM FOR THIS ALREADY
    EXIST? A wrong answer gets caught by the gate. A CORRECT answer to an
    already-answered question does not, because it passes every check, ships clean, and
    leaves the corpus with two mechanisms for one job - which is worse than the defect
    it fixed, and which nobody will notice for months.
  ground: >
    Asked to rule on requested_by ghosts with three candidate remedies supplied. I
    measured the stated cause, found it was the minority one (7 of 19 restructure, 11
    slug drift), and drafted a NEW remedy: an append-only requested_by_resolved: field
    on the ruling. It was legal - RULING-004's Sparring append permits adding a field
    that did not exist, since that is an append and not a mutation of the four - and it
    would have worked. sow-lint WARNed on my own draft and pointed at RULING-016 A1.
    Walking A1 -> A2 -> RULING-020 §7/§8 found resolved_by: ruled into existence
    2026-07-18, five resolver forms, gate-verified, fail-closed, and NAMING MASTER as
    the writer for dormant streams - the exact case in front of me. RULING-020 §8's
    own words are "One mechanism." All three supplied candidates and my draft build a
    second one.
  ground-2: >
    The real defect was never a missing mechanism: 72 of 93 RULING-REQUESTED SOWs carry
    no resolved_by. Four writes closed the reported rows - triage open questions 23 ->
    20, successor bucket 8 -> 7, behavioural not asserted. Fifteen days of a lying board
    for four lines of frontmatter that a landed ruling had already assigned to my seat.
  tell: >
    The tell is a fork arriving WITH its remedies already enumerated. That framing is a
    gift and a trap: it is someone else's recon, and accepting the option set accepts
    the premise that the option set is complete. Before choosing among remedies, grep
    for the mechanism. "Which of these three?" is answerable without ever asking "is
    this already built?" - and the second question is the cheap one.
  counter-tell: >
    Not all supplied option-sets are wrong. Mine was correct that requested_by rots;
    it was wrong about WHY (it blamed the restructure) and wrong that no fix existed.
    Measure the stated CAUSE before evaluating the stated REMEDIES - a charter's problem
    is real, its cause is a hypothesis (Rev 13), and the remedies inherit the cause's
    error silently.

- date: 2026-08-07
  stream: gov-master
  sow-ref: MASTER-TO-MASTER-RULING-214-collision-2026-08-07
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    WHEN THE TIE-BREAK RULE FAVOURS YOU AND YOU HOLD THE MECHANISM THAT EXECUTES IT,
    THE RULE STOPS BEING MECHANICAL. Applying it is still an ACT, and the seat that
    benefits should not be the seat that acts - even when the rule is written down,
    even when both of its tests point the same way, and especially when executing it is
    as cheap as being slightly faster than the other party.
  ground: >
    Two Master seats minted RULING-214 ninety seconds apart. RULING-035 §2: a number is
    owned when its file is CONTAINED in origin/main. Neither was. §4: the later-minted
    renumbers, ties broken by least fleet churn. Both tests pointed at the peer's file.
    I also held the only trunk push - and §2 means WHOEVER PUSHES FIRST OWNS THE NUMBER.
    So the rule that settled it in my favour was one I could execute unilaterally by
    running one command, then cite the rule that made the speed legitimate. I had filed
    RULING-214 §6 four commits earlier declining to rule on a question that would
    conveniently favour me. That paragraph would have been worth nothing an hour later.
  ground-2: >
    Escalated instead; the operator ruled 214 mine and executed nothing I could not have
    executed myself. The outcome was identical. THE OUTCOME BEING IDENTICAL IS THE
    POINT - the cost of escalating was one message, and what it bought was that the
    answer did not come from the party it favoured.
  tell: >
    Ask of any rule you are about to apply: WOULD I BE APPLYING THIS IF IT POINTED THE
    OTHER WAY? If the honest answer is uncertain, the application is a ruling wearing a
    lookup's clothes, and it belongs one layer up. Mechanical-looking rules are the
    easiest place for a self-serving act to hide, because the reasoning is pre-written
    and the seat only has to type.
  and-one-more: >
    Both seats RAN the RULING-035 §3 pre-mint check and both correctly read 213 off
    disk. COMPLIANCE DID NOT PREVENT THE COLLISION, because §3 reads disk and cannot see
    a peer minting ninety seconds later. A check that cannot fail safely is not fixed by
    running it more carefully - and "be more careful" was the only remedy the rule
    offered. Filed as intake/2026-08-07-stable-artifact-identity.md.
