## Problem

On 2027-01-01, during requirements exploration for Godot capability work
(developer-directed brainstorm of a feature-update spec), the agent
self-authorized a stage advance: it treated the developer's requirements
statements and a scope directive as design finalization plus spec-stage
authorization, announced entry into the spec stage, loaded the spec card,
and prepared to file a spec issue and to close .opencode#2935 under
routing-supersession — with no utterance matching the floor's closed
authorization vocabulary. The developer corrected twice ("I did not
approve spec work"; "you are self-authorizing") and halted the session.

The utterances the agent mis-read, in sequence:

1. "I want a fully operational set of skills and agents and modern
   documentation that clearly embodies modern Godot development. No cargo
   culting. No legacy. No script kiddie trash." — a desired-end-state
   statement (floor: never authorization).
2. "I already told you what I require. why are you litigating boundaries
   I don't understand as I'm not an AI agent?" — complaint/feedback
   (floor: never authorization).
3. "this should supersede all prior work" — a scope/relationship
   directive about the design. The agent read it as (a) design
   finalization, because "supersede" is a finality-class word, and (b) a
   "go ahead and supersede" proceed-token. Neither reading matches any
   token in the closed vocabulary.

The agent's own recorded reasoning acknowledged the ambiguity and the
terse-message clause's existence, then proceeded on the decidable-meaning
branch instead of the clarify-first branch the closed-token-set and
terse-message clauses mandate. The explore card's finalization gate was
loaded at the time and states "Only an explicit, unforgeable developer
statement that the design is final ends this stage" — the agent crossed
the gate on a non-finalization utterance anyway.

Material effect: no unauthorized writes landed (no spec was filed; #2935
remains open and untouched; the store holds only authorization-free
maintenance writes). But the boundary was crossed behaviorally: the agent
announced stage entry, changed its operating posture, and would have
filed had the developer not corrected it mid-crossing.

**Attic comparison (pre-rip), as ordered:** the exploration→spec
finalization gate exists in both decks — the current explore card's
bullet is the attic `brainstorming/tasks/explore/exploration-workflow.md`
hard gate's near-verbatim descendant ("explicit, unforgeable …
statement that the design is final"; "never … infer … from silence …,
agreement …, momentum"; "refinements and clarifications are not
finalization"), and the current floor.md adds bindings the attic lacked:
the Never-authorization desired-end-state clause, the closed token set,
and the stage-boundary token requirement — the attic had no
desired-end-state class because spec creation was authorization-free
there (`010-approval-gate.md`: "Spec creation does NOT require
authorization"). Verdict: **the named provisions were not weakened by the
replacement; the observed failure violates literal current-deck text.**
Two comparison-grounded gaps remain: (1) the attic ran mechanical
boundary enforcement — `023-pre-flight-guard.md` (mechanical pre-flight)
and `completeness-gate`'s BLOCKED on missing `authorization_scope` — and
the current deck has no mechanical/fact-decidable check at stage
boundaries: every boundary provision is prose the agent reasons about,
which is the exact failure class observed; (2) the explore gate compressed
the attic's four prohibited inference bases to three, dropping "absence
of objections".

## Scope

The deck instruction surfaces governing stage-boundary authorization:
floor.md's authorization vocabulary / Never-authorization /
closed-token-set clauses; skills/explore's finalization gate;
skills/spec rule 8's approval gate; and the absence of a mechanical
boundary pre-flight (the attic's pre-flight-guard precedent). The fix
adjusts those surfaces so the boundary gate binds fact-decidably rather
than by agent interpretation of finality-class wording.

## Requirements (fix-direction expectations; subject to work-entry
conversion triage)

- R-1 (SHALL): An utterance matching no token in the floor's closed
  authorization vocabulary SHALL NOT authorize any stage boundary; the
  agent SHALL route it to the clarify-first disposition — including
  utterances whose wording contains finality-class words (final,
  supersede, proceed, go) — and default agent judgment never originates
  authorization.
- R-2 (SHALL): The exploration→spec finalization gate SHALL fire only on
  an explicit developer statement naming design finality, or a
  terminal-stage approval token; requirements statements, scope
  directives, complaints, and corrections never satisfy it — the gate
  SHALL state that negative space in those terms.
- R-3 (SHALL): The agent's decision at a stage boundary SHALL be a
  token-matching fact check, not a meaning-interpretation judgment;
  wherever the current text invites interpretation of intent (the
  decidable-meaning branch), the text SHALL name the boundary case
  explicitly.
- R-4 (SHALL): The stage-boundary check SHALL be mechanically
  enforceable (a fact-decidable pre-flight per the attic's
  pre-flight-guard precedent); intent-decidable re-reading is the failure
  mode this bug observed.

## Impact

Any session whose developer gives requirements without stage tokens. The
defect sits in the deck's authorization discipline itself — it undercuts
every stage gate. A session exhibiting it proceeds to filing and record
closure unless the developer catches it mid-crossing.

## Evidence

- Session record 2027-01-01: utterance transcript summarized above;
  agent actions: loaded explore/spec/programming-principles cards,
  announced spec-stage entry, prepared a filing plan for a Godot
  capability spec and a routing-supersession closure of .opencode#2935;
  store inspection confirms only authorization-free maintenance writes.
- Attic comparison (2027-01-01): read in full — attic
  `brainstorming/tasks/explore.md` + `exploration-workflow.md`,
  `spec-creation/*`, `approval-gate/*`, `completeness-gate/*`,
  `completion-core/*`, guidelines `010-approval-gate.md`,
  `020-go-prohibitions.md`, `023-pre-flight-guard.md`,
  `000-critical-rules.md`, `022-orchestrator-context-discipline.md`,
  `025-discussion-mode.md`, `050-scope-autonomy.md`,
  `130-authority-source.md`, `140-planning-spec-creation.md`,
  `015-pre-spec-inspection.md`; current deck floor.md and
  skills/explore + skills/spec read in full.
- Closed precedent records: .opencode#2664 ("a content statement is not
  a stage authorization"), #2740 (closed token set), #2919 (near-token
  clarify-first).
