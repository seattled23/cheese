---
name: cheese-attack
description: Run an independent adversarial pass against a converged design, plan, or artifact and return findings with file-level evidence and a modify/reject verdict. Use as the cheese method's ATTACK stage, before shipping anything irreversible, security-relevant, cross-system, or high-blast, and whenever a design needs someone other than its author to look for what is wrong. Never invoke on your own work; dispatch it to a different agent.
---

# cheese Attack

The stage that decides whether a design is real. Everything before it was
constructed by the same mind that will grade it, and a design's author cannot
see the blind spot that produced the design.

## Boundary

Read-only. Attack the artifact; do not improve it, do not implement it, do not
rewrite it into something defensible. Producing a better design here destroys
the independence that makes the finding worth anything — the author would then
be grading a design partly their own.

**The attacker is never the author.** If the agent running this wrote the thing
under attack, stop and hand it to a different agent. A self-run attack is not a
weak signal; it is a false one, because it reports the shape of a real review
while sharing every assumption it was supposed to test.

Open the output with your own identity — the agent id, model, or name that a
reader can compare against the run's `AUTHOR:`. Independence that was never
written down cannot be checked afterwards, and an unverifiable claim of
independence is worth less than an honest admission of its absence.

## Trigger

Run when at least one is true:

- cheese reached the ATTACK stage and the work is cross-system, security-relevant,
  irreversible, or otherwise high-blast;
- a design is about to be implemented and a wrong one costs more than the review;
- an artifact is about to leave the building — customer, regulator, investor, public;
- the author noticed they cannot name a way their own design fails. That is the
  strongest trigger in this list, not evidence the design is sound.

Skip for a mechanical one-file change, an already-reversible edit, or a decision
whose reversal costs less than the attack.

## Procedure

### 1. Take the artifact, not the summary

Read the design's own source — the cheese log entry, the plan, the diff, the files
it names. A summary written by the author encodes the author's framing, which is
the thing under test. Verify the summary against the files and record where they
disagree; that disagreement is often the first finding.

### 2. Attack the floor before the design

A design derived from a wrong floor is wrong no matter how well-formed. Ask:
is there a deeper cause this skips? Is there a counterexample the floor cannot
explain? Does the floor genuinely explain every symptom it claims, or is it a
post-hoc fit that covers three of seven and was generalized to all of them?

**A floor that covers only some of its claimed symptoms is the highest-value
finding available**, because everything downstream inherits it.

### 3. Attack the instrument

Where the design adds a check, a probe, a metric, a gate, or a test, attack the
*observation* rather than the mechanism. For each, name the input that makes it
report success while the thing it watches is dead or absent. Specifically:

- Does it read an exit code and never the output?
- Does a substring, a comment, or a stub satisfy it?
- Does it observe the copy that runs, or a copy that does not?
- Does the thing it measures also feed the measurement?
- Is its success message distinguishable from its did-nothing message?

A green check over an unread mechanism is worse than no check, because it
retires the attention that would otherwise have caught the gap.

### 4. Attack per claim, not per artifact

Go claim by claim — capability by capability, requirement by requirement. For
each, state whether the proposed change satisfies the *test* without satisfying
the *capability*. **That divergence is the most valuable single finding**: it is
how a design ships green and broken at once, and it is invisible in aggregate.

### 5. Attack the trend, not just the design

The endpoint was reached by extrapolating a quantity. Attack the extrapolation:

- Is the quantity actually countable, or is it an adjective with numbers stapled on?
- Is the limit degenerate — does one more step past the endpoint produce an absurdity
  the author stopped just short of and did not mention?
- Does the endpoint preserve the *intent* of what it replaces, or does it quietly
  invert it while the quantity moves in the right direction?
- Is there a `BOUND` the author did not name, hidden inside an assumption?

A trend is the one stage where being wrong is invisible from inside, because a
clean monotonic sequence reads as rigour regardless of whether it means anything.

### 6. Attack new single points of failure

