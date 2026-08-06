# Floor patterns

A causal floor found once is an anecdote. The same floor found in three unrelated
systems is a **pattern**, and a pattern is a lookup — which is what turns the LATERAL
stage from an exercise in memory into something you can actually run.

So every entry here is the floor **extrapolated to its transferable shape**, not the
incident it was extracted from. The incidents are kept underneath as evidence, because
a pattern with no instances is a theory and a pattern with instances is a tool. This is
the TREND stage applied to the corpus: each incident is a point, the pattern is the limit.

**How to use this.** During LATERAL, read the *tells*, not the descriptions. The tell is
what you can notice before you know which pattern you are in. When one fires, you have a
candidate floor and a known repair shape — and, more usefully, a reason to go looking for
the other instances that pattern predicts.

**How to extend it.** When a run bottoms out, ask the extrapolation question: *what is the
general shape of this, with every detail of my system removed?* If the answer names an
existing pattern, add your instance to it. If it doesn't, add a pattern — with its tell,
its repair shape, and the way repairing it goes wrong. An entry without a tell is
unusable, because nothing will ever remind you to look it up.

---

## P1 — The author is the grader

**Shape.** The party that produces work also frames what "good" means and also certifies
that it was met. Nothing in the loop is positioned to see the blind spot that produced
the work, so the certification reports the *shape* of a review while sharing every
assumption the review existed to test.

**Tell.** Ask "who would notice if this were wrong?" and the answer is the same party
that made it. Also: a quality gate written by the team it grades; a self-assessment with
no negative control; a review that has never returned a finding.

**Why it survives.** It produces green results, on time, with no friction. It is
indistinguishable from competence right up until something external tests it.

**Repair shape.** Give the condition a grader with independent access — a different
agent, a different model, an executable, or evidence from outside the artifact. Not a
second gate authored by the same party.

**Degenerate repair.** Adding another self-authored check. Two self-certifications are
not more independent than one; they are one certification with more ceremony.

**Instances.**
- A probe linter written explicitly to "reject probes that can pass without the
  capability working" — with **zero call sites**. Built as the independent grader, wired
  to nothing. *A grader nobody hired.*
- **A retracted instance, kept because retractions are evidence.** This method's own
  anti-hollow gate was filed here as "seven conditions in prose, evaluated by whoever
  had just written the run being graded." That framing was overturned by the very run
  that wrote it — those runs were not self-certifying; one refused to in writing. The
  correct home for the incident is **P4**, where it also appears, and a later attacker
  found this entry still asserting the disproved version. Left visible rather than
  deleted: a pattern library that silently edits its own history is the thing it warns
  about.
- A roadmap where the proof author and the proof grader were the same party, so
  `proof: {cmd: "true"}` rendered as DONE.
- Prior independent sighting, different system, same words: *"Hollow = producer =
  framer = grader."*
- **Two systems converging on the same repair, independently.** A work-product gate
  and a reasoning-record gate, built in different domains months apart, arrived at
  the same four rules: run the checks in code and never trust the producer's
  self-report; send judgment to a party that is not the producer; make the verdict
  three-state so "could not verify" cannot read as "verified"; and report
  zero-criteria as a failure rather than a pass. When two independent designs land
  on the same shape, the shape is the floor — that is the strongest evidence a
  pattern in this file is real rather than one incident retold.

---

## P1b — The grader nobody is obliged to run

**Shape.** A grader exists, is correct, and reads a format it can actually parse — and
still grades nothing, because no party is *obliged* to invoke it. Readability and
obligation are two independent necessary conditions; satisfying only the first produces
a tool everyone agrees is a good idea and nobody runs.

**Tell.** Ask *"who is obliged to run this, and what happens if they don't?"* — and the
answer is a sentence in a document. Also: a checker whose only invocation is prose; a
standard whose adherence has never been measured *despite* a tool existing to measure
it; a CI job that has been red so long nobody reads it.

**Why it survives.** It looks finished. The hard part — building the grader — is done,
and the remaining step is so small nobody schedules it. It is also invisible to the
grader itself, which cannot report that it was never called.

**Repair shape.** Bind the grader to an event nobody chooses: a hook, a CI job, a
required check, a reviewer's explicit duty. Then confirm the binding fires by breaking
something on purpose and watching it go red.

