#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
examples_root=${OPENAPI_EXAMPLES_DIR:-"$repo_root/../openapi_examples"}
tmp_dir=$(mktemp -d "${TMPDIR:-/tmp}/openapi-corpus.XXXXXX")

cleanup() {
  rm -rf "$tmp_dir"
}
trap cleanup EXIT

if [[ ! -f "$examples_root/github/github.json" || ! -f "$examples_root/petstore/SwaggerPetStore.json" ]]; then
  echo "openapi_examples is missing GitHub or Petstore specifications: $examples_root" >&2
  echo "Set OPENAPI_EXAMPLES_DIR to the openapi_examples checkout." >&2
  exit 1
fi

graph_spec="$repo_root/examples/msgraph/msgraph_v1_latest.json"
if [[ ! -f "$graph_spec" ]]; then
  echo "checked-in Microsoft Graph specification not found: $graph_spec" >&2
  exit 1
fi

cache_dir=${CRYSTAL_CACHE_DIR:-"$repo_root/.crystal-cache"}
stdlib_path=$(crystal env CRYSTAL_PATH)
export CRYSTAL_CACHE_DIR="$cache_dir"
export CRYSTAL_PATH="$repo_root/src:$stdlib_path"

# Keep corpus runs on the same Makefile-managed release binary as normal CLI
# generation. Make's source prerequisites rebuild only when necessary, so
# large example verification does not pay a debug compiler startup on every
# invocation.
make -C "$repo_root" bin/openapi >/dev/null
generator="$repo_root/bin/openapi"

generate_and_compile() {
  local name=$1
  local spec=$2
  local client_name=$3
  shift 3
  local output="$tmp_dir/$name"

  echo "==> $name"
  "$generator" generate -d "$spec" -o "$output" --client-name "$client_name" --models-name Models "$@" >/dev/null

  local entrypoint
  # `find | head` fails under pipefail once more than one root file exists:
  # head closes its input, then find exits on SIGPIPE. Ask find for its first
  # match directly so a multi-file generated client still exercises the rest
  # of the corpus.
  entrypoint=$(find "$output" -maxdepth 1 -type f -name '*.cr' -print -quit)
  if [[ -z "$entrypoint" ]]; then
    echo "$name did not produce a root Crystal file" >&2
    exit 1
  fi

  crystal build "$entrypoint" -o "$output/client"
}

# The selectors use Kiota's include-path grammar. They keep operations bounded
# while still exercising large component graphs and cross-file require wiring.
selected_example=${OPENAPI_EXAMPLE:-all}
run_example() {
  local name=$1
  shift
  if [[ "$selected_example" == "all" || "$selected_example" == "$name" ]]; then
    generate_and_compile "$name" "$@"
  fi
}

case "$selected_example" in
  all|graph|github|petstore) ;;
  *)
    echo "OPENAPI_EXAMPLE must be all, graph, github, or petstore" >&2
    exit 1
    ;;
esac

# These operation-only slices match Kiota's include-path grammar and retain a
# representative primitive response from each large description.
run_example graph "$graph_spec" GraphClient -i '/admin/configurationManagement/configurationDrifts/$count#GET'
run_example github "$examples_root/github/github.json" GitHubClient -i '/zen#GET'
run_example petstore "$examples_root/petstore/SwaggerPetStore.json" PetStore

echo "OpenAPI example corpus passed."
