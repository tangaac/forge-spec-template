![](https://YOUR_GITHUB_USER/forge-spec-template/workflows/ci/badge.svg)

# forge-spec-template

A language-agnostic, agent-ready project template implementing a **spec-driven development
workflow**: an AI coding agent (pi, Codex, or any agent that reads `AGENTS.md`) turns ideas into
research memos, load-bearing specs, and phases of reviewed, gate-checked code.

Forked in spirit from [tyrchen/rust-lib-template](https://github.com/tyrchen/rust-lib-template),
generalized from Rust to any language.

## How to use it

```bash
$ cargo generate --git YOUR_GITHUB_USER/forge-spec-template
```

`cargo generate` asks which **language pack** to apply (default `python`; also `typescript`, `go`,
`rust`), then renders a project with that language's scaffold, quality gates, and engineering norms.

## What you get

### The workflow core (language-agnostic)

- `AGENTS.md` — the single source of agent instructions: completion discipline, commit hygiene,
  documentation backend rules, scoped-verification philosophy, and the binding engineering norms
  for your chosen language pack.
- `.agents/skills/{spec,research,impl}` — three skills implementing the loop (read natively by
  [pi](https://github.com/earendil-works/pi) and Codex; `agents/openai.yaml` carries Codex skill UI
  metadata):
  - **spec** — turn a feature idea into a dependency-ordered spec set (PRD, designs, roadmap, impl
    plan, key decisions) under `./specs`.
  - **research** — vendor reference repos as git submodules under `./vendors` and write deep
    research memos (spike / study / survey) under `./docs/research`.
  - **impl** — land one phase of the impl plan end-to-end, run an independent code review against
    the specs, and fix every valid finding before declaring done.
- `specs/` — numbered spec layout where the number is the build order (`00-prd`, component designs,
  `90-roadmap` for stakeholders, `91-impl-plan` for engineers, `99-key-decisions`).
- A `no-co-author-trailers` commit-msg hook rejects AI attribution, so history stays human-authored.

### Language packs

Each pack ships a minimal buildable scaffold, Makefile quality gates, CI steps, pre-commit hooks,
and a norm section in `AGENTS.md`:

| Pack | Toolchain | Gates (`make …`) |
| ---- | --------- | ---------------- |
| `python` | uv, Python 3.14 | `ruff format` + `ruff` + `mypy --strict` + `pytest` + `pip-audit` |
| `typescript` | Node 24, pnpm, ESM | `biome check` + `tsc --noEmit` + `vitest` + `pnpm audit` |
| `go` | Go (pinned in go.mod) | `gofmt` + `go vet` + `go test` + `govulncheck` |
| `rust` | stable + nightly rustfmt | `cargo fmt/clippy -D warnings` + `cargo test` + `cargo audit` + `cargo deny` |

## Common tasks

```bash
make fmt      # formatter (language-specific)
make lint     # format check + linter + type checker
make test     # test suite
make audit    # dependency vulnerability / license checks
make ci       # lint + test + audit
```

## Spec-driven workflow

```text
  research ──▶ spec ──▶ impl ──▶ review ──▶ next phase
  (vendors      (PRD,     (one phase  (independent
   + memos)      designs,  end-to-end  subagent vs.
                 roadmap,  + gates)    the specs)
                 impl plan)
```

Typical loop:

1. `do research on <repo>` — vendor it, study it, get a memo with evidence.
2. `write the spec for X` — PRD → designs → roadmap + impl plan with exit criteria.
3. `build phase 1` — implemented, gated, independently reviewed, committed.
4. `build phase 2` — repeat until the roadmap is done.

Have fun with this crate!

## License

This project is distributed under the terms of MIT.

See [LICENSE](LICENSE.md) for details.