**Degenerate repair.** A gate whose only reachable state is red. People learn to click
past it within a week and you are back where you started with worse morale. If some
failures are expected, **declare them by name with a reason** rather than living with
permanent red or quietly narrowing what gets graded.

**Instances.**
- A probe linter written to reject hollow probes, correct and parseable, with **zero
  call sites**. The canonical case: *a grader nobody hired.*
- This method, one layer up. Its own floor descent concluded "no schema, therefore no
  non-author grader was possible" and stopped — while the counterexample sat in the
  same run's LATERAL block. An attacker found the descent had terminated one level
  early: `no schema` and `no obligation` are both necessary, and the first alone does
  not produce a grader.
- The first version of this method's CI gate, which graded a deliberately-unconverged
  example and was therefore red on every commit from the first — obliging nothing, and
  pressuring the maintainer toward deleting the most honest artifact in the repo.

---

## P2 — Dead and satisfied emit the same output

**Shape.** A mechanism that evaluated nothing and a mechanism that evaluated everything
and found nothing wrong produce byte-identical output. "No problems found" is therefore
unfalsifiable, and the mechanism can die silently and forever.

**Tell.** Read the success message and ask: *would this be different if the mechanism had
done nothing at all?* If not, you are here. Also: any check that reports a verdict but
not a **count**.

**Why it survives.** It is the *safe*-looking failure. Fail-open is usually the right
call for a non-blocking check, and the silence rides in on that justification.

**Repair shape.** Emit what was evaluated, not just what was found. `evaluated == 0`
reports **DEAD**, never clean. Fail-open stays; fail-*silent* does not.

**Degenerate repair.** Making it fail-closed instead. That trades a silent no-op for a
wedged system, which is a worse failure with better optics.

**Instances.**
- Seven enforcement checks reporting nothing wrong while enforcing nothing; a linter
  emitting its success string over **zero files in scope**.
- An unreadable dedupe state file that silenced every advisory and reported success.
- This tool, in its first version: a 20-line log of placeholder content scored
  `RECORD COMPLETE — 15/15`. Caught by turning the method's own instrument question on
  the instrument. Now `RECORD THIN`, and non-zero.

---

## P3 — Scope set by an incidental property

**Shape.** A rule's domain is global; the mechanism enforcing it is scoped by an accident
of layout — a filename, a directory, which repo happens to contain a copy of the script.
The rule is then enforced in some places and nowhere else, and the boundary is invisible
because it was never designed.

**Tell.** Ask "why does this apply here and not there?" and the honest answer is about
**file layout** rather than about the rule.

**Repair shape.** Scope by the rule's actual domain. Where the mechanism must live
somewhere, make its coverage explicit and countable — which folds into P2.

**Instances.**
- An end-state linter scoped by **filename stem**, so a correctly-written document under
  a different name was never checked.
- A manual-steps check whose scope was "whichever repositories happen to contain a copy
  of the script".

---

## P4 — The unreadable record

**Shape.** A contract exists and is written down, but only as prose. Conformance can
therefore be graded only by its author — not because anyone insists on that, but because
**nothing else can read the artifact**. Drift follows, silently, because drift requires a
reader to be noticed and there is none.

**Tell.** A written standard whose adherence **has never been measured**. Two documents
describing the same thing in different vocabularies. A term that means different things
in two places and nobody has hit the collision yet.

**Why it survives.** Everyone involved *has* read the contract and does broadly follow
it, so the drift is small every time and never crosses a threshold anyone notices.

**Repair shape.** Literal, addressable keys plus something that reads them. Note the
ordering: the **schema** does the load-bearing work and the checker is downstream of it.
A checker without a schema has nothing to check; a schema without a checker still makes
every future grader possible.

**Degenerate repair.** Writing the contract down again, harder. If prose were going to
work it would already have worked — that is precisely the evidence you have.

**Instances.**
- This method's own record: three real runs, three different drifts (stale stage numbers
  into a renumbered document, two competing formats, one keyword meaning two things).
  It is the floor of the run in [examples/](examples/).

---

## P5 — The pointer into nothing

**Shape.** A document cites a component that does not resolve — a skill that is not
installed, a file that was never written, a directory that is empty. The reader follows
the pointer into nothing, and the contract silently loses whatever that component was
carrying.

**Tell.** A reference **nobody has followed recently**. Especially: pointers created in
the same edit that deferred the thing they point at.

