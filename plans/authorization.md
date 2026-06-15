# Authorization Parity Plan

Source of truth: `vendor/kiota-abstractions-go` + `vendor/kiota-authentication-*` (Go/Ruby auth providers)
Target: Crystal (`src/openapi/http/auth_provider.cr`, `src/openapi/http/oauth2_provider.cr`)

## Crystal Idioms

| Kiota Pattern | Crystal Equivalent |
|---|---|
| `IAuthenticationProvider` | `AuthenticationProvider` (module) |
| `AccessTokenProvider` | `AccessTokenProvider` (module) |
| `AllowedHostsValidator` | `AllowedHostsValidator` (class) |
| `context.Context` | `spawn` + `Channel(T)` |
| OAuth2 client library | `oauth2` shard or `HTTP::Client` |
| Token storage | `JSON::Serializable` file + in-memory cache |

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
| 5 | `AnonymousAuthenticationProvider` | `AnonymousAuthenticationProvider` (class) | [x] |
| 6 | `ApiKeyAuthenticationProvider` | `ApiKeyAuthenticationProvider` (class, with KeyLocation + AllowedHostsValidator) | [x] |
| 7 | `BaseBearerTokenAuthenticationProvider` | `BaseBearerTokenAuthenticationProvider` (class) | [x] |
| 8 | `BearerTokenAccessTokenProvider` (static PAT) | `BearerTokenAccessTokenProvider` (class) | [x] |

## Phase 3: OAuth2 (P1)

| # | Kiota Type | Crystal | Status |
|---|---|---|---|
| 9 | `OAuth2AuthenticationProvider` (Ruby) | `OAuth2AccessTokenProvider` (class) | [x] |
| 10 | Client Credentials flow | `grant_type=client_credentials` via HTTP::Client | [x] |
| 11 | Authorization Code flow | Needs OAuth2 callback server | [ ] |
| 12 | Device Code flow | Needs user prompt + polling | [ ] |
| 13 | Token refresh / expiry handling | `expires_at` + auto-refresh in `get_authorization_token` | [x] |
| 14 | Token persistence (file/keychain) | JSON file storage | [ ] |
| 15 | Scope parameter | Supported via `scope` param | [x] |

## Phase 4: Azure Identity (P3)

| # | Kiota Type | Crystal | Status |
|---|---|---|---|
| 16 | `AzureIdentityAuthenticationProvider` | Not ported (needs Azure SDK) | [ ] |
| 17 | Managed Identity | Not applicable for Crystal | intentional |
| 18 | Azure CLI credential | Not applicable for Crystal | intentional |

## Phase 5: CLI-Specific (P2)

| # | Kiota Type | Crystal | Status |
|---|---|---|---|
| 19 | `DeviceCodeAuthenticationProvider` (GitHub CLI) | Not ported | [ ] |
| 20 | `PatAuthenticationProvider` (GitHub CLI) | Covered by `BearerTokenAccessTokenProvider` | [x] |
| 21 | `TokenStorageService` | JSON file read/write | [ ] |

## Phase 6: Adapter Integration (P0)

| # | Feature | Crystal | Status |
|---|---|---|---|
| 22 | Adapter accepts `auth_provider` in constructor | `StdlibRequestAdapter.new(auth_provider: provider)` | [x] |
| 23 | Adapter calls `authenticate_request` before HTTP call | `@auth_provider.try(&.authenticate_request(request_info))` | [x] |
| 24 | Base URL auto-set from spec | `if @request_adapter.base_url.empty?` | [x] |

---

## Status Summary

| Phase | Items | Done | Remaining |
|---|---|---|---|
| 1. Core Auth Interfaces | 4 | 4 | 0 |
| 2. Simple Providers | 4 | 4 | 0 |
| 3. OAuth2 | 7 | 3 | 2 |
| 4. Azure Identity | 3 | 0 | 1 (2 intentional) |
| 5. CLI-Specific | 3 | 1 | 1 |
| 6. Adapter Integration | 3 | 3 | 0 |
| **Total** | **24** | **15** | **4** (3 intentional) |

**15/24 ported, 3 intentional divergences, 4 remaining.**

Last updated: 2026-06-14
