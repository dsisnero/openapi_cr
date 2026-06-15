.PHONY: install update format lint test build clean clean-temp generate compare

install:
	shards install

update:
	shards update

format:
	crystal tool format src spec

lint:
	crystal tool format --check src spec
	ameba src spec

test:
	crystal spec

build:
	shards build

clean:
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
	crystal build src/cli.cr -o bin/openapi 2>/dev/null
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
