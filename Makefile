OXFMT := npx --yes oxfmt@0.77.0
CASE ?= *

.PHONY: help format format-check validate eval eval-shell

help:
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  %-14s %s\n", $$1, $$2}'

format: ## Format Markdown and JSON files
	$(OXFMT) .

format-check: ## Fail when a file is not formatted
	$(OXFMT) --check .

validate: ## Validate the plugin, marketplace and skill frontmatter
	claude plugin validate . --strict

eval: ## Run eval cases against the baseline, e.g. make eval CASE='go-*'
	claude plugin eval . --case '$(CASE)' --scaffold --allow-tools Write Edit --no-publish

eval-shell: ## Run eval cases that need a shell, e.g. make eval-shell CASE='debugging-*'
	claude plugin eval . --eval-dir evals-shell --case '$(CASE)' --scaffold --allow-tools Write Edit Bash --no-publish
