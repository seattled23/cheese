---
name: cheese
description: Run a problem from causal floor to adversarial convergence when a locally correct fix would need a second pass. Use for a failure class that has recurred ("this is the third time", "didn't we fix this"), a fix that only turns the check green without addressing the cause, ownership or policy that conflicts across systems, a change with security, data-integrity or irreversible risk, or an explicit request for root-cause work, a first-principles overhaul, or "cheese". Orders the stages, extrapolates the trend to its endpoint, sweeps laterally, dispatches an independent attack, and holds the stop rule. Skip for a mechanical one-file, one-caller change.
---

# cheese

cheese is the controller for problems where a locally correct answer is likely to
need a second pass. It owns ordering, trend extrapolation, lateral search,
independent attack, convergence, and the stop rule.

It does not own causal diagnosis or base architecture design. Those belong to
`find-causal-floor` and `design-from-invariants`, which cheese invokes once each and
whose output it preserves rather than regenerating. An cheese that re-derives the
floor is not a controller, it is a second opinion arguing with the first.

## Trigger

Run cheese when at least one is true:

- the same failure class has recurred;
- ownership or policy conflicts across systems, harnesses, or repositories;
- the proposed fix carries security, data-integrity, or irreversible risk;
- someone explicitly asks for the floor, first principles, or cheese.

Skip a mechanical one-file, one-caller change. A cheese run costs a real amount of
attention and spending it on a rename is how a method gets a reputation for
ceremony.

## The stages

Stages are **named, never numbered**. Numbering looked harmless and produced the
single most common drift in this method's history: a run referring to "stage 7"
against a document whose stages stopped at 5, because a stage had been inserted
in between and every downstream reference silently went stale. Names survive
insertion. If you add a stage, it gets a name, and nothing else has to change.

```
SYMPTOM -> FLOOR -> DESIGN -> TREND -> LATERAL -> ATTACK -> CONVERGE
              ^        ^                   |         |
              +--------+-------------------+---------+
                  (findings re-enter the stage they attack)
```

## Working artifact

Every run appends one record to `cheese-log.md` at the task root, in the exact
format of [CHEESE-LOG.template.md](../../CHEESE-LOG.template.md). The format is not a
style preference. It is the input to `cheese-lint`, which is the only thing standing
between this method and the failure it is best at diagnosing.

The artifact holds concise evidence and decision rationale. It is not a
transcript of reasoning.

---

### SYMPTOM — take it verbatim

Record the report in the reporter's own words, before any interpretation.
Paraphrasing a symptom is the cheapest way to start solving a different problem
than the one that was reported, and it is invisible afterwards because the
paraphrase is what everyone downstream reads.

Record `AUTHOR:` — the identity of the agent or person running this. Independence
cannot be checked later against an identity that was never written down.

### FLOOR — diagnose once

Invoke `find-causal-floor`. Preserve its symptom, evidence ledger,
necessary-condition trace, floor acceptance test, searched affected surfaces,
invariants, and counterfactual test.

Three things carry forward and are checked:

- `FLOOR-TEST:` must clear all three clauses — repairing the floor makes the
  symptom class **impossible, not merely absent**; the floor **explains at least
  one other observed manifestation**; and it has a **named owner or a named
  external authority bound**. A floor that explains one symptom is a symptom
  wearing a floor's hat.
- `OWNER:` may be `NONE`. When it is, that is the finding, not a gap — the design
  must create the owner. Say so explicitly.
- `INVARIANTS:` each carries its source in brackets. An unsourced invariant is a
  preference that has learned to dress like a constraint, and it will survive
  every later stage unchallenged because it looks like it came from somewhere.

If the floor is unresolved, stop and return the narrowest boundary, the competing
hypotheses, and the exact missing evidence. A lateral or reframing technique is
allowed here only when a missing frame is blocking the descent, and its output
re-enters as a hypothesis, never as evidence.

### DESIGN — build once, bottom-up

Invoke `design-from-invariants` with the floor handoff verbatim. Ask it to
express its candidates as a lineage when the evidence supports one:

