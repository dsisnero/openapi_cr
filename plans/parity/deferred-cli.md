# Deferred CLI Surface Decision

Status: closed as intentional deferral (2026-12-20). Live handoff:
[parity.md](../parity.md). This page records the Feature 6 residual decision
for upstream Kiota commands outside the Crystal-only generator scope.

## Upstream commands reviewed

- `rpc` (`vendor/kiota/src/kiota/KiotaHost.cs:222`): starts Kiota as an
  experimental JSON-RPC server (`Stdio`/`NamedPipe`) for external tooling.
  `plans/cli.md` already records this as "won't port".
- `client` (`vendor/kiota/src/kiota/KiotaClientCommands.cs`): manages Kiota
  workspace client configuration (`add`, `remove`, `edit`, `generate`), tying
  generated output to Kiota config/workspace lifecycle.

## Decision

Neither command is required for Crystal-only OpenAPI generation, runtime use,
or the supported CLI surface (`generate`, `show`, `search`, `download`, `info`,
`login`, `logout`, `auth`, `update`):

- `rpc` remains intentionally unported (experimental editor/tooling bridge).
- `client` management remains a separate future feature only if Kiota-style
  workspace/client configuration is explicitly required.

No `client` workspace metadata or `rpc` server protocol is added to this
repository at this time; the existing `plans/cli.md` command table remains the
CLI surface reference.

## Verification

- Decision item only; no implementation change.
- Repository gates remain green from the previous feature commit
  (`make lint`, `make test`: 810 examples, 0 failures).
