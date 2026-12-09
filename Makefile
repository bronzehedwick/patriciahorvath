default: build ## build

help: ## Prints help for targets with comments.
	@grep -E '^[a-zA-Z._-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

build: ## Runs `zola`.
	@zola build

clean: ## Remove build directory.
	@if [ -d docs ]; then rm -rf docs; fi && mkdir docs

serve: ## Start development server in the background.
	@zola serve > zola.log 2>&1 &

stop: ## Kill background zola process.
	@pgrep zola | xargs kill

restart: stop serve ## Restart the zola server.
