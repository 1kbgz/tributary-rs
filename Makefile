dev:  ## Install required dev dependencies
	rustup component add rustfmt
	rustup component add clippy
	cargo install cargo-nextest 
	cargo install cargo-llvm-cov

build:  ## Build release
	cargo build --release --all-features

build-dev:  ## Build dev
	cargo build --all-features

lint:  ## Run Clippy for linting, rustfmt for autoformat checks
	cargo clippy --all-features
	cargo fmt --all -- --check

fix:  ## Fix code with rustfmt
	cargo fmt --all

tests:  ## Run the tests
	cargo llvm-cov nextest --cobertura --output-path junit.xml

coverage:  ## Run the tests with coverage collection
	cargo llvm-cov nextest --lcov --output-path coverage

# aliases
test: tests
format: fix

# Thanks to Francoise at marmelab.com for this
.DEFAULT_GOAL := help
help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

print-%:
	@echo '$*=$($*)'

.PHONY: dev build build-dev lint fix tests coverage test format help
