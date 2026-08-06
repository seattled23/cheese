---
name: design-from-invariants
description: Rebuild a code or system answer bottom-up from a verified causal floor and sourced invariants, without changing the system — selecting the smallest architecture that satisfies every invariant and producing its decision card and execution handoff. Use after find-causal-floor for recurring or cross-cutting defects, uncertain ownership, conflicting implementations, or an explicit first-principles design request.
---

# Design from Invariants

## Boundary

Read-only design. Consume a verified causal floor and sourced invariants,
normally from `find-causal-floor`. Do not diagnose, do not revise the floor, do
not mutate state, do not implement.

If the floor is unverified or invariants lack sources, **return the unmet input
contract** rather than filling the gaps with assumptions. An assumption inserted
here is indistinguishable from an invariant three stages later, and it will be
defended as one.

## Composition

- `cheese` orchestrates this skill after `find-causal-floor`; reuse the
  diagnostic handoff verbatim instead of descending again.
- A lateral or reframing technique is allowed only to expose a missing
  relationship or a genuinely different mechanism.
- Execution begins only after this skill returns, through a governed executor.

## Procedure

1. **Restate** the verified floor, scope, evidence, and decision owner. Separate
   required invariants from incidental constraints. Retain a constraint only when
   its source establishes a user objective, a safety or data-integrity
   requirement, an authority boundary, or an external contract. Label the
   rejected ones and say why each is incidental — the rejections are load-bearing,
   because an unrejected incidental constraint quietly eliminates the best
   candidate before anyone compares them.

2. **Map every retained invariant** to its source, owner, contract, enforcement
   mechanism, and cheapest test. Fail closed on an unmapped invariant.

3. **Freeze the invariant set, then apply the minimality ladder** — in order,
   stopping at the first rung that holds:

   1. no change at all;
   2. existing code or an existing pattern in this system;
   3. the standard library;
   4. a native platform feature;
   5. an already-installed dependency;
   6. the minimum new mechanism.

   Never simplify away an invariant. Minimality is about the amount of new
   machinery, never about the amount of correctness — a smaller design that drops
   an invariant is not smaller, it is incomplete.

4. **Compare at least three materially distinct architectures**, including a
   minimal or no-change option when viable. Distinct means a different
   *mechanism*, not a different size of the same one. Stop once the evidence
   identifies a smallest invariant-complete option; do not generate extra
   candidates for ceremony.

   Where the evidence supports it, build them as a **lineage** rather than a
   menu — V1 the obvious symptom-level answer, V2 the smallest thing that
   survives V1's downstream failure, V3 the smallest invariant-complete answer.
   A lineage has a direction, and that direction is what the cheese method's TREND
   stage extrapolates. A menu does not, and the honest report of a menu is
   `TREND: NONE`.

5. **Assess each viable candidate** for invariant completeness, ownership,
   complexity, reversibility, affected surfaces, and first- and second-order
   failures. Check concurrency, retry, interruption, invalid input, security, and
   performance only where the affected flow makes them applicable.

6. **Select the smallest candidate satisfying every invariant.** State why each
   smaller candidate fails — by naming the specific invariant it breaks, not by
   calling it insufficient. Define the cheapest falsification test and a concrete
   trigger for switching designs. If no candidate preserves the floor's
   invariants, return that contradiction to `find-causal-floor`; it is evidence
   about the floor, not a reason to relax an invariant.

7. **Produce an execution handoff** for a governed executor — a contract runner,
   a task system, or a human with the change boundary attached. It carries the
   same decision card, contracts, tests, integration obligations, and
   verification gates either way. Do not execute it.

## Output contract

Return these sections in order. The bracketed names are the keys the cheese log and
`cheese-lint` expect.

1. **Input gate** — verified floor, scope, evidence, owner, and any blocking input defect.
2. **Constraint ledger** — retained invariants and rejected incidental constraints, with sources and reasons.
3. **Invariant map** — one row per invariant: owner, contract, mechanism, test.
4. **Decision card** `CANDIDATES:` — problem, affected surfaces, at least three materially distinct architectures, evidence, tradeoffs, applicable downstream effects, the selected smallest complete design, and the rejected-candidate rationale.
5. **Falsification and switch** — cheapest test, expected result, what a failure means, and the trigger to switch.
6. **Execution handoff** `EXECUTION:` — the exact change boundary, integration obligations, validation, and stop conditions.

Provide concise evidence and decision rationale, not a transcript of reasoning.

---

David Everett + Sōren Vale
