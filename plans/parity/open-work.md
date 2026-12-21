# Open Parity Work

Status: active vendor-refresh follow-up as of 2026-12-21. Completed history and
evidence live in [completed.md](completed.md), the completed legacy-ledger
migration lives in [migration.md](migration.md), the completed
example-repository gate lives in [example-projects.md](example-projects.md), the
completed legacy full Graph migration lives in
[legacy-msgraph.md](legacy-msgraph.md), the completed Feature 33 residual specs
live in [reachability.md](reachability.md), and the closed Feature 6 deferral
decision lives in [deferred-cli.md](deferred-cli.md).

The vendor baseline was refreshed from Kiota `v1.32.2` to `v1.40.0`; details
and refresh artifacts are in [vendor-v1.40.0.md](vendor-v1.40.0.md). The first
v1.40 builder fixes and webhook model generation are ported with specs under
`spec/extensions/kiota_builder_v1_40_spec.cr`.

## Next up

1. Finish the remaining v1.40 builder batch items from the
   [`stale-completion.json`](../generated/parity/csharp/refresh-v1.32.2-v1.40.0/stale-completion.json)
   queue: `AddRequestBuilderMethodParameters` multipart default-encoding
   selection and `CreateModelDeclarations` dynamicRef/2020-12 binding behavior.
   The other five stale methods have v1.40 fixes ported and covered
   by `spec/extensions/kiota_builder_v1_40_spec.cr` /
   `spec/extensions/schema_extensions_spec.cr`; verification policies are not
   configured yet (`missing_policies: 7`), so configure completion policies and
   issue receipts before closing the last two/clearing stale rows.
2. Review the 31 changed `missing` declarations and 52 newly added
   declarations from the `v1.32.2 → v1.40.0` baseline diff as the next
   feature-sized porting batches.
3. Reopen the deferred `rpc`/`client` CLI surface only if that
   workspace/tooling integration becomes explicitly required.
