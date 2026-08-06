# cheese-log — perfecting the cheese method and releasing it

Run: 2026-08-05. Method: cheese. Subject: the cheese method itself — the four skills, their
working record, and the gate that was supposed to keep them honest.

This is a real run, kept in the canonical format so it can be copied. It is also the
run that produced this repository, which makes it the only example that can be checked
against its own output. It records a floor that the independent attacker **overturned**,
and a process violation the attacker caught the author committing mid-run. Both are left
in. A worked example that shows only the parts that went well teaches the wrong thing.

```bash
$ cheese-lint examples/perfecting-cheese.md
```

---

AUTHOR: Sōren Vale (claude-opus-5), authoring session

SYMPTOM: (David, verbatim) "take our ed method and perfect it. then open source it"

---

## FLOOR — from `find-causal-floor`

Evidence is three real cheese runs on disk — `cheese-log.md` (roadmap proof audit),
`cheese-log-tech-debt.md` (debt capture), `kernel-v4/cheese-log-kernel-admission.md` — plus the
four skills as they stood.

```
L1  For cheese to need "perfecting" there must be defects. Observed, by reading the runs:
    stale stage numbers (cheese-log-kernel-admission.md:134 cites "Stage 7" against a
    document whose stages stop at 5); two competing log formats, one in the skill and
    one in the worked example; "PASS" meaning the author's own iteration in one run and
    the adversary's round in another; no slot for a floor overturned mid-run, though
    cheese-log-tech-debt.md:258 records exactly that happening.

L2  Every one of those is a CONFORMANCE defect, not a reasoning defect. The reasoning in
    all three runs is strong and evidence-dense. So the method's thinking was sound and
    its contract was unenforced.

L3  For a contract to go unenforced, nothing can be reading it. Searched
    `.claude/scripts .claude/hooks .claude/settings.json plugins CompanyOS/system` for
    any consumer of an cheese-log: three hits, all of them prose in unrelated workflow docs
    or a variable named `ingested_log`. Zero graders. `fd 'cheese-lint|ed_lint' ~` -> nothing.

L4  For no grader to exist, there must be nothing a grader could read. The record was
    prose under whatever heading its author chose. `### Floor test` and `FLOOR-TEST:`
    are the same work; only one of them is addressable. No schema, therefore no
    non-author grader was POSSIBLE.

L5  Re-asked in the other form — what would have to be different for this class never to
    arise? A record with literal, addressable keys. Returns L4. FIXED POINT.

L4' (added after ATTACK-PASS 3) The fixed point was false. "Nothing reads it" has two
    independent causes, not one: nothing CAN read it (no schema) and nothing IS OBLIGED
    to (no binding). probe-lint has the first and lacks the second, and grades nothing.
    Both are necessary; neither is sufficient.
