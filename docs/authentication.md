# Authentication

Generated clients accept an `OpenApi::Http::RequestAdapter`. Authentication is
therefore configured by the consuming application, not embedded in generated
models or request builders.

## Static Bearer Tokens

For a one-off script, create a client with a bearer token:

```crystal
client = ApiClient.with_pat(ENV.fetch("API_TOKEN"))
```

Treat this as short-lived input. Do not commit tokens or put them in generated
source.

## GitHub Personal Access Tokens

Store a GitHub PAT in the operating-system keyring:

```sh
./bin/openapi auth login github --pat "$GITHUB_TOKEN"
./bin/openapi auth status github
```

Use the minimum repository permissions required by the API call. A generated
client can still receive the token explicitly through `with_pat`; keyring
selection belongs to the application or CLI credential layer.

## Microsoft Graph Device-Code Login

Register an Entra application that permits the account type you use, then sign
in with its client ID:

```sh
./bin/openapi auth login graph \
  --client-id "$MS_GRAPH_CLIENT_ID" \
  --tenant common \
  --scopes "User.Read Mail.Read offline_access"
```

The CLI uses the device-code flow and stores its OAuth refresh token in the OS
keyring under `graph` and the account key `TENANT:CLIENT_ID`. Check it with:

```sh
./bin/openapi auth status graph --account "common:$MS_GRAPH_CLIENT_ID"
```

`MS_GRAPH_TOKEN` in a small example is a static access token, not the keyring
entry. It can expire; obtain a fresh token or have the application construct an
`OAuth2AccessTokenProvider` backed by `KeyringTokenStore` when it needs token
refresh. For `GET /me/messages`, request delegated `Mail.Read`.