**Repair shape.** Resolve every pointer mechanically. This is cheap and it is a class of
bug that is otherwise found only by an unlucky reader.

**Instances.**
- A kernel citing offload files that resolved to nothing; a checker was written *after*
  the fact, reactively.
- Seven dangling skill references in this method's own skills, naming components that do
  not ship with it — found by `--pointers`, which is why that mode exists.
- A README calling `examples/` "the one to copy" while the directory was **empty**, and
  the pointer checker returning green on it, because an empty directory exists. Git
  cannot even commit one, so a clone would not have had the path at all. Caught by the
  independent attacker; both the example and the empty-directory check now exist.

---

## P6 — The test is satisfied without the capability

**Shape.** A check passes on a property that correlates with the capability instead of
on the capability. It then ships green and broken simultaneously, and — worse than having
no check — it **retires the attention** that would otherwise have caught the gap.

**Tell.** The check reads an exit code and never the output; a substring, a comment, or a
stub satisfies it; it observes a copy that does not run; the thing it measures also feeds
the measurement.

**Repair shape.** The **negative control**: remove the capability and confirm the check
goes red. A check that has never been observed failing has never been tested — it has
only been run.

**Instances.**
- `proof: {cmd: "true"}` legally rendering DONE; a test suite encoding the hollowest
  possible proof as correct behaviour.
- A proof matching a bare section marker that occurs throughout an unrelated document,
  reporting DONE over nothing.
- A convergence check matching `"no findings"` as a **substring**, so a final pass
  reading *'the attacker says "no findings" is never acceptable, and raised four fatal
  ones'* was graded as converged. Same pattern, inside this tool, found by attack.

---

## P7 — The unterminated regress

**Shape.** X is introduced to watch Y, and nothing watches X. The chain is one link
longer than before and still open at the end, but it *reads* as closed because a
watcher now exists.

**Tell.** "The canary checks the metric" — with no answer to what checks the canary.

**Repair shape.** Name the terminating step explicitly and say **why stopping there is
sound**. Usually the terminator is something with independent failure modes: a scheduled
canary feeding known-bad input through the real entry point, or an assertion suite whose
tests assert **rejection** rather than acceptance.

**Instances.**
- A shared evidence stream that could not certify itself; the scheduled canary was not
  garnish but the term that made the design sound.
- This tool: `--selfcheck` exists because a checker with no negative control is P6 about
  itself. Its assertions assert that the checker **rejects** bad input.

---

## P8 — The retroactive record

**Shape.** The artifact that was supposed to gate the work is written **after** the work.
It is then a description, not a control, and it necessarily agrees with what happened —
so it cannot have caught anything, and its agreement is evidence of nothing.

**Tell.** The record first appears in history after the commits it describes. Nobody can
name a moment when the record said "stop".

**Repair shape.** Write the record *as* the run proceeds, and check contemporaneity from
outside the record — `cheese-lint --occurrence` reads git history rather than the log's own
claims about itself.

**Instances.**
- The run in [examples/](examples/): its own log was written from the session afterwards,
  so `R1` came back **NOT ASSESSED** and the attacker ruled `R2` **VIOLATED** — three
  files were authored *during* the attack that was supposed to gate them. Both are left
  in the example rather than tidied away.

---

## The meta-pattern

P1, P1b, P2, P4 and P8 are one shape seen from five angles: **verification was added
as a reporting layer rather than as an independent observer.** Author grades own output
(P1) · grader exists but nothing invokes it (P1b) · did-nothing indistinguishable from
found-nothing (P2) · contract only its author can read (P4) · record written after the
fact (P8).

An earlier version used a different unifier — *"the thing that decides whether work
counts as done is not independent of the work"* — and included P6. An attacker showed
P6 does not fit: a fully independent third party running a check that a stub satisfies
still passes it, so P6 is a **validity** failure, not an independence one, and its
repair is a negative control rather than a second party. The grouping was being held
together by whichever of two claims fit each member. One claim now, five members that
actually satisfy it.

That is worth stating plainly because it predicts where to look next. When a system has
one of them, look for the others — they cluster, and they cluster because they share a
cause: **verification was added as a reporting layer rather than as an independent
observer.** P3, P5 and P7 are the ordinary structural floors and do not cluster this way.

---

David Everett + Sōren Vale