```

FLOOR (revised after ATTACK-PASS 3 — the descent below terminated one level early):
       Nothing owned the question of whether an cheese run conformed. Creating such an
       owner needs TWO independent conditions and neither was present: (a) a record
       something other than the author can READ, and (b) a party OBLIGED to read it.

       The original statement named only (a). An attacker disproved the sufficiency of
       (a) using evidence in this run's own LATERAL block: `probe-lint` is 484 lines,
       reads a machine-readable format, is correct — and has ZERO call sites. Readable
       and ungraded. So L4 below ("for no grader to exist, there must be nothing a
       grader could read") is false as a necessity claim, and L5's fixed point was
       reached by not asking the other question. The descent is left intact above,
       with its error, because deleting it would hide the shape of the mistake.

OWNER: NONE. No component owns the shape of an cheese-log. Per the method, NONE is the
       finding: the design must create the owner.

FLOOR-TEST:
  1. Impossible, not merely absent: **CLAUSE NOT MET — stated plainly rather than
     re-worded until it passes.** ATTACK-PASS 3 ruled that the previous correction
     ("detectable by a party other than the author") lowered the bar to meet the
     artifact instead of raising the artifact to meet the bar, and that the retained
     heading let the checker pass it on a keyword while the body disclaimed it. That
     ruling is accepted. With BOTH conditions of the revised floor repaired — a
     readable schema and a CI binding that obliges the read — silent drift becomes
     very hard, but "impossible" is not demonstrated and will not be claimed. This
     floor test therefore fails clause 1 as the method defines it, and the run is
     recorded as failing it.
  2. Explains another manifestation: it accounts for **five** observed defects at
     once — stage-number drift, the dual format, the overloaded `PASS`, the missing
     overturn slot, and unsourced invariants. All five are properties of the record.
     **Corrected by ATTACK-PASS 2:** this originally claimed six, including seven
     dangling skill pointers. Those are cross-references between SKILL.md documents,
     are not in the cheese-log, and are unaffected by its schema. Claiming them was the
     post-hoc fit that clause 2 exists to catch, one level up.
  3. Owner: NONE today, which is the finding. The design creates `cheese-lint`.

INVARIANTS:
  - I1 the gate is executed by something that is not the model [source: FLOOR — an
    author-evaluated gate is the condition being repaired]
  - I2 no dependency on private infrastructure; a stranger must be able to run it
    [source: SYMPTOM, "open source it"]
  - I3 the method's substance survives unchanged; the defects are conformance, not
    reasoning [source: all three runs produced correct, valuable results]
  - I4 a green gate must not certify reasoning quality [source: cheese-log.md L3 — the
    roadmap run's own floor was proofs that pass without the capability working]
  - I5 every pointer resolves inside the released artifact [source: kernel v3.8.0
    false-pointer bug, and the 7 dangling references found here]
  - I6 the attacker-is-not-the-author rule is recorded, since it cannot be enforced
    in-process [source: cheese-attack SKILL.md Boundary]
  - I7 zero coverage reports DEAD, never clean [source: cheese-log.md FLOOR A — "a dead
    mechanism and a satisfied mechanism emit byte-identical output"]

TOUCHES: 4 SKILL.md files · 2 agent definitions · 3 historical run logs used as the
       acceptance corpus · no runtime code in any other system. Established by
       `rg -l 'cheese|cheese-attack|find-causal-floor|design-from-invariants'` across
       `~/.claude` and `~/plugins`, not from memory.

---

## DESIGN — from `design-from-invariants`

CANDIDATES:
  V1 Edit the four SKILL.md files to fix the five recorded defects and publish.
     FAILS I1 — the gate remains prose graded by the author, so drift recurs on run 4.
     Hiding places for a non-conforming run: unbounded.
  V2 V1 plus a documented cheese-log schema authors copy.
     FAILS I1 — a template is a suggestion. The empirical disproof is already on disk:
     all three runs diverged from a contract that was already written down. "Write it
     down harder" is the move that had failed.
  V3 V1 plus `cheese-lint` — an executable that parses the record, reports DEAD on zero
     coverage, and checks pointer resolution; accepted only if it fails the three
     historical runs, which is its acceptance test. SELECTED.
     Satisfies I1 (executable, not the model), I2 (python3 stdlib, no install),
     I4 (grades the record only, and says so), I5 (pointer mode), I7 (DEAD path).

---

## TREND

```
V1->V2  ADDED a schema document. REMOVED nothing. TRADED effort for discoverability.
        REDISCOVERED: something other than the author still has to do the grading.
V2->V3  ADDED one executable. REMOVED the author from the grading loop for every
        condition visible in the text. TRADED prose for literal keys.
        REDISCOVERED: something other than the author still has to do the grading.
