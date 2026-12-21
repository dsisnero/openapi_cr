.PHONY: install update format lint test build clean clean-temp generate compare examples example-corpus example-projects example-full-graph hooks

OPENAPI_SOURCES := $(shell find src -type f -name '*.cr')

install:
	shards install

hooks:
	git config core.hooksPath .githooks

update:
	shards update

format:
	crystal tool format src spec

lint:
	crystal tool format --check src spec
	ameba src spec

test:
	crystal spec

build: bin/openapi

# Rebuild the release CLI only when its Crystal sources change. Generation of
# large descriptions (such as Microsoft Graph) then reuses the optimized binary.
bin/openapi: $(OPENAPI_SOURCES) shard.yml shard.lock
	@mkdir -p bin
	CRYSTAL_CACHE_DIR=$(CURDIR)/.crystal-cache crystal build src/cli.cr -o $@ --release

clean: clean-temp
	rm -rf .crystal-cache
	rm -rf bin

clean-temp:
	rm -rf ./temp/*

# Generate clients for all available languages given an OpenAPI spec
# Usage: make generate SPEC=examples/SwaggerPetStore.json CLIENT=PetStore
# Output: temp/petstore/{crystal,ruby,csharp}/
SPEC ?= examples/SwaggerPetStore.json
CLIENT ?= ApiClient
MODELS ?= models
GEN_DIR = ./temp/$(shell basename "$(SPEC)" .json | tr '[:upper:]' '[:lower:]' | tr '.' '_')

generate:
	@echo "=== Generating from: $(SPEC) ==="
	@echo "=== Output dir: $(GEN_DIR) ==="
	@mkdir -p "$(GEN_DIR)/crystal"
	$(MAKE) bin/openapi
	./bin/openapi generate -d "$(SPEC)" -o "$(GEN_DIR)/crystal" --client-name "$(CLIENT)" --models-name "$(MODELS)"
	@echo "Crystal code generated in $(GEN_DIR)/crystal"
	@if command -v kiota >/dev/null 2>&1; then \
		mkdir -p "$(GEN_DIR)/ruby"; \
		kiota generate -l ruby -d "$(SPEC)" -o "$(GEN_DIR)/ruby" --class-name "$(CLIENT)"; \
		echo "Ruby code generated in $(GEN_DIR)/ruby"; \
		mkdir -p "$(GEN_DIR)/csharp"; \
		kiota generate -l csharp -d "$(SPEC)" -o "$(GEN_DIR)/csharp" --class-name "$(CLIENT)" --namespace-name "$(CLIENT)"; \
		echo "CSharp code generated in $(GEN_DIR)/csharp"; \
	else \
		echo ""; \
		echo "kiota CLI not found. Install with:"; \
		echo "  brew install dotnet-sdk && dotnet tool install -g Microsoft.Kiota"; \
		echo "Skipping Ruby/CSharp generation."; \
	fi

# Diff generated Crystal code against Ruby reference
compare: generate
	@echo "=== Crystal: $(wildcard $(GEN_DIR)/crystal/**/*.cr | wc -l) files ==="
	@if [ -d "$(GEN_DIR)/ruby" ]; then \
		echo "=== Ruby: $$(find $(GEN_DIR)/ruby -name '*.rb' | wc -l | tr -d ' ') files ==="; \
		echo "=== CSharp: $$(find $(GEN_DIR)/csharp -name '*.cs' | wc -l | tr -d ' ') files ==="; \
	fi