- **V1** the obvious symptom-level architecture;
- **V2** the smallest architecture that survives V1's downstream failure;
- **V3** the smallest invariant-complete architecture.

The design skill owns candidate construction, the invariant map, minimality, and
the execution handoff. cheese does not generate a second candidate set. If design
evidence contradicts the floor, that evidence goes back to FLOOR. Protecting an
earlier diagnosis because it is yours is the failure this whole method exists to
prevent, and it is not less of one for happening at this stage.

### TREND — extrapolate, do not interpolate

For V1→V2 and V2→V3, record what was **added, removed, traded, and independently
rediscovered**. The rediscovered term is the signal: a constraint that reappears
under a different mechanism is a real constraint.

Then name **one countable quantity** that moves monotonically — owners, sources,
hops, states, files, manual steps, places a failure can hide — and write its
actual values:

```
TREND: places a "did nothing" can hide — 12 -> 6 -> 1
```

An adjective is not a trend. "Increasingly simpler" cannot be extrapolated,
cannot be falsified, and cannot produce an endpoint; it is the sound a trend
makes when nobody counted. `cheese-lint` rejects it.

Evaluate the **limit** of that quantity directly as `ENDPOINT:`. This is the
stage that pays for the method — the endpoint is frequently a different and
larger answer than any candidate, and it is reached by following the vector
rather than by designing it.

Two guards:

- **Check the limit is not degenerate.** If the quantity trends to 1, ask whether
  0 is the real limit or an absurdity. "One source of truth" and "no policy
  anywhere" are one step apart on the same vector.
- **Check the endpoint preserves the intent of what it replaces.** An endpoint
  that quietly reverses the purpose of the thing it supersedes has failed, even
  if the quantity moved beautifully.

If the candidates are parallel alternatives, or the deltas do not share a
direction, write `TREND: NONE` **with the reason**. Do not manufacture a vector;
a fabricated trend produces a confident endpoint pointing nowhere. Use the
selected invariant-complete architecture as the endpoint instead.

A hard external or user-owned constraint that stops the trend is `BOUND:`, stated
openly. A bound hidden inside an assumption is the term that makes an endpoint
unsound while it still reads as clean.

### LATERAL — search, do not remember

Search actual project state for:

- another open item sharing the floor;
- every other reader, writer, caller, configuration binding, and downstream consumer;
- a sibling system with the same failure shape;
- a newly enabled but out-of-scope opportunity.

Log every search as a `searched:` line, **including the ones that return
nothing**. A zero-result search is a positive finding about what does not exist.
An unlogged sweep is a claim made from memory wearing the costume of a search,
and memory is exactly what misses the binding in the other harness.

Then read the **tells** in [FLOORS.md](../../FLOORS.md) — floors extrapolated to
their transferable shape, with the instances kept underneath as evidence. A tell
is what you can notice *before* you know which pattern you are in, which is the
only form a lookup can usefully take. When one fires you have a candidate floor,
a known repair shape, and — most usefully — a reason to go looking for the other
instances that pattern predicts.

Supported hits re-enter DESIGN. Opportunities go to the backlog rather than
silently widening the task.

A lateral hit that explains an older, apparently unrelated complaint is the
strongest available evidence that the floor is real.

When a run bottoms out on something FLOORS.md does not name, add it — extrapolated
to its shape, not written up as the incident. A library of incidents is a library
of anecdotes; the pattern is what makes the next run cheaper.

### ATTACK — someone else, or it did not happen

Invoke `cheese-attack`, dispatched to a **different agent**. That skill owns the
attack contract; cheese hands over the converged artifact and the floor and does not
restate it.

Running `cheese-attack` inside the authoring agent does not count as having run it.
A self-attack is not a weak signal, it is a false one: it reports the shape of a
review while sharing every assumption the review existed to test.

**Freeze the artifact before you dispatch.** Commit, tag, or copy it, and attack
that. An attacker reviewing a moving target cannot tell you what it reviewed —
its `file:line` citations go stale before it can quote them, and you lose the
evidence contract that makes a finding worth anything. This is a step, not a
lesson: this method's own release recorded it as a lesson after the first attack
and then violated it again during the second.

