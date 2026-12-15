# Specs

All specs that the AI agent generates code from. Written and maintained by the **spec** skill
(`.agents/skills/spec/SKILL.md`).

## Layout

Numbered files, where the number is the **build order** (reading top-to-bottom matches delivery):

```text
specs/
├── index.md            — table of every spec + reading order (created by the spec skill)
├── 00-prd.md           — product requirements: vision, users, goals, non-goals, metrics
├── 10-data-model.md    — wire shapes, envelope / record types, invariants
├── 11-…, 12-…          — component designs in dependency order
├── 20-…                — integrations (transports, sinks, APIs)
├── 60-…, 61-…          — developer experience, workspace/crate layout
├── 70-security.md      — threat model, trust boundaries, redaction
├── 71-performance.md   — budgets, bench harness, CI gates
├── 72-testing.md       — test pyramid, fixtures, verification
├── 80-glossary.md      — disambiguation of overloaded terms
├── 90-roadmap.md       — stakeholder-facing milestones (M0…Mn) + exit criteria
├── 91-impl-plan.md     — engineer-facing dependency-ordered phases + exit criteria
├── 93-improvements-review.md — deferred-findings backlog (created on demand by the impl skill)
└── 99-key-decisions.md — D1…Dn: the "why" behind each load-bearing choice
```

Right-size the set to the problem — a small library may need only `00` + one design + `90`/`91`;
omit any file that does not answer a specific question nothing else answers.

Two documents on purpose:

- `90-roadmap.md` is organized by **user-visible feature** (stakeholders read it).
- `91-impl-plan.md` is organized by **dependency order** (engineers read it).
  They pair 1:1 against milestones but the order and grouping differ.

Research memos that validate spec assumptions live under `./docs/research/` (see the **research**
skill); vendored prior art lives under `./vendors/` as git submodules.
