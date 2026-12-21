# CLI Parity Plan

Upstream: kiota CLI (microsoft/kiota)
Target: openapi CLI (Crystal)

---

## Commands

| Command | kiota behavior | openapi_cr | Notes |
|---|---|---|---|
| `generate` | Generate API client from OpenAPI | [x] | `-d`, `-o`, `-c`, `--models-name`, `--co`, `-i`, `-e`, `--backing-store` |
| `show` | Display API tree structure | [x] | `-d`, `--max-depth`, `-i`, `-e` |
| `search` | Search registries for OpenAPI descriptions | [x] | Searches ApisGuru API, 24h cache |
| `download` | Download OpenAPI description | [x] | URL or ApisGuru key, preferred version, CDN URL |
| `info` | Language support + dependency info | [x] | `--json` flag |
| `login` | Authenticate to registries | [x] | `github --pat TOKEN` |
| `logout` | Log out of registries | [x] | `github` subcommand |
| `update` | Update clients using lock files | [ ] | `-o`, `--co`; needs lock file support |
| `rpc` | JSON-RPC server mode | won't port | Experimental feature; see `plans/parity/deferred-cli.md` |
| `client` | Manage Kiota config | won't port | Kiota workspace-specific; deferred until required (see `plans/parity/deferred-cli.md`) |

## `generate` Options

| Option | kiota | openapi_cr |
|---|---|---|
| `--openapi`, `-d` | Path/URI to OpenAPI | [x] |
| `--output`, `-o` | Output directory | [x] |
| `--class-name`, `-c` | Client class name | [x] |
| `--models-name` | Models namespace name | [x] |
| `--clean-output`, `--co` | Clean output first | [x] |
| `--include-path`, `-i` | Include paths (glob) | [x] |
| `--exclude-path`, `-e` | Exclude paths (glob) | [x] |
| `--backing-store` | Enable backing store | [x] |
| `--language`, `-l` | Target language | N/A (Crystal only) |
| `--type-access-modifier` | Type access modifier | [ ] |
| `--exclude-backward-compatible` | Exclude backward compat | [ ] |
| `--structured-mime-types` | MIME type priorities | [ ] |
| `--disable-validation-rules` | Validation rules to skip | [ ] |
| `--manifest` | API manifest file | [ ] |

## Status

| Feature | Status |
|---|---|
| `generate` | [x] |
| `show` | [x] |
| `search` | [x] |
| `download` | [x] |
| `info` | [x] |
| `login` | [x] |
| `logout` | [x] |
| `update` | [ ] needs lock files |
| `rpc` | won't port |
| `client` | won't port |

Last updated: 2026-06-22
