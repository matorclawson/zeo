# Operator direction: token budgets per account, and choosing work as an optimization problem

**Created:** 2026-10-31T19:17:11Z, Architect, from the operator's message. Status: ACTIVE. Owners: zeocontrolling (measures and estimates), zeo-rt (decides).

Adds to DIRECTION-operator-capacity-tracking-controlling-runtime-2026-10-31.md.

## His words

> we also need to keep track of token consumption, the vendors don't reveal numbers but we need to develop an understanding "anthropic give us 2B tokens per week, this is what we want to achieve with that" even if that number is an approximation and likely they don't keep it constant, ultimately, this is an optimization problem, convex, operations research: we have this constrained inputs, how can we maximize or minimize the output

## What this asks for, as the Architect reads it

1. **Implied allowance per account.** From each account's tokens against its percent-used moves, estimate what 100 percent means in tokens, with a range and its drift over time. Separate new tokens from cache reads, since vendors may weigh them differently. Measured estimate, never presented as the vendor's number.
2. **Cost per delivery.** Tokens per seat (Kostenstelle) and per delivery (Kostentraeger): merged PR, gate, review, published piece. Overhead shown apart: mail turns, timers, record carriers, context rereads.
3. **The problem written down.** Inputs: account allowances until each reset, reset dates, seats and harness each can run on, move cost, gate slots. Decision: which seat works on which account, and what work is funded first. Objective: value of commitments delivered by their deadlines. Value weights are his, proposed by the Architect from the portfolio, and class and newsletters rank by his calendar. Constraints include: parking seats is not the answer he wants, so a seat left unfunded is reported to him as a result and never done quietly.
4. **Solver.** Linear program or plain greedy first; no new dependency without the Architect's word. Output is a recommendation with its assumptions, and it says how wrong the estimates can be before the answer changes.
