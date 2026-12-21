#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
examples_root=${OPENAPI_EXAMPLES_DIR:-"$repo_root/../openapi_examples"}
selection=${OPENAPI_EXAMPLE_PROJECT:-all}
tmp_dir=$(mktemp -d "${TMPDIR:-/tmp}/openapi-example-projects.XXXXXX")

cleanup() {
  rm -rf "$tmp_dir"
}
trap cleanup EXIT

if [[ ! -d "$examples_root" ]]; then
  echo "openapi_examples checkout not found: $examples_root" >&2
  echo "Set OPENAPI_EXAMPLES_DIR to the openapi_examples checkout." >&2
  exit 1
fi

export CRYSTAL_CACHE_DIR=${CRYSTAL_CACHE_DIR:-"$repo_root/.crystal-cache"}
mkdir -p "$CRYSTAL_CACHE_DIR"
stdlib_path=$(crystal env CRYSTAL_PATH)
# Prefer the current openapi checkout over any stale lib/openapi symlink.
export CRYSTAL_PATH="$repo_root/src:$repo_root/lib:$examples_root/lib:$stdlib_path"

supported_projects=(azure github petstore msgraph msgraph_photo msgraph_messages union petunion)
case "$selection" in
  all|azure|github|petstore|msgraph|msgraph_photo|msgraph_messages|union|petunion) ;;
  *)
    echo "OPENAPI_EXAMPLE_PROJECT must be all, azure, github, petstore, msgraph, msgraph_photo, msgraph_messages, union, or petunion" >&2
    exit 1
    ;;
esac

run_project() {
  [[ "$selection" == "all" || "$selection" == "$1" ]]
}

require_path() {
  local path="$1"
  if [[ ! -e "$examples_root/$path" ]]; then
    echo "Missing expected example project path: $examples_root/$path" >&2
    exit 1
  fi
}

if run_project azure; then
  echo "==> azure (manually maintained)"
  require_path azure/spec
  require_path azure/src/main.cr
  (cd "$examples_root" && crystal spec azure/spec)
  (cd "$examples_root" && crystal build azure/src/main.cr -o "$tmp_dir/azure")
fi

if run_project github; then
  echo "==> github (generated-current)"
  require_path github/src/git_hub.cr
  require_path github/examples/github_example.cr
  require_path github/examples/gh_auth.cr
  require_path github/spec
  (cd "$examples_root" && crystal build github/src/git_hub.cr -o "$tmp_dir/github_client")
  (cd "$examples_root" && crystal build github/examples/github_example.cr -o "$tmp_dir/github_example")
  (cd "$examples_root" && crystal build github/examples/gh_auth.cr -o "$tmp_dir/gh_auth")
  (cd "$examples_root" && crystal spec github/spec)
fi

if run_project petstore; then
  echo "==> petstore (generated-current)"
  require_path petstore/src/pet_store.cr
  (cd "$examples_root" && crystal build petstore/src/pet_store.cr -o "$tmp_dir/petstore")
fi

if run_project msgraph; then
  echo "==> msgraph (generated-current full Graph, require/name migrated)"
  require_path msgraph/src/ms_graph.cr
  (cd "$examples_root" && crystal build msgraph/src/ms_graph.cr -o "$tmp_dir/msgraph")
fi

if run_project msgraph_photo; then
  echo "==> msgraph_photo (generated-current bounded)"
  require_path msgraph_photo/src/main.cr
  (cd "$examples_root" && crystal build msgraph_photo/src/main.cr -o "$tmp_dir/msgraph_photo")
fi

if run_project msgraph_messages; then
  echo "==> msgraph_messages (generated-current bounded)"
  require_path msgraph_messages/shard.yml
  require_path msgraph_messages/src/main.cr
  (
    cd "$examples_root/msgraph_messages"
    CRYSTAL_PATH="$repo_root/src:$repo_root/lib:$PWD/lib:$stdlib_path" \
      crystal build src/main.cr -o "$tmp_dir/msgraph_messages"
  )
fi

if run_project union; then
  echo "==> union (generated-current union fixtures)"
  require_path test_union_client.cr
  require_path src/union/ApiClient/api_client.cr
  require_path src/union_client/UnionClient/union_client.cr
  (cd "$examples_root" && crystal build test_union_client.cr -o "$tmp_dir/union_test")
  "$tmp_dir/union_test"
  (cd "$examples_root" && crystal build src/union/ApiClient/api_client.cr -o "$tmp_dir/union_api_client")
  (cd "$examples_root" && crystal build src/union_client/UnionClient/union_client.cr -o "$tmp_dir/union_client")
fi

if run_project petunion; then
  echo "==> petunion (generated-current union fixtures)"
  require_path test_petstore_union.cr
  require_path src/petunion/PetStoreClient/pet_store_client.cr
  (cd "$examples_root" && crystal build test_petstore_union.cr -o "$tmp_dir/petunion_test")
  "$tmp_dir/petunion_test"
fi

echo "==> excluded projects"
echo "  openapi_examples root target src/openapi_examples.cr (stale legacy full-Graph entrypoint tied to duplicate src/msgraph path; use msgraph/ or bounded msgraph_photo/msgraph_messages)"
echo "  compiled artifacts cleanup_contacts, create_contacts, openapi_examples, msgraph_query_params, query_params_example, pet_store, git_hub_client, gh_auth, bin/* (no source project entrypoint)"
echo "  helper scripts and spec inputs fix_requires.cr, fix_inherit.sh, *.json (not example projects)"

echo "OpenAPI example projects passed."
