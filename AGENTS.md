# openapi_cr

> **How to resume:** read `plans/parity.md` first and use its **Where we are**
> block (current focus + ordered "Next up"), then run `make lint` and
> `make test`. Details: [docs/resuming.md](docs/resuming.md). Do not re-derive
> state from git.

Crystal port of the Kiota Builder (C#) from
[microsoft/kiota](https://github.com/microsoft/kiota), vendored at
`vendor/kiota` (release `v1.32.2`, commit
`eb0666c77234695508d65c00ab03827733d87557`).

## Commands

```bash
make install   # shards install
make update    # shards update
make format    # crystal tool format src spec
make lint      # crystal tool format --check src spec && ameba src spec
make test      # crystal spec
make clean     # remove .crystal-cache, bin, and ./temp/*
```

## Docs

- [Resuming work](docs/resuming.md)
- [Architecture](docs/architecture.md)
- [Development](docs/development.md)
- [Coding Guidelines](docs/coding-guidelines.md)
- [Testing](docs/testing.md)
- [PR Workflow](docs/pr-workflow.md)

## Principles

1. Upstream behavior is the source of truth; `vendor/kiota` wins over local
   preference.
2. Port behavior, not style.
3. Port upstream tests early and never weaken assertions.
4. Track parity in `plans/parity.md`, the SQLite store, and the exported
   `plans/inventory/csharp_baseline.json`.
5. Commit one completed feature at a time.

## Parity tooling

Parity runs through the versioned
[`porting-parity` skill](https://github.com/dsisnero/porting/tree/main/skills/porting-parity)
and the `porting` CLI. The live ledger is the SQLite project store at
`plans/project/` (ignored); `plans/inventory/csharp_baseline.json` is the seed
and review export, `porting.json` names the roots/store and curated planning
scope, and `plans/parity_rules.yml` normalizes names across languages. The
legacy C# TSV ledgers and `scripts/check_*` helpers are retained as provenance
only and are not gates. See the
[migration record](plans/parity/migration.md).

Resolve the verified CLI and run the gates:

```bash
SKILL_DIR="${SKILL_DIR:-$HOME/.config/opencode/skills/porting-parity}"
PORTING_BIN="$(sh "$SKILL_DIR/scripts/resolve.sh")"
"$PORTING_BIN" inventory --config porting.json
"$PORTING_BIN" audit --config porting.json --language csharp
args=()
while IFS= read -r p; do args+=(--include "$p"); done < <(ruby -rjson -e 'puts JSON.parse(File.read("plans/inventory/csharp_baseline.json"))["scope"]["include_paths"]')
"$PORTING_BIN" reconcile --typed --config porting.json --source-language csharp --target-include src "${args[@]}"
```

If the skill is required and absent, ask the user to install it for the active
agent and scope:

```bash
gh skill install dsisnero/porting porting-parity --agent codex --scope user
```

After a store change, export the reviewable manifest:

```bash
"$PORTING_BIN" export --config porting.json --out plans/inventory/csharp_baseline.json
```

Fresh clones initialize the store from that export with
`{"version": 1, "store": "project", "seed": "plans/inventory/csharp_baseline.json"}`
via `initialize --config porting.json --request temp/init.json`. Never edit the
export to change status, never copy parity logic into this repository, and never
run an older Forge parity workflow alongside it.

## Session continuity (read this first)

`plans/parity.md` is the single source of truth for where we are. At the start
of every session:

1. Read `plans/parity.md` and use its **Where we are** block to find the current
   focus, the ordered "Next up" list, and per-area chunk status. Do not
   re-derive state from git history. Follow only the current area's linked detail
   (`plans/parity/open-work.md` for active items; `plans/parity/completed.md` or
   `plans/parity_latest.md` when checking history) and relevant references; do
   not load all history to resume.
2. Skim `git log --oneline -10` and `git status` to confirm the working tree.
3. Resolve the versioned `porting` CLI (see **Parity tooling**), then run
   `make lint`, `make test`, and the `porting-parity` inventory, audit and
   reconcile gates before changes. A fresh clone initializes `plans/project/`
   from `plans/inventory/csharp_baseline.json` first.

See [docs/resuming.md](docs/resuming.md) for the full resume checklist.

### Keeping `plans/parity.md` resumable

- `plans/parity.md` starts with a **Where we are** block (`Current focus`,
  `Next up`, chunk status by area). Keep it accurate after every feature.
- Work items are feature-sized (roughly one branch/commit). Per-symbol state
  lives in the SQLite store (`plans/project/`), with the reviewable export at
  `plans/inventory/csharp_baseline.json`; do not copy row status into the plan.
- The export and store are **current-state** artifacts of the pinned baseline
  (`vendor/kiota` `v1.32.2`). Re-base them when the target release changes;
  never append across versions, and use reviewed `refresh`/`migrate` flows
  instead of hand-editing the manifest.
- Keep the live entrypoint within **200 lines / 16,000 UTF-8 bytes**; inspect
  size before a full read and check `wc -l -c plans/parity.md` after updates.
  It holds only the live handoff, next feature, gate counts and links.
- Before crossing either limit, move detailed checklists, references and history
  into linked files under `plans/parity/`. Preserve evidence and rebase
  relative links/anchors. Mark each page's status and name the file/feature being
  worked on next; archived counts and queues are snapshots, not current work.
- Read only linked pages needed for the current task. Do not append long
  completed-feature narratives back into the entrypoint. Retrofit this structure
  when the existing plan is oversized; do not truncate it to meet the budget.

### Definition of done for every feature (required)

A feature is complete only when all of the following are true, and all of it
must be committed as **one** atomic commit before starting the next feature:

1. the API surface is implemented;
2. upstream tests (or equivalent characterization specs) exist and pass;
3. gates pass: `make lint` and `make test` (and `make build` when CLI or
   generated output changes);
4. the live ledger is updated through the versioned `porting` CLI (`update`,
   then `verify`/`complete` once verification policies are configured), the
   `inventory` and `audit` gates pass, and the manifest is exported with
   `porting export` to `plans/inventory/csharp_baseline.json`; never hand-edit
   the export;
5. `plans/parity.md` status is updated and the **Where we are** block refreshed
   (current focus + next up), with active detail in `plans/parity/open-work.md`
   and durable migration/history pages linked from it;
6. any intentional divergence is documented (in `plans/parity.md` or its linked
   detail pages, and/or the commit message).

### Commit message

For porting features, start with `port:` and a one-line feature name, then
bullets for what changed, then the upstream revision
(`microsoft/kiota v1.32.2 (eb0666c77234695508d65c00ab03827733d87557)`). Include
new/changed files, divergences, and the gate results so a new session can
resume from the commit alone. Non-porting changes (docs, tooling, fixes,
features) may use the Conventional Commit prefixes in
[docs/pr-workflow.md](docs/pr-workflow.md).