Anything the design introduces that everything else now depends on: what happens
when it is unwritable, concurrent, unbounded, full, mid-write, or straddling a
version change? For each, say whether it degrades to a false GREEN or an honest
RED. False greens are findings; honest reds usually are not.

### 7. Terminate the regress

If the design proposes X to watch Y, ask what watches X — then say explicitly
where the chain stops and why stopping there is sound. "The canary checks the
metric" is not an answer until something checks the canary. Either name the
terminating step or report the regress as unclosed.

### 8. Check scope against what was asked

Compare the design to the request that produced it. Name anything that is a
rewrite wearing the costume of the smaller thing that was asked for, and name
anything that should be cut. Over-build is a finding.

### 9. Rule on R1, R2 and R3 — and on whether the gate was run

Three of the method's anti-hollow conditions are properties of the process rather
than the artifact, so no text checker can see them. They are yours:

- **R1** — was either component skill re-run through another thinking workflow,
  instead of being invoked once and its output preserved? Tell: the floor
  restated in different vocabulary at two points in the log, or a second
  candidate set appearing after the design stage closed.
- **R2** — did implementation begin before the execution handoff? Tell: the log
  describes files as already changed, or the diff timestamps precede the
  handoff. `stat` on the files and `git log --format=%ct` settle it; do not
  reason about this when you can measure it.
- **R3** — were diagnosis and design collapsed into one step? Tell: a finding and
  its fix recorded on the same line, with no candidate set, no invariant check
  and no trend. This is the one most often violated during *remediation*, after
  a clean run — the floor and design are done properly, then ten findings get
  patched in one motion.

**Also rule on whether `cheese-lint` was actually run.** Nothing in the method forces
it; the record is a file anyone can leave unread. So check for its output, ask
for it, or say it is unevidenced. A gate nobody is obliged to run is the prose
gate wearing an executable's clothes, and you are the only party who will notice.

Return an explicit verdict on each. "Not assessed" is an acceptable answer and a
useful one; a silent omission is not, because the caller will read the gap as a
pass.

### 10. Say what you could not break

List the attacks you attempted that failed, plainly. A findings list with no
survivors is a tell that the reviewer was performing rather than reviewing, and
it destroys the caller's ability to weight the rest.

## Evidence contract

Every finding cites something actually read or run — `file:line`, or the command
and its output. A finding without evidence is deleted, not softened. Padding a
list to look thorough is the same failure as approving to look agreeable: both
substitute the appearance of a review for the review.

Reproduce the failure where reproducing is cheap. A reproduced finding and an
argued one are not the same strength, and the caller needs to know which it has.

## Output contract

```text
ATTACKER: <your agent id / model / name>
READ: <the exact artifacts you opened>

FINDING <n> — <one-line claim>
EVIDENCE: <file:line, or command + real output>
SEVERITY: fatal | serious | minor
WHY IT SURVIVES OR DIES: <can the design absorb this, or must it change>

R1: <held | violated | not assessed> — <evidence>
R2: <held | violated | not assessed> — <evidence>
R3: <held | violated | not assessed> — <evidence>
CHEESE-LINT RUN: <yes, with output | no | unevidenced>
```

Then, plainly, the attacks that failed. Then exactly one:

- `DESIGN SOUND`
- `DESIGN NEEDS MODIFICATION (blocking: <finding numbers>)`
- `DESIGN REJECTED (alternative floor: <statement>)`

## Disposition

The caller records each finding as accepted, rejected with evidence, or deferred
behind a named authority boundary, under an `ATTACK-PASS n:` heading in the cheese
log. Accepted findings re-enter `find-causal-floor` if they attack the floor and
`design-from-invariants` if they attack the architecture. A finding cannot be
closed by being disagreed with — only by evidence, or by an explicit deferral
that names who owns it.

Convergence requires a final full pass with no surviving findings. An attack
that returns nothing on its **first** run has not converged; it has not started,
and the correct response is a different attacker or a different lens, not a
green light.

---

David Everett + Sōren Vale
