OXFMT := npx --yes oxfmt@0.77.0
CASE ?= *

.PHONY: help format format-check validate eval

help:
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  %-14s %s\n", $$1, $$2}'

format: ## Format Markdown and JSON files
	$(OXFMT) .

format-check: ## Fail when a file is not formatted
	$(OXFMT) --check .

validate: ## Validate the plugin, marketplace and skill frontmatter
	claude plugin validate . --strict

eval: ## Run eval cases against the baseline, e.g. make eval CASE='go-*'
	claude plugin eval . --case '$(CASE)' --allow-tools Write Edit --no-publish
