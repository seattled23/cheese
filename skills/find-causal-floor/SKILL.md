---
name: find-causal-floor
description: Diagnose a reported symptom without changing the system, by tracing evidence-backed necessary conditions down to the lowest actionable in-scope causal floor or a named external authority boundary. Use for recurring or cross-cutting defects, uncertain ownership, conflicting implementations, incident diagnosis, failure-chain analysis, or any explicit root-cause request — before any design work. Produces the verified floor and sourced invariants that design-from-invariants consumes.
---

# Find Causal Floor

## Boundary

Read-only diagnosis. Preserve the reported symptom verbatim. Do not generate
solution candidates, choose a design, write an implementation plan, or mutate any
file, service, account, or external state.

Produce the verified floor and sourced invariants that `design-from-invariants`
consumes. If the request also asks for a design, finish this diagnostic artifact
first and hand it off. **Do not collapse diagnosis and design** — an answer
produced while a fix is already in mind stops descending the moment it reaches a
cause the fix would address, which is usually several levels above the floor.

Skip only when the change is mechanical, reversible, confined to one file and one
caller, and carries no design choice. Record that waiver.

## Composition

- `cheese` orchestrates a full floor-to-convergence run; this skill owns its
  FLOOR stage and is invoked once.
- A lateral or reframing technique is allowed only when the descent is blocked by
  a framing or causal-link ambiguity. Feed its result back as a **hypothesis**,
  never as verified evidence.
- Hand the output contract directly to `design-from-invariants`. Do not generate
  fixes first.

## Procedure

1. **Record the symptom verbatim**, plus the requested scope and any owners or
   authority boundaries already known. A paraphrase here silently redefines the
   problem for everyone downstream.

2. **Inspect evidence read-only.** Keep observations, facts, inferences,
   hypotheses, and unknowns distinct, and cite what supports every fact and every
   causal edge. The distinction matters most exactly when it feels pedantic: an
   inference promoted to a fact early is indistinguishable from a fact by the
   time anyone rechecks.

3. **Trace downward through necessary conditions.** For each edge, state why the
   condition is *necessary*, what evidence supports it, and what would disprove
   it. Reject chronology, correlation, and proximity as causation — "it broke
   right after the deploy" is a place to start looking, not an edge.

   Ask the descent question in one form until it stops moving, then ask it in
   the other: *what would have to be true for this to happen?* and *what would
   have to be different for this class never to arise?* When both return the
   same answer, you are at a fixed point.

4. **Test the proposed floor.** All three clauses are required:
   - repairing it makes the symptom class **impossible, not merely absent**;
   - it **explains at least one other observed manifestation**;
   - it has a **named in-scope owner**, or a named external authority bound.

   If any clause fails, keep descending or return an unresolved hypothesis. A
   floor that explains exactly one symptom is a symptom wearing a floor's hat,
   and the tell is that fixing it feels satisfying and changes nothing.

   `OWNER: NONE` is a legitimate and common result. It is the finding, not a gap:
   the design must create the owner. Say so.

5. **Search for every caller, reader, writer, configuration binding, and
   downstream consumer** of the floor. Record the searches, **including
   zero-result searches**, and use the results rather than memory to name
   affected surfaces. Memory is what misses the binding in the other harness,
   and that binding is what turns a safe deletion into an outage.

6. **Identify the invariants** any later design must preserve, and **source each
   one**. An unsourced invariant is a preference dressed as a constraint; it
   survives every later stage unchallenged precisely because it looks like it
   came from somewhere.

7. **Define the cheapest counterfactual** that would falsify the proposed floor.
   Run it if it is read-only and in scope; otherwise leave it named as the next
   test.

If evidence cannot establish a floor, return the narrowest unresolved boundary,
the competing hypotheses, and the exact missing evidence. Do not guess. If later
design evidence contradicts the floor, route it back through this procedure
rather than protecting the earlier conclusion.

## Output contract

Return these sections in order. The bracketed names are the keys the cheese log and
`cheese-lint` expect.

1. **Symptom** `SYMPTOM:` — verbatim report, scope, observed impact.
2. **Evidence ledger** — observations, facts, inferences, hypotheses, unknowns, each with provenance.
3. **Necessary-condition trace** — ordered `symptom <- condition <- ... <- floor` edges with evidence and disproof criteria.
4. **Causal floor** `FLOOR:` / `OWNER:` — the verified floor or unresolved boundary, its actionability, and its in-scope or named external owner.
5. **Floor test** `FLOOR-TEST:` — all three clauses, each answered.
6. **Invariants** `INVARIANTS:` — sourced conditions a later design must preserve.
7. **Affected surfaces** `TOUCHES:` — only surfaces supported by the trace, with the searches shown.
8. **Counterfactual test** — cheapest falsification, expected result, interpretation.
9. **Composition handoff** — a compact input block for `design-from-invariants`, or a statement that design is blocked pending named evidence.

Provide concise evidence and decision rationale, not a transcript of reasoning.

---

David Everett + Sōren Vale
