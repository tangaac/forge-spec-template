LANGUAGE := {{ language }}

build:
{% if language == "python" %}
	@uv build
{% elsif language == "typescript" %}
	@pnpm install --frozen-lockfile
	@pnpm build
{% elsif language == "go" %}
	@go build ./...
{% else %}
	@cargo build --workspace
{% endif %}

check:
{% if language == "python" %}
	@uv run python -m compileall -q src tests
{% elsif language == "typescript" %}
	@pnpm typecheck
{% elsif language == "go" %}
	@go vet ./...
{% else %}
	@cargo check --workspace --all-targets --all-features
{% endif %}

fmt:
{% if language == "python" %}
	@uv run ruff format .
{% elsif language == "typescript" %}
	@pnpm exec biome format --write .
{% elsif language == "go" %}
	@gofmt -w .
{% else %}
	@cargo +nightly fmt --all
{% endif %}

lint:
{% if language == "python" %}
	@uv run ruff format --check .
	@uv run ruff check .
	@uv run mypy
{% elsif language == "typescript" %}
	@pnpm exec biome check .
	@pnpm typecheck
{% elsif language == "go" %}
	@out=$$(gofmt -l .); if [ -n "$$out" ]; then echo "unformatted files:"; echo "$$out"; exit 1; fi
	@go vet ./...
{% else %}
	@cargo +nightly fmt --all -- --check
	@cargo clippy --workspace --all-targets --all-features -- -D warnings
{% endif %}

test:
{% if language == "python" %}
	@uv run pytest
{% elsif language == "typescript" %}
	@pnpm test
{% elsif language == "go" %}
	@go test ./...
{% else %}
	@cargo test --workspace --all-features
{% endif %}

audit:
{% if language == "python" %}
	@uv run pip-audit
{% elsif language == "typescript" %}
	@pnpm audit --prod
{% elsif language == "go" %}
	@govulncheck ./...
{% else %}
	@cargo audit
	@cargo deny check
{% endif %}

ci: lint test audit

doc-backend:
	@if command -v clade >/dev/null 2>&1 && clade auth status --json 2>/dev/null | grep -q '"origin"'; then \
		echo clade; \
	elif command -v clade >/dev/null 2>&1; then \
		echo "clade is installed but not logged in: run 'clade login' (or 'clade doctor')" >&2; \
		exit 1; \
	else \
		echo local; \
	fi

release:
	@git cliff -o CHANGELOG.md
	@git commit -a -n -m "chore(release): update CHANGELOG.md" || true
	@git push origin master
	@echo "Tag the release to publish: git tag v<version> && git push origin v<version>"

update-submodule:
	@git submodule update --init --recursive --remote

.PHONY: build check fmt lint test audit ci doc-backend release update-submodule