# --- openapi_examples dev harness regeneration ------------------------------
# `make examples` builds the generator from the CURRENT worktree, points the
# openapi_examples shard (shard.yml + lib/openapi) at that worktree, and
# regenerates each project's client into openapi_examples/<project>/src/.
# Run it from whichever worktree you are iterating in — shard.yml will point
# there so the examples run against your in-progress generator changes.
#
#   make examples                  # regenerate all servers
#   make examples SERVER=petstore  # just one server (fast iteration loop)
#   make examples EX=/path/to/openapi_examples   # override target dir
#
# The current worktree and the main worktree (whose sibling is openapi_examples)
# are discovered with the wktrees CLI. Per-server entries are
# "name:spec:client:relative-output-dir" with spec paths relative to this worktree.
EXAMPLE_SERVERS := \
	msgraph:examples/msgraph/msgraph_v1_latest.json:MsGraph:msgraph/src \
	github:examples/github.json:GitHub:github/src \
	petstore:examples/SwaggerPetStore.json:PetStore:petstore/src
SERVER ?=
EX ?=

examples:
	@set -e; \
	cur=$$(wktrees list --json 2>/dev/null | jq -r '.[]|select(.current==true)|.path' 2>/dev/null || true); \
	[ -n "$$cur" ] || cur="$(CURDIR)"; \
	main=$$(wktrees list --json 2>/dev/null | jq -r '.[]|select(.is_main==true)|.path' 2>/dev/null || true); \
	[ -n "$$main" ] || main="$(CURDIR)"; \
	ex="$(EX)"; [ -n "$$ex" ] || ex="$$(cd "$$main/.." && pwd)/openapi_examples"; \
	test -f "$$ex/shard.yml" || { echo "ERROR: no shard.yml at $$ex (override with EX=/path/to/openapi_examples)"; exit 1; }; \
	echo "==> current worktree : $$cur"; \
	echo "==> openapi_examples : $$ex"; \
	echo "==> build generator from current worktree (release)"; \
	$(MAKE) bin/openapi; \
	echo "==> point shard.yml + lib/openapi at $$cur"; \
	sed 's|^\([[:space:]]*path:\).*|\1 '"$$cur"'|' "$$ex/shard.yml" > "$$ex/shard.yml.tmp" && mv "$$ex/shard.yml.tmp" "$$ex/shard.yml"; \
	mkdir -p "$$ex/lib"; rm -rf "$$ex/lib/openapi"; ln -sfn "$$cur" "$$ex/lib/openapi"; \
	for entry in $(EXAMPLE_SERVERS); do \
	  name=$${entry%%:*}; rest=$${entry#*:}; \
	  spec=$${rest%%:*}; rest=$${rest#*:}; \
	  client=$${rest%%:*}; outdir=$${rest#*:}; \
	  if [ -n "$(SERVER)" ] && [ "$(SERVER)" != "$$name" ]; then continue; fi; \
	  out="$$ex/$$outdir"; \
	  if [ ! -f "$$spec" ]; then echo "==> skip $$name (spec not found: $$spec)"; continue; fi; \
	  echo "==> regenerate $$name : $$spec -> $$outdir (client=$$client)"; \
	  rm -rf "$$out"; \
	  ./bin/openapi generate -d "$$spec" -o "$$out" --client-name "$$client" --models-name Models; \
	done; \
	echo "==> done. examples wired to $$cur"

# Generate and compile bounded clients from the checked-in and external
# openapi_examples corpus. Output stays in a temporary directory.
example-corpus:
	OPENAPI_EXAMPLE="$(EXAMPLE)" ./scripts/verify_openapi_examples.sh

# Verify supported projects in the separately checked-out openapi_examples repo
# without modifying it. Excluded stale/artifact projects are reported with reasons.
PROJECT ?= all
example-projects:
	OPENAPI_EXAMPLE_PROJECT="$(PROJECT)" ./scripts/verify_openapi_example_projects.sh

# Regenerate the stale full Graph client into an ignored isolated target so
# unrelated work in ../openapi_examples is never overwritten.
example-full-graph: bin/openapi
	rm -rf ./temp/msgraph-full
	mkdir -p ./temp/msgraph-full
	./bin/openapi generate -d examples/msgraph/msgraph_v1_latest.json -o ./temp/msgraph-full --client-name MsGraph --models-name Models
	@echo "Full Microsoft Graph client generated in ./temp/msgraph-full"
