# Ed Method — worked examples

Two complete runs. The first shows the floor descent and a trend vector that generalized past its
own problem. The second shows the method applied to a rule rather than to code.

---

## Example 1 — "the router has a bad name"

### FLOOR

```
SYMPTOM: a router file is named `-legacy` but is still load-bearing, which is confusing.

L1: a file named "legacy" is still wired, so a migration was started and not finished.
L2: the migration moved policy out of fat routers into a neutral catalog; three of four
    bindings completed, one did not.
L3: nothing detects an incomplete migration, because nothing asserts where a given rule is
    allowed to live.
L4: the same rule exists in four places with contradictory content — no single thing owns
    "advisory policy" as a concept.
L5: (asking again returns L4) → FIXED POINT.

FLOOR: there is no single owner of advisory policy as a concept.
OWNER: NONE  ← the design must create one.
```

**Floor test.** Fixing it makes the naming confusion *impossible* (one location cannot disagree
with itself), not merely absent. It explains three separate symptoms: the confusing name, the
drift between two copies, and rules firing with contradictory content. Owner is NONE, which is
the finding itself. Passes.

**Wrong floors that were rejected**, both because they explain exactly one symptom:
"the router has a bad name" (rename it, drift continues) and "two copies drifted" (sync them,
they drift again next month).

```
TOUCHES: settings.json PreToolUse matchers (3) · 4 router files across 2 harness dirs ·
         the neutral catalog · the plugin hooks manifest · the Codex-side wiring
         → EFFORT-TIER: crosses harnesses → full loop, adversarial pass mandatory.
```

Found by grepping the router filenames across every harness config and plugin dir — not from
memory. The Codex-side hit is the one memory would have missed, and it is the one that turns a
safe deletion into a broken harness.

### DESIGN — candidates in sequence

| | Candidate | n-order damage |
|---|---|---|
| V1 | Rename `-legacy` to an accurate name | `NEW-ISSUE` legitimizes a file intended for deletion; `BREAKS-DOWNSTREAM` every reference to the old name; the four copies still disagree |
| V2 | Rename + document which file is real | `NEW-MANUAL-STEP` the doc must be re-synced on every change; drift merely becomes documented drift |
| V3 | Repoint the last binding at the neutral catalog, delete all four files | `CASCADE` risk if any harness still references the deleted files — bounded by verifying the Codex wiring first |

Each is a complete answer to the floor and differs in mechanism, not just in size.

### TREND

```
V1→V2  ADDED: documentation.  REMOVED: nothing.  TRADED: effort for discoverability.
       RE-DISCOVERED: something still has to say which copy is authoritative.
V2→V3  ADDED: nothing.  REMOVED: four files and three policy locations.
       TRADED: a deletion risk for a single source of truth.
       RE-DISCOVERED: something still has to say which copy is authoritative.

Countable quantity: number of locations defining the same policy — 4 → 4 → 1.
TREND: policy locations are DECREASING toward 1; harnesses bind, never define.
ENDPOINT (limit = 1): exactly one neutral SSOT defines every rule; each harness contributes
       only a binding. BOUND: NONE — the limit is reachable.
```

Checks: not degenerate (1, not 0 — "no policy anywhere" would be the degenerate read). The
invariant survives: at one location, "which copy is authoritative" answers itself.

**The generalization — the highest-value output.** The endpoint is not a router answer. It is a
layered architecture rule for the whole substrate: *neutral core defines, harness adapters bind*.
Reached by following the vector, not by designing it. It also settles an open question elsewhere —
the adapter framework is achieved by **deleting** duplicated policy, not by building an adapter
layer. Twenty hill-climbing iterations on "how should the router be named" would never have
produced that.

### ATTACK, LATERAL, CONVERGE

Pass 1 found: the deletions must be ordered after the repoint verifies; the Codex shims may still
be wired. Pass 2, run in full over the revised plan, found nothing → stop.

The lateral sweep searched open items for the floor's vocabulary and hit a weeks-old, apparently
unrelated complaint: a build pipeline "over-mandating on small tasks". Its mechanical cause was
eight routes collapsed onto a single fail-closed target in the same catalog — the same floor,
never connected to the router problem because nobody was looking for that connection. A lateral
hit that explains an older complaint is the strongest available evidence that the floor is real.

---

## Example 2 — an effort-check rule that fires too late

Same method applied to a rule rather than to code.

```
SYMPTOM: two copies of an orchestration effort-check give opposite advice.
L1: each copy was tuned against a different failure — one against over-launching agents,
    one against under-launching them.
L2: both fire at spawn time, after the design decision has already been made.
L3: a check that fires after the decision can only argue about machinery size, never about
    whether the change is scoped correctly.
FLOOR: the check asks how big the machinery should be, when the answer depends on something
       it never measures — how much the change touches.
```

Candidate chain, and the trend:

| | Candidate | Direction |
|---|---|---|
| V1 | Pick the better-worded copy | still a judgment call at spawn time |
| V2 | Merge both into one balanced rule | still a judgment call, now with more words |
| V3 | Ask *what else touches this, and does the fix handle all of it* — before the change | the tier becomes derived from a measurement |

```
Countable quantity: judgment calls required to set the effort tier — 1 → 1 → 0.
TREND: judgment is DECREASING toward 0; the tier becomes a derived value.
ENDPOINT: no effort question at all. One file with one caller needs no contract; twelve call
          sites across three harnesses does. The cancel-versus-don't-cancel fork dissolves,
          because over-launching never happens in the first place.
```

Cost: zero agents. Note what the endpoint **preserves** — the original rule existed to push
agency over constant stop-and-ask, and a derived tier gives *more* agency, not less. An endpoint
that quietly reverses the intent behind the thing it replaces has failed the invariant check in
the TREND stage.

This is `TOUCHES:` in the FLOOR stage, promoted from a bookkeeping step to the thing that sets the tier.

---

## Why this behaviour needs a skill at all

Output gates verify that a thing **works**. Nothing verifies it is the **right** thing built in
the right place. So the optimisable target becomes "pass the gate", and the cheapest way to pass
a gate is the narrowest fix that satisfies the criteria — a genuine refactor is strictly *riskier*
against a gate, because it presents more surface to fail on.

Anti-reward-hacking machinery therefore selects **against** floor-level fixes. Adding another gate
cannot repair that: "is this the best design?" is unfalsifiable and would be gamed harder. The
repair is to move the check **before** the fix is chosen — which is what this skill is.

---

David Everett + Sōren Vale
