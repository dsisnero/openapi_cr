# Authentication Parity Plan

Source of truth: `vendor/kiota-abstractions-go` + `vendor/kiota-authentication-*`
Target: Crystal (`src/openapi/http/auth_provider.cr`, `src/openapi/http/oauth2_provider.cr`, `src/openapi/http/caching_access_token_provider.cr`)

## Crystal Idioms

| Kiota Pattern | Crystal Equivalent |
|---|---|
| `IAuthenticationProvider` | `AuthenticationProvider` (module) |
| `AccessTokenProvider` | `AccessTokenProvider` (module) |
| `AllowedHostsValidator` | `AllowedHostsValidator` (class) |
| `context.Context` | `spawn` + `Channel(T)` |
| OAuth2 client library | `HTTP::Client` (stdlib) |
| Token storage | `TokenStore` (JSON file) + `XdgTokenStore` (XDG paths) |
| Caching provider | `CachingAccessTokenProvider` (wraps AccessTokenProvider) |

## Priority Classification

- **P0**: Generated code references (must exist for compilation)
- **P1**: Important runtime infrastructure
- **P2**: Nice-to-have for completeness
- **P3**: Requires external dependency / Crystal-idiomatic replacement

---

## Phase 1: Core Auth Interfaces (P0)

| # | Kiota Type | Crystal | Status |
|---|---|---|---|
| 1 | `IAuthenticationProvider` (interface) | `AuthenticationProvider` (module) | [x] |
| 2 | `AccessTokenProvider` (interface) | `AccessTokenProvider` (module) | [x] |
| 3 | `AllowedHostsValidator` | `AllowedHostsValidator` (class) | [x] |
| 4 | `KeyLocation` (enum) | `KeyLocation` (enum) | [x] |

## Phase 2: Simple Providers (P0)

| # | Kiota Type | Crystal | Status |
|---|---|---|---|
| 5 | `AnonymousAuthenticationProvider` | `AnonymousAuthenticationProvider` | [x] |
| 6 | `ApiKeyAuthenticationProvider` | `ApiKeyAuthenticationProvider` (KeyLocation + AllowedHostsValidator) | [x] |
| 7 | `BaseBearerTokenAuthenticationProvider` | `BaseBearerTokenAuthenticationProvider` | [x] |
| 8 | `BearerTokenAccessTokenProvider` (static PAT) | `BearerTokenAccessTokenProvider` | [x] |

## Phase 3: OAuth2 (P1)

| # | Kiota Type | Crystal | Status |
|---|---|---|---|
| 9 | `OAuth2AuthenticationProvider` | `OAuth2AccessTokenProvider` (state machine) | [x] |
| 10 | Client Credentials flow | `grant_type=client_credentials` via HTTP::Client | [x] |
| 11 | Device Code flow | `fetch_device_code_token` + polling in OAuth2AccessTokenProvider | [x] |
| 12 | Token refresh / expiry handling | `expires_at` + auto-refresh in `get_authorization_token` | [x] |
| 13 | Scope parameter | Supported via `scope` param | [x] |
| 14 | Authorization Code flow | Needs OAuth2 callback server (HTTP server + redirect URI) | [ ] |

## Phase 4: Token Persistence & Caching (P1)

| # | Kiota Type | Crystal | Status |
|---|---|---|---|
| 15 | `TokenStorageService` | `TokenStore` (JSON file read/write) | [x] |
| 16 | `TempFolderCachingAccessTokenProvider` | `CachingAccessTokenProvider` (wraps AccessTokenProvider) | [x] |
| 17 | XDG base directory paths | `XdgTokenStore` (XDG_CONFIG_HOME) | [x] |
| 18 | Token TTL / expiry check | File modification time with 6-month TTL | [x] |

## Phase 5: Configuration & Environment (P1)

| # | Kiota Type | Crystal | Status |
|---|---|---|---|
| 19 | Environment variable token reading | `EnvAccessTokenProvider` (default: `MS_GRAPH_TOKEN`) | [x] |
| 20 | Token from config file / JSON | `TokenStore.load` | [x] |
| 21 | CLI --pat / --token flag support | `login github --pat TOKEN` | [x] |
| 22 | CLI logout (delete cached token) | `logout github` | [x] |

## Phase 6: Azure Identity (P3)

| # | Kiota Type | Crystal | Status |
|---|---|---|---|
| 23 | `AzureIdentityAuthenticationProvider` | Not ported (needs Azure SDK) | [ ] |
| 24 | Managed Identity | Not applicable for Crystal | intentional |
| 25 | Azure CLI credential | Not applicable for Crystal | intentional |

## Phase 7: Adapter Integration (P0)

| # | Feature | Crystal | Status |
|---|---|---|---|
| 26 | Adapter accepts `auth_provider` in constructor | `StdlibRequestAdapter.new(auth_provider: provider)` | [x] |
| 27 | Adapter calls `authenticate_request` before HTTP | `@auth_provider.try(&.authenticate_request(request_info))` | [x] |
| 28 | Claims challenge (CAE) support | `additional_auth_context["claims"]` | [x] |
| 29 | Allowed hosts validation | `AllowedHostsValidator` | [x] |

---

## Status Summary

| Phase | Items | Done | Remaining |
|---|---|---|---|
| 1. Core Auth Interfaces | 4 | 4 | 0 |
| 2. Simple Providers | 4 | 4 | 0 |
| 3. OAuth2 | 6 | 5 | 1 |
| 4. Token Persistence & Caching | 4 | 4 | 0 |
| 5. Configuration & Environment | 4 | 3 | 1 |
| 6. Azure Identity | 3 | 0 | 1 (2 intentional) |
| 7. Adapter Integration | 4 | 4 | 0 |
| **Total** | **29** | **24** | **2** (2 intentional) |

**25/29 ported, 2 intentional divergences, 1 remaining.**

## Remaining Items

| # | Item | Priority | Notes |
|---|---|---|---|
| 14 | Authorization Code flow | P1 | Needs HTTP callback server + redirect URI handling |

## Kiota CLI Commands (cf. `openapi login/logout`)

| Kiota | Our CLI |
|---|---|
| `kiota login` (device code) | `openapi login github --pat TOKEN` |
| `kiota logout` (delete cached) | `openapi logout github` |
| Kiota searches repos with auth | Our `search` command uses ApisGuru (no auth needed) |
| Kiota downloads with auth | Our `download` supports URL or ApisGuru key (no auth needed) |

Last updated: 2026-06-22