```

TREND: anti-hollow conditions with a grader other than the run's author — 0 -> 4 -> 7

  Two kinds of grader are counted, and the quantity is "conditions with a NAMED
  grader who is not the author" — not "conditions graded by an executable". The
  attacker flagged the instrument as shifting across the sequence, which is true and
  is stated here rather than hidden: points 0 and 4 are executable graders, point 7
  adds three assigned to a human attacker. The predicate is constant; the mechanism
  is not.

  The original gate (old `cheese/SKILL.md`, "Anti-hollow gate") states SEVEN
  conditions: (1) diagnosis and design collapsed, (2) a primitive re-run through
  another workflow, (3) an adjective instead of a countable quantity, (4) lateral
  claims without searches, (5) the adversary is the author, (6) a non-empty final
  pass, (7) implementation before the handoff. All seven were author-asserted: 0.
  `cheese-lint` grades four of them in the text — #3 as C8, #4 as C11, #5 as C12,
  #6 as C13. The remaining three have no textual form and are assigned to the
  independent attacker as R1 (#2), R2 (#7), R3 (#1).

ENDPOINT: every anti-hollow condition has a named grader who is not the author — a
       linter where the condition is visible in the artifact, the independent attacker
       where it is not. The limit is 7, and 7 is reachable. It is not degenerate: the
       author is never the grader of anything, which is the intent of the thing being
       replaced rather than a reversal of it.

BOUND: a text checker verifies the FORM of a record, never that the events the record
       describes occurred. C11, C12 and C13 all read propositions the author typed.
       This is why the residue goes to the attacker rather than to a bigger linter —
       and the attacker demonstrated the boundary is soft, not hard: they established
       R2 with `stat` mtimes, evidence from outside the record. Occurrence is checkable
       given independent evidence; it is not checkable from the log alone.

---

## LATERAL

LATERAL:
  searched: `.claude/scripts .claude/hooks .claude/settings.json plugins CompanyOS/system`
    for any consumer of an cheese-log -> 3 hits, all prose or an unrelated `ingested_log`
    variable. Zero graders. This is the search that established L3.
  searched: `fd 'cheese-lint|ed_lint' ~` -> no hits. The gate had never existed.
  searched: the substrate for prior sightings of the same floor shape -> `probe-lint`
    at `kernel-v4/framework/probe-lint`, a 484-line linter whose docstring says
    "reject probes that can pass without the capability working" and which
    `cheese-log.md` L5 records as having ZERO call sites — "a grader nobody hired".
    Same shape, different domain, already diagnosed once. Reused its philosophy
    (ban the shapes that can pass while the thing is dead) rather than its code.
  searched: sibling skills with a prose-gate-and-no-executor shape -> one hit,
    `screening-skills`, which already pairs a deterministic gate with a judgment pass.
    Precedent for the design, not a conflict.
  MISSED, and caught by the person who asked for the work, not by either attacker:
    a sibling gate already exists in this substrate. Its rules are the same four this
    design re-derived independently — deterministic checks executed in code with the
    producer's self-report never trusted; judgment criteria resolved by a party that
    is not the producing model; a THREE-state verdict whose middle state means
    "could not verify"; and zero-criteria reporting NO-GO rather than pass.
    The damning part: `cheese-log.md`'s own LATERAL sweep had ALREADY logged this hit —
    "Foreman's gate.py already refuses the worker's self-report and derives from real
    exit codes" — and this run read that log for its floor descent and did not fold
    the hit forward. A lateral hit recorded in a previous run and not carried into
    the next one is the LATERAL stage failing in the most avoidable way available.
    Disposition: NOT a duplicate to be merged. The sibling gates work products
    against a contract written before the work; this gates the reasoning record of a
    design process, and I2 forbids an OSS release depending on private
    infrastructure. What was taken: its rule that an unresolved check is never
    laundered as verified, which exposed a real defect here — a requested
    `--occurrence` check that could not run was reporting nothing at all under
    `--quiet`, making "could not check R2" byte-identical to "R2 held". Now O0
    UNVERIFIED, non-zero. Two instances of one floor in two domains, which is what
    FLOORS.md P1 predicts.
  searched: `~/oss` for house OSS conventions -> one hit, `claude-subagent-calibrator`:
    MIT, single-file, no dependencies, README leading with measured numbers and an
    honest caveat about them. Matched.

---

## CONVERGE

REFINE-PASS 1: before dispatching the attack, the author tested the instrument against
  its own standard — `cheese-attack` step 3 asks "is its success message distinguishable
  from its did-nothing message?" A 20-line log of placeholder content scored
  `RECORD COMPLETE — 15/15`. The disclaimer was printed as a footer while the headline
  was green, and headlines are what get quoted. Added substance signals S1-S4 and a
  three-state verdict in which `RECORD THIN` exits non-zero. Real logs score 78, 40 and
  27 evidence citations; the placeholder log scores 0.

ADVERSARIAL: independent adversary subagent (claude-opus-5), dispatched by the author,
  authored none of the artifacts and made no edits. Returned 11 findings, 6 blocking.

ATTACK-PASS 1: eleven findings. Dispositions:
  F1 fatal — ACCEPTED. `RECORD COMPLETE` still reachable over a log whose every block
     was the single character `x`; `minlen=1` is the absence of a threshold, not one.
     Fixed by S1-S4 and the THIN verdict.
  F2 fatal — ACCEPTED. C12 defeated by respelling one agent two ways
     ("sonnet-4-5" vs "Sonnet 4.5"), and the template's literal placeholder
     "<attacker identity — must differ from AUTHOR>" was accepted as an identity.
     Fixed by normalising identities and rejecting placeholders.
  F3 fatal — ACCEPTED, AND IT OVERTURNED THE FLOOR. See OVERTURN below.
  F4 fatal — ACCEPTED. C13 matched "no findings" as a substring, so a final pass reading
     'the attacker says "no findings" is never acceptable, and raised four fatal ones'
     was graded "last empty". Fixed with a strict whole-block match.
  F5 serious — ACCEPTED. The conditions number seven, not six. Condition #1 mapped to no
     check and no residue: it went from author-asserted to graded by nobody, and the
     trend counted that as progress because the condition left the denominator. The
     unit also shifted between TREND and BOUND. Fixed by adding R3 and restating the
     trend above with one consistent unit.
  F6, F7 serious — ACCEPTED. C8 harvested every number on the line, so "(as of 2026)"
     broke a valid trend and unrelated dates concatenated into a false one. Fixed by
     reading only the arrow-delimited run.
  F8 serious — ACCEPTED. The README called `examples/` "the one to copy" and the
     directory was EMPTY, yet `--pointers` returned green — the exact failure that mode
     exists to catch. Fixed by flagging empty-directory links; this file is the example.
  F9 minor — ACCEPTED. Keys matched as bare prefixes, so "STOPPING here." became a STOP
     block. Fixed by requiring the colon.
  F10 minor — DEFERRED, owner: the maintainer. `--pointers` is release-integrity
     checking inside a run-record gate, with a hand-maintained English denylist. It
     found 7 real dangling pointers, so it earns its place for now; the denylist is
     recorded as a known maintenance cost rather than defended.
  F11 minor — ACCEPTED. `install.sh` clobbered existing skills silently. Now refuses by
     default and requires FORCE=1.

OVERTURN: the independent attacker overturned the floor mid-run, on evidence, and the
  author accepted it. The original floor claimed "author == grader" — that cheese diagnoses
  that shape as the canonical hollow-work failure and had instantiated it in its own
  gate. The attacker disproved it from the corpus: `cheese-log.md:225-228` records run 1
  REFUSING to self-certify — "Self-certifying the completeness of an audit whose finding
  is 'author == grader' would be the finding, committed again" — and dispatching four
  independent adversarial passes to a different named agent. Runs 1 and 3 also did the
  three-clause floor test correctly, under a heading no checker could address. So the
  runs were not self-certifying; the record was unreadable. The corrected floor above is
  shallower and strictly upstream, and the artifact survives the correction unchanged,
  because the literal key schema was doing the load-bearing work all along. The release
  had also been contradicting itself: the README already stated the shallower cause
  while the gate's own documentation stated the other one.

ATTACK-PASS 2: twelve findings, ten blocking, one retracted by the attacker itself.
  A second independent adversary, re-anchored on commit 093141a after noting the tree
  had moved under it. Dispositions:
  G1 fatal — ACCEPTED. The F1 fix did not work. S1-S4 are quantity thresholds, so
     RECORD COMPLETE was still reachable: once with an `x`-filled log padded past the
     character minimums, once with a well-formed log in which **every cited path was
     fiction**. S1 counted citations and never resolved one, while a resolver already
     sat unwired in the same file. Fixed by S5, which resolves cited paths.
  G2 fatal — ACCEPTED, and it is the same violation as pass 1. Nine files were
     created or rewritten while pass 2 was in flight; `examples/` was created 0.7s
     after the attacker cloned HEAD to read it. The pass-1 lesson "freeze the artifact
     before dispatching" was recorded and not enacted for the very next attack. Fixed
     by making the freeze a STEP in the ATTACK stage, not a lesson in a log.
  G3 fatal — ACCEPTED. Nothing obliged anyone to run `cheese-lint`; its only invocation
     was a prose sentence evaluated by the author. Floor-test clause 1 corrected
     above; obligation given a mechanism in `.github/workflows/cheese-lint.yml`, and the
     attacker now rules on whether the gate was run.
  G4 serious — ACCEPTED. R3 had a printout and no assignee: `cheese-attack/SKILL.md` still
     said "Rule on R1 and R2", so the endpoint of 7 was really 6 — the same
     graded-by-nobody state one document downstream. Propagated to the attack skill,
     the controller, the template and the linter's own output.
  G5 serious — ACCEPTED. C12's normaliser was wrong 5 times out of 6 in **both**
     directions: it read `Sōren Vale` and `Soren Vale` as two agents (the diacritic is
     stripped to nothing) while reading `opus` and `opus-4` as one. Identity matching
     was abandoned rather than tuned — the check now verifies only that two distinct
     non-placeholder identities were recorded, and says so in its own name.
  G6 serious — ACCEPTED. C13 still accepted meaning-inverting finals ("no *new*
     findings", "no findings *block* this release") while rejecting honest empties
     that explained themselves. Fixed by reading only the claim before an explanatory
     dash, and refusing qualifiers that narrow the claim to a subset.
  G7 serious — ACCEPTED. `to` was a sequence connector, so "measured 2024 to 2026 —
     12 -> 6 -> 1" graded as *increasing* over the date range. The F7 regression test
     used `and`, which the regex never accepted: the test was written to the fix
     rather than to the failure class. Arrows only now.
  G8 serious — ACCEPTED. `--occurrence` was broken three ways: false green at
     one-second commit resolution, permanently red in any pre-existing repository
     (it compared against the repo's first commit ever), and silent under `--quiet`.
     Fixed with epoch integers, a window scoped to the run, and a visible skip.
  G10 serious — ACCEPTED. The README's corpus numbers went stale because the F9 colon
     fix made `ENDPOINT (revised):` invisible — the release's own named drift pattern,
     recurring inside the release. Parser now accepts a parenthetical qualifier, which
     is exactly what an honest re-entry looks like; numbers re-measured.
  G11 minor — ACCEPTED. Floor-test clause 2 overclaimed by one; corrected above.
  G12 minor — ACCEPTED. `FLOORS.md` entered during an unconverged run and no pass has
     attacked it. Recorded here rather than quietly kept; it goes to ATTACK-PASS 3.
  G9 — RETRACTED BY THE ATTACKER. It reported `install.sh` partially installing and
     aborting because `agents/` was untracked. True of the pre-commit working tree,
     false of the commit. It re-verified against a clean clone and withdrew the
     finding. Recorded because a retraction is evidence about the attacker's
     calibration, and deleting it would leave a less honest record.

OVERTURN (second): the attacker did not overturn the floor — it tried and could not,
  reporting "my attack is on its acceptance test, not on its truth". What fell was
  **clause 1 of the floor's acceptance test**, which is a different and narrower
  thing. The floor stands; the guarantee attached to it did not.

ATTACK-PASS 3: TWO independent attackers, different lenses, against a frozen commit.
  Both verified the freeze held for their whole pass — the pass-1 lesson finally
  enacted rather than recorded. 29 findings between them. Dispositions:

  THE RECURRING CLASS — H1 (lens A, fatal). A third defeat of the "substance"
  signals: a record about "purple bananas per fortnight" scored RECORD COMPLETE,
  exit 0, once its citations pointed at real files unrelated to every claim in it.
  Pass 1 used blocks of `x`; pass 2 used fabricated citations; pass 3 used real
  irrelevant ones. THREE PASSES, SAME CLASS — the stop rule fired.
  Per that rule the fix is NOT a fourth threshold. The claim was the only thing
  ever false: any text-checkable property can be satisfied by text, so no checker
  reading a document can find substance in it. S1–S5 are renamed FORM signals and
  now claim only what they do — catch records that are cheaply empty. Accepted.

  THE FLOOR — H2 (lens B, fatal). The descent terminated one level early, and the
  counterexample was in this run's own LATERAL block: `probe-lint` is readable and
  correct with ZERO call sites. Readability and obligation are two independent
  necessary conditions; the descent asked only one. FLOOR revised above; the wrong
  descent is kept with its error rather than rewritten. Accepted, and it is the
  most valuable finding of all three passes.

  H3 (lens B, fatal) — clause 1's earlier "correction" lowered the bar to meet the
  artifact rather than raising the artifact, and the retained heading let C4 pass on
  a keyword while the body disclaimed it. ACCEPTED without argument: clause 1 is now
  recorded as NOT MET, and C4 fails this log accordingly. The run reports its own
  floor test as failing.
  H4 (lens A, fatal) — `--occurrence` reported GREEN on the maximal R2 violation
  (all implementation committed the day before the record existed, outside its
  window by construction) and RED on a compliant run; its second check compared a
  set against its own subset and could never fail. Reproduced independently before
  accepting. It no longer votes: it prints the timeline and R2 stays the attacker's,
  which is where the design always put it.
  H5 (lens A, serious) — C13 sorted by the author's own pass NUMBERS, so `1, 9, 2`
  with a fatal finding in pass 2 read as converged. The author must not supply the
  sort key for the check that grades the author. Now ordered by position.
  H6 (lens A, fatal) — C13 read only the claim before an explanatory dash, so
  "empty — but four fatal findings survive" passed. The whole block is now scanned
  for contradiction, negation-aware so "no findings survived" still reads as empty.
  H7 (lens A, serious) — S5 passed at 2 of 41: one real citation laundered forty
  fabricated ones. Now a ratio.
  H8 (lens B, serious) — the CI gate was red on every commit by construction, so it
  obliged nothing and pressured the maintainer toward deleting the honest example.
  Expected-incomplete logs are now DECLARED by name with a reason.
  H9 (lens A+B, serious) — the CI "nothing was evaluated" guard was unreachable
  (`nullglob` never drops a literal), and scope was set by filename stem — the repo's
  own FLOORS P3, in the file added to close its biggest finding. Now scoped by
  content (`AUTHOR:`), with the DEAD guard verified reachable.
  H10 (lens A, serious) — CI used a depth-1 clone, so the instrument in CI observed a
  synthesised history and disagreed with the local one. `fetch-depth: 0`.
  H11 (lens A, serious) — C4 accepted the negation of all three clauses it checks.
  H12 (lens A, serious) — C12 reported "two identities recorded" over a blank AUTHOR.
  H13 (lens A, serious) — `--pointers` fired on CommonMark titles and anchor links,
  the two commonest markdown link forms. Both now stripped before resolution.
  H14 (lens B, serious) — FLOORS.md P1 still carried the framing this run overturned,
  added by the commit that recorded the overturn. Marked as retracted in place rather
  than deleted; a pattern library that silently edits its own history is the thing it
  warns about.
  H15 (lens B, serious) — the run's biggest lesson never became a pattern. Added as
  P1b, "the grader nobody is obliged to run", with its tell.
  H16 (lens B, minor) — the meta-pattern was held together by whichever of two claims
  fit each member; P6 fits neither reading. One claim now, five members.
  H17 (lens B, serious) — R3 was VIOLATED by the pass-2 remediation, in the very
  commit that added the warning against it. ACCEPTED AND RULED, not softened: ten
  findings were patched in one motion with no candidate sets. This pass clustered its
  work into named design decisions instead, which is the only reason the recurring
  class died rather than getting a fourth threshold.
  H18 (lens B, serious) — three counts of one defect set inside one file (four / five
  / six). The stale "six" is corrected above; the descent records four observations
  and clause 2 claims five, which is itself the finding: clause 2 counts a
  manifestation the descent never recorded observing.
  H19–H29 (minor, both lenses) — a stale line-number citation, README "Two" vs the
  tool's "Three", a sample-output mismatch, S1 accepting 7-digit decimals, `install.sh`
  merging rather than replacing under FORCE=1, `--pointers` printing success over zero
  references, C8 reading only the first arrow-run, and the `examples/` skill-name
  exemption. Accepted; the ones touching correctness are fixed, the cosmetic ones
  recorded.

  NOT ACCEPTED, with evidence: lens A's claim that `README.md` and `/etc/hostname`
  defeat S5 — it withdrew this itself on measurement (`PATHCITE_RE` requires a slash
  and an extension, so those are never treated as citations at all). Kept because a
  self-correction mid-report is evidence about the attacker's calibration.

ATTACK-PASS 4: <not run. This run is NOT converged. Pass 1 returned 11 findings,
  pass 2 returned 12, pass 3 returned 29 across two lenses. The recurring class died
  at pass 3 by correcting a claim rather than a threshold, but the stop rule is
  explicit that convergence requires a full pass returning empty, and none has.>

EXECUTION: publish to a public git remote under MIT. The change boundary is this
  repository only; nothing in any other system is modified. Verification before
  handoff: `cheese-lint --selfcheck` (every finding from both passes regression-locked),
  `cheese-lint --pointers .`, `cheese-lint` against all three historical runs and against both
  attackers' hollow fixtures, and `install.sh` into a clean prefix. The gate is
  additionally run by `.github/workflows/cheese-lint.yml`, which is the party that is
  neither the author nor the model.

STOP: not reached, and the stop rule FIRED rather than being waived. The class
  "the instrument is satisfiable without the thing it watches" survived three passes,
  which the rule says must send the run back to FLOOR rather than to a fourth patch.
  It did: the floor is revised to two necessary conditions and the instrument's claim
  is cut down to what it can actually do. That is the rule working, not the run
  failing. Convergence still requires a full pass returning empty and none has.
  Claiming convergence
  here would be the one failure this entire release was built to make visible.

---

## What this run cost, honestly

R2 was VIOLATED and the attacker caught it. `cheese/SKILL.md` says cheese is read-only
until the execution handoff; the author was writing README.md, LICENSE and install.sh
*while the first attack was running against the artifact*, which the attacker
established from file mtimes (21:57:21, 21:57:33) against its own read times. The lesson
is mechanical, not moral: **freeze the artifact before dispatching the attack.** An
attacker reviewing a moving target cannot tell you what it reviewed.

R1 was NOT ASSESSED, for the correct reason: this run did not keep its record in the
mandatory format while it was happening — the log was written afterward, from the
session. The method requires an cheese-log at the task root, and for most of this run there
wasn't one. That is why this file exists.

---

David Everett + Sōren Vale
