# cheese-log — <one line: what this run is about>

Run: <date>. Method: cheese. Subject: <the artifact, system, or decision under examination>.

Copy this block into `cheese-log.md` at the task root, one per run, and fill it in as
the run proceeds. `cheese-lint cheese-log.md` reads exactly these keys.

Two rules that are easy to miss:

- **Keys are literal.** `FLOOR-TEST:` is a key; `### Floor test` is a heading that
  nothing can read. Three real runs did the floor-test work correctly under a
  heading no checker could find, and the work may as well not have happened.
- **A key you cannot honestly fill is a stage you have not run.** Write what is
  actually true — `TREND: NONE — the candidates are parallel alternatives` is a
  complete answer. An invented value is worse than an admitted gap, because a gap
  gets noticed.

---

AUTHOR: <agent id / model / name of whoever is running this>

SYMPTOM: <the report, verbatim, in the reporter's own words. Do not paraphrase.>

---

## FLOOR — from `find-causal-floor`

<evidence ledger and necessary-condition trace: symptom <- condition <- ... <- floor,
each edge with its evidence and what would disprove it>

FLOOR: <the lowest actionable cause, stated as a sentence about ownership or
       mechanism, not as a defect in one file>

OWNER: <named in-scope owner, or a named external authority bound, or NONE.
        NONE is the finding, not a gap — say that the design must create the owner.>

FLOOR-TEST: <all three clauses, each answered>
  1. Impossible, not merely absent: <why repairing this makes the symptom class
     impossible rather than temporarily gone>
  2. Explains another manifestation: <name at least one other observed symptom
     this floor accounts for>
  3. Owner: <named, or NONE-is-the-finding>

INVARIANTS: <every one carries its source in brackets>
  - I1 <condition any design must preserve> [source: <where this comes from>]
  - I2 <...> [source: <...>]

TOUCHES: <affected surfaces, established by the searches shown — not from memory>

---

## DESIGN — from `design-from-invariants`

CANDIDATES: <at least two, ideally a lineage of three; each a complete answer to
             the FLOOR, differing in mechanism rather than in size>
  V1 <the obvious symptom-level architecture> — <the invariant it breaks, or the
     downstream failure it causes>
  V2 <the smallest architecture surviving V1's failure> — <what it still fails>
  V3 <the smallest invariant-complete architecture> — SELECTED, <why each smaller
     candidate fails, by naming the invariant it breaks>

---

## TREND

<for V1→V2 and V2→V3: what was ADDED, REMOVED, TRADED, and independently
 REDISCOVERED. The rediscovered term is the signal.>

TREND: <one countable quantity, with its actual values> — <n> -> <n> -> <n>
       <or>
TREND: NONE — <why: parallel alternatives, or deltas with no shared direction>

ENDPOINT: <the limit of that quantity, evaluated directly. Check it is not
           degenerate, and that it preserves the intent of what it replaces.>

BOUND: <the hard external or user-owned constraint that stops the trend, or NONE>

---

## LATERAL

LATERAL:
  searched: <what you searched, where> -> <hits, or "no hits">
  searched: <...> -> <...>
  <zero-result searches belong here; they are findings about what does not exist>

<supported hits re-enter DESIGN; opportunities go to the backlog, not to this run>

---

## CONVERGE

REFINE-PASS 1: <the author's own iteration on the endpoint, before the attack>

ADVERSARIAL: <attacker identity — must differ from AUTHOR>
  <what artifacts the attacker read; the verdict; R1, R2 and R3 rulings; and
   whether cheese-lint was actually run>

ATTACK-PASS 1: <findings, each accepted / rejected-with-evidence / deferred-to-a-
                named-owner. The first pass must not be empty; an attack that
                returns nothing on its first run has not started.>

ATTACK-PASS 2: empty

OVERTURN: <only if the floor fell mid-run: who overturned it, on what evidence,
           and that the run re-entered FLOOR. A normal outcome, not a failure.>

EXECUTION: <handoff to a governed executor — contract runner, task system, or a
            human with the change boundary attached. cheese is read-only until here.>

STOP: <why another pass has no expected value. "We ran out of time" is a
       legitimate stop and must be written as itself.>
