YEAR  := 2026
GLEAM := mise exec -- gleam

# AOC_COOKIE lives in .env (gitignored). Never commit it.
-include .env
export AOC_COOKIE

.PHONY: help setup new fetch run run-all test fmt check check-js web vis require-day

help: ## List targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-10s %s\n", $$1, $$2}'

setup: ## One-off machine setup: toolchain, deps, git hooks, .env
	mise trust
	mise install
	git config core.hooksPath .githooks
	$(GLEAM) deps download
	cd web && $(GLEAM) deps download
	@[ -f .env ] || (cp .env.example .env && echo "Created .env — add your AOC_COOKIE to it")

new: require-day ## Scaffold a day (stub + example file), fetching input if AOC_COOKIE is set
	$(GLEAM) dev -- new $(DAY) --year=$(YEAR) --parse --example $(if $(AOC_COOKIE),--fetch,)

fetch: require-day ## (Re)fetch a day's input; only replaces an empty input file
	@f=input/$(YEAR)/$(DAY).txt; \
	if [ -s $$f ]; then echo "$$f already has content, leaving it alone"; exit 0; fi; \
	rm -f $$f; \
	$(GLEAM) dev -- new $(DAY) --year=$(YEAR) --fetch 2>&1 | grep -v "already exists" || true; \
	[ -s $$f ] && echo "fetched $$f" || (echo "fetch failed — is AOC_COOKIE set in .env?"; exit 1)

run: require-day ## Run a day (EXAMPLE=1 for example input, TIMEOUT=ms to cap the run)
	$(GLEAM) dev -- run $(DAY) --year=$(YEAR) --timed $(if $(EXAMPLE),--example,) $(if $(TIMEOUT),--timeout=$(TIMEOUT),)

run-all: ## Run every day
	$(GLEAM) dev -- run all --year=$(YEAR) --timed

test: ## Run gleeunit tests
	$(GLEAM) test

fmt: ## Format all Gleam code
	$(GLEAM) format src test dev web/src

check: check-js ## Everything CI runs
	$(GLEAM) format --check src test dev web/src
	$(GLEAM) build --target erlang
	$(GLEAM) test
	cd web && $(GLEAM) build

# Builds a copy of the solver package (without dev/, which holds the
# Erlang-only gladvent runner) for JavaScript, so any Erlang-only code
# in src/ fails here rather than when you start a browser visualiser.
check-js: ## Check src/ compiles for JavaScript
	@rm -rf build/js-check && mkdir -p build/js-check
	@cp -R gleam.toml manifest.toml src build/js-check/
	cd build/js-check && $(GLEAM) build --target javascript

web: ## Serve the browser visualisers (Lustre dev server)
	cd web && $(GLEAM) run -m lustre/dev start

vis: require-day ## Run a terminal visualiser: dev/vis/day_N.gleam
	$(GLEAM) run -m vis/day_$(DAY)

require-day:
	@[ -n "$(DAY)" ] || (echo "Usage: make $(MAKECMDGOALS) DAY=N"; exit 1)
