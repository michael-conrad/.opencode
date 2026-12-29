<!-- SPDX-FileCopyrightText: 2026 Michael Conrad -->
<!-- SPDX-License-Identifier: MIT -->
<!-- Provenance: AI-authored, .opencode#2554; consumer-side use of the Ainglish register (ainglish.org, CC0); fifth ambiguity family (referent binding) with recorded failure, cover-claim as-of anchor, and spec-revision conversion trigger, .opencode#2592 -->

# Writing discipline — normative prose

This is the deck's writing discipline, triggered from `floor.md`. It is a
discipline, not a dialect: the agent applies judgment wherever it authors
normative prose. Ainglish constructs (the register at
[ainglish.org/register](https://ainglish.org/register)) are optional
instrumentation — plain English that achieves the same disambiguation
satisfies the discipline equally.

## Scope

Everything the agent writes or acts on: deck cards, specs, plans, chat,
commits, PR bodies, issues, code comments. Intensity follows normativity —
rules, authorizations, and scope statements get the full discipline;
descriptive prose gets none.

## The ambiguity-rule families
Ambiguity is a property of English itself, so
incident-by-incident fixes do
not converge. These families cover the deck's recorded misbinding classes as
of 2026-10-13; a new misbind class amends the set rather than being forced
into an existing family. Write so the reader cannot misbind.

### 1. Actor binding — who does this bind?

Bare "we", "you", and passive voice leave the bound actor to inference, and
an agent reads words, not intent. Recorded failures: a prohibition written
"in ANY context" was read to govern repos it did not name (`.opencode#2293`);
a referenced cleanup task was executed in full, deleting unrequested branches
(`.opencode#1011`); a complaint was mapped to a proceed signal
(`.opencode#1031`).

- Name the actor and the scope in the sentence that grants, withholds, or
  prohibits: not "we will review the draft" but "the implementer reviews;
  the developer approves."
- State what an utterance does NOT cover when a reader could plausibly
  extend it there.
- Where the including-vs-excluding reader is load-bearing, plain English
  parentheticals suffice ("we — including you, the agent — will…");
  the register's `we-including-you` / `we-excluding-you` forms are the
  optional instrumentation for the same job.

### 2. Distributive vs collective plurals

A plural predicate can mean each member separately or the group as one
unit, and obligations, payouts, and verifications differ. "The agents
verified the checkpoint" — three verifications or one joint one? Plain
English fixes it in place: "each agent verified…" vs "the agents verified…
as one group." The register's `each-alone` / `as-one` tags are optional.
This family is general grammar; no deck incident is recorded against it.

### 3. Missing evidence vs unmade decision

"It is undecided" can mean nobody looked or nobody chose, and the next
action differs: retrieve the answer, or route an authorized decision.
Recorded failure: a plan writer treated a spec omission as an invitation to
elaborate (`.opencode#1650`). Write which one it is: "no search has been
run" is a fact about evidence; "this has not been decided" names an open
decision owned by someone. The register's `fact-not-known` /
`choice-not-made` forms are optional.

### 4. Claim confidence + falsifier anchoring

An unhedged claim invites reliance it has not earned. Recorded pattern:
unhedged-claim corrections in the lessons-learned record. Anchor the
falsifier in the claim: "the suite is green — unless the integration tests
fail on a fresh checkout." Date evergreen claims: state what the claim was
current as of. The register's `unless(<F>)` wording and `as_of(<t>)` pin are
optional; plain "unless…" and "as of <date>" carry the same meaning.

### 5. Referent binding through possessive/relational compounds

A compound or possessive noun phrase can denote either the entity named or a
property of its container, and which one is meant depends on an unstated
topology. Recorded failure: "the same parent URL the root project repo itself
is cloned from" was read as the repository's own origin when the mandated
referent was the parent repository's remote URL — the misbind survived three
fresh-context audits and produced two invalid clean-room gate invocations and
a submodule-level release branch (`.opencode#2592`).

- Name the referent directly and completely: not "the parent URL the repo is
  cloned from" but "the remote URL of the parent repository — the repository
  this one is consumed as a submodule of".
- State the topology once (which repositories exist, which contains which,
  which hosts releases and tags) before using relational nouns ("parent",
  "the tree", "the store", "the registry").
- When a relational noun ("parent", "root", "trunk", "base") could attach to
  either the entity or its container, qualify the relationship explicitly in
  the same sentence.

The register ratifies no form for this class as of 2026-10-13 (the
uniquely-resolvable-reference demands inside `search-empty`, `supersedes`,
and `meaning-fixed` are the nearest neighbours); the plain-English fix above
is the whole fix.

## Losslessness boundary

Deck prose stays plain English that happens to be precise. A disambiguation
unreadable to a reader without the register loaded has failed the register's
own anti-cipher charter and does not belong in deck prose. Every construct
maps losslessly back to ordinary English; if the plain-English rendering is
clearer, write that instead.

## Anti-pedantry boundary

Constructs are optional. No construct-counting, no mechanical enforcement,
no scripted ambiguity detection anywhere in the deck — the discipline is
intent-decidable and judgment decides. A sentence that is precise without
any construct is fully conformant.

## Terminology normalization

Scope of the bind: spec and plan artifacts the agent authors, and spec and
plan artifacts the agent revises. Where the artifact uses the industry-standard
term for a concept, the concept is expressed in that term.

- **Authoring mandate.** When the agent authors a spec or plan, every concept a
  developer statement describes is expressed in the industry-standard term for
  that concept where such a term exists; the developer's wording is an input to
  normalize, never a template to copy. The agent SHALL NOT carry the developer's
  non-standard wording verbatim into the artifact where a standard term exists.
  Where no industry-standard term exists, the agent expresses the concept in its
  own precise wording derived from the meaning — the developer's phrasing is
  likewise not the copy source.
- **Clarification gate.** The agent requests clarification of a developer
  statement only when the statement's meaning is not resolvable — to the
  industry-standard term where one exists, or to a determinate understanding of
  the concept where none does — by the agent's domain knowledge or bounded live
  research. The absence of an industry-standard term is not a clarification
  ground while the meaning is determinate. When clarification is requested, it
  is open-ended — never a constrained-choice prompt — composed with `floor.md`'s
  standing formula, which this gate amends; it re-derives nothing of the
  formula.
- **Revision application.** When the agent revises an existing spec or plan, it
  applies the authoring mandate to the artifact under revision in the same
  workflow: wording previously carried non-standard is normalized to the
  industry-standard term for the concept it denotes. The revision is the
  conversion trigger, whole-artifact on the terminology dimension — sections the
  request did not name are in scope, and "not asked to touch it" does not exempt
  them (the sibling whole-card-on-touch rule's touch shape). A purely mechanical
  touch (typo, link fix, formatting) SHALL NOT trigger the normalization.
  The trigger composes with the `spec` card's delivered-record revision gate and
  never bypasses it: a revision of a delivered or closed record routes through
  that gate's naming authority — this policy grants no in-place authority over
  delivered records the gate withholds.
- **Normalization boundary.** The mandate never reaches: (a) verbatim quotations
  of developer statements in provenance fields (the spec structure standard's
  User Intent / Original Prompt field and equivalent surfaces) — verbatim
  quotation is provenance, not carried wording; (b) developer-specified names,
  labels, or literals that are themselves the requirement (a named surface,
  product name, CLI name, or literal string the developer stated) — a stated
  name is a requirement, not wording to normalize.
- **Forwards-only.** The mandate does not authorize or trigger retroactive
  conversion of artifacts not under revision; adoption is forwards-only, the
  sibling adoption rule's shape.

## Adoption rules

- **Forwards-only.** Existing content is grandfathered; nothing is
  retroactively converted.
- **Whole-card-on-touch.** A substantive write to a card — or to a
  specification, in its creation or any revision — obligates the editor to
  return the entire card's — or specification's — normative prose under this
  discipline — not just the edited passage. The touch is the conversion
  trigger: sections the request did not name are still in scope, and
  "not asked to touch it" does not exempt them.
- **Touch = substantive write.** An edit that carries or alters normative
  content. Purely mechanical fixes (typos, link rot, formatting) do not
  convert.

## Consumer posture — cite, never mirror, evergreen

The deck declares the trigger and these boundary conditions; the register
carries its own rules, and self-apparent register rules (losslessness,
"passed ≠ applied", rejection-as-evidence) bind without re-declaration in
deck law. No register content is copied into the deck.

Consult the live register at use-time — latest available data governs:

- Register (ratified forms): <https://ainglish.org/register>
- Flagship catalogue (worked examples): <https://ainglish.org/flagships>

Amendment in the register is declared supersession and deprecation is
visible, so live consultation cannot silently change meaning.

---
