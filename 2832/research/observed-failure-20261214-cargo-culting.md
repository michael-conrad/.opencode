# Observed failure — cargo-culting authoring (2026-12-14, implementation session of .opencode#2832)

## Evidence class

Two incidents in the implementation cycle of `.opencode#2832`, both instances of one defect:
deck content authored by **pattern-transplant from a neighboring surface** instead of
**derivation from the named requirement and stated facts**.

## Incident 1 — Read-link relative path transplanted across directory depths

**What was authored:** `.opencode/guidelines/context-economy.md` (I-1's deliverable) carried
two floor Read-links.

**The transplant:** both links used the relative target `(../../floor.md)` — a copy of the
path form working from `skills/git-workflow-cleanup/SKILL.md:25`
(`Read [the floor's authorization vocabulary](../../floor.md)`), where `../../` is correct
because that file sits TWO levels below `.opencode/` (`skills/<name>/SKILL.md`).
The guideline sits ONE level below (`.opencode/guidelines/`), so the derived path is
`(../floor.md)`. The copied form resolves outside the deck and the references were broken.

**Observed mechanism output (reference-integrity, verbatim):

```
REFERENCE-INTEGRITY: FAIL
BROKEN  /home/muksihs/git/opencode-config/.opencode/guidelines/context-economy.md: Read-link target not found ["the floor's dispatch section"](../../floor.md)
BROKEN  /home/muksihs/git/opencode-config/.opencode/guidelines/context-economy.md: Read-link target not found ["the floor's concurrency bounds"](../../floor.md)
Checked 1 file(s); 2 broken reference(s).
```

**Remediation applied in-session:** paths recomputed from the authored file's own directory
depth (`(../floor.md)`; the links' TEXT was not the defect — a first fix that rewrote link
text to match the target heading was itself an undifferentiated guess, and the checker's
FAIL persisted until the path was derived, not guessed). `reference-integrity` exit 0.
The corrected file is I-1's commit `1646fbadd`.

**Root cause:** the path form was taken from the only in-context exemplar (the
git-workflow-cleanup card) without computing the target's resolution from the authored
file's own location.

## Incident 2 — instrument chosen by analogy, not capability

**What was attempted:** file discovery for `.opencode/.issues/2832/spec.md`.

**The error:** the `glob` tool was run with pattern `.opencode/.issues/2832/*.md` and
returned `No files found`. `glob` does not traverse submodules — the floor's Environment
section states this as standing law (`.opencode/floor.md`: "The `glob` tool does not
traverse submodules — 'no files found' there is false absence; use `grep`, `read`, or
`bash` for submodule file discovery."). The `read` tool, called with the known exact path,
read the file immediately.

**Root cause:** the instrument was picked by surface similarity (a file lookup), not by the
stated capability fact covering the target.

## Systemic classification

- Pattern: **cargo-culting authoring** — content, paths, link forms, or instrument choices
  ride in from an exemplar without a stated derivation from the owning requirement and the
  target's actual facts.
- Fact-decidable anchor: `reference-integrity` observed class 1 mechanistically (exit FAIL
  on the transplanted paths); class 2 is judgment-observed (wrong-instrument choice).
- The in-session method correction (2026-12-14): every authored hunk derives from its named
  requirement (R-x) and the target file's actual location and consumers; deck precedent is
  cited as precedent only.
- Developer directive (verbatim, 2026-12-14): "add an SC to fix this defective cargo
  culting behavior" — carried as `#2832` spec R-12 / S-12.