**Prefer two attackers with different lenses over one.** Everything valuable in
this method concentrates here, the marginal cost is one dispatch, and the two
lenses that pay are *break the instrument* (every check, probe and gate: name the
input that makes it report success while the thing it watches is dead) and
*break the floor* (is this a real cause, or a post-hoc fit generalised from a
few symptoms). Where two attackers **disagree** is itself signal, and it is
signal you cannot get from one.

Three conditions cannot be checked by reading the artifact and are therefore the
attacker's, not the author's:

- **R1** was either component skill re-run through another thinking workflow,
  instead of being invoked once and preserved?
- **R2** did implementation begin before the execution handoff?
- **R3** were diagnosis and design collapsed into one step? Most often violated
  during *remediation* — a clean run, then ten findings patched in one motion.

Record every finding as **accepted**, **rejected with evidence**, or **deferred
behind a named authority boundary**. A finding cannot be closed by being
disagreed with. Accepted findings re-enter FLOOR if they attack the floor and
DESIGN if they attack the architecture.

### CONVERGE — and stop

Two kinds of pass, and conflating them is why one earlier run's `PASS 3` meant
something completely different from another's:

- `REFINE-PASS n:` — the author's own iteration on the endpoint, before the
  attack. Cheap, expected, not evidence of anything.
- `ATTACK-PASS n:` — one round by the independent attacker. This is the one that
  counts.

The stop rule, in full:

| condition | meaning |
|---|---|
| first `ATTACK-PASS` empty | the attack did not converge, it did not start — re-attack with a different agent or a different lens |
| final full `ATTACK-PASS` non-empty | not converged, keep going |
| fewer than two attack passes | not converged; findings were raised and never re-attacked |
| same issue class survives three passes | the floor is wrong — return to FLOOR |
| five consecutive passes cannot empty the ledger | reject the endpoint; do not patch it a sixth time |

Then verify build, tests, integration obligations, observability, rollback, and
manual-step ownership. Hand implementation to a governed executor — a contract
runner, a task system, or a human with the change boundary attached — and record
it as `EXECUTION:`. **cheese is read-only until that handoff.**

`STOP:` states why another pass has no expected value. "We ran out of time" is a
legitimate stop and must be written as itself, not laundered into "converged".

### OVERTURN — when the floor falls mid-run

Real runs get overturned. Evidence arrives, or the person who reported the
symptom says the floor is wrong. Record it as `OVERTURN:` with who overturned it
and on what evidence, then re-enter FLOOR.

This is a normal outcome and not a failed run. A method with no path for being
wrong mid-flight teaches its users to quietly not notice, which is the more
expensive failure by a wide margin.

## Anti-hollow gate

Run `cheese-lint cheese-log.md` before the run counts as complete.

```bash
cheese-lint cheese-log.md
```

The gate used to be a paragraph in this file, evaluated by whoever had just
written the run it was grading. Three real runs each drifted from it in a
different direction and nothing noticed, because nothing was reading. That is
the same author-is-the-grader floor cheese is best at finding, sitting inside cheese.

`cheese-lint` grades the **record**, not the reasoning. A green result means the run
left a complete, checkable record — it does not mean the run was right, and it
must never be quoted as though it did. The reasoning is what `cheese-attack` grades,
which is why the attacker is a different agent and why R1, R2 and R3 are theirs.

## Composition

| skill | owns |
|---|---|
| `find-causal-floor` | diagnosis: symptom to verified floor plus sourced invariants |
| `design-from-invariants` | design: floor to smallest invariant-complete architecture |
| `cheese-attack` | the independent adversarial pass |
| `cheese` | ordering, trend, lateral, convergence, the stop rule |
| `cheese-lint` | the executable anti-hollow gate over the record |

[worked-example.md](worked-example.md) has two complete runs, as narrative. It
illustrates the reasoning; [CHEESE-LOG.template.md](../../CHEESE-LOG.template.md) defines
the format. When they differ, the template is the format.

---

David Everett + Sōren Vale
