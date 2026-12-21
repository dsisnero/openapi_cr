# Resuming Work

This is the first thing to read in a new session. It takes a few minutes to get
back to a known-good state.

## 1. Read where we are

- `plans/parity.md` — start at the **Where we are** block. It names the current
  focus, the ordered "Next up" list, per-area chunk status, and any scoping
  notes or gotchas, plus the last commit and current gate results. Do not
  re-derive state from git history. Inspect its size before a full read, then
  follow only the current area checklist and references relevant to this task:

  - `plans/parity/open-work.md` — live checklists for open items.
  - `plans/parity/migration.md` — legacy TSV → `porting-parity` migration
    record (reports, hashes, gates, explained unmapped rows).
  - `plans/parity/completed.md` — archived completed features and evidence.
  - `plans/parity_latest.md` — earlier detailed checklist (archived).
- **Live ledger:** the SQLite project store at `plans/project/` (ignored),
  seeded/reviewed by `plans/inventory/csharp_baseline.json` and configured by
  `porting.json` with `plans/parity_rules.yml`. The legacy TSV ledgers under
  `plans/inventory/` and `scripts/check_*` helpers are retained as provenance
  only; do not treat them as gates or hand-edit the exported manifest. Read the
  ledger through the versioned CLI:

  ```bash
  SKILL_DIR="${SKILL_DIR:-$HOME/.config/opencode/skills/porting-parity}"
  PORTING_BIN="$(sh "$SKILL_DIR/scripts/resolve.sh")"
  "$PORTING_BIN" inventory --config porting.json
  ```

## 2. Confirm the working tree

```bash
git log --oneline -10
git status
```

The last commit should be the previous feature (`port: ...`) or an intentional
docs/tooling commit, committed atomically. If the tree is dirty, finish or stash
before starting.

## 3. Confirm a clean baseline

A fresh clone with no `plans/project/` initializes the store from the committed
export before running parity gates:

```bash
SKILL_DIR="${SKILL_DIR:-$HOME/.config/opencode/skills/porting-parity}"
PORTING_BIN="$(sh "$SKILL_DIR/scripts/resolve.sh")"
printf '%s\n' '{"version": 1, "store": "project", "seed": "plans/inventory/csharp_baseline.json", "completion": true, "reviewed_migration": true}' > temp/init.json
"$PORTING_BIN" initialize --config porting.json --request temp/init.json
```

Then confirm the baseline:

```bash
make format    # formats src and spec; check the diff afterward
make lint
make test
"$PORTING_BIN" inventory --config porting.json
"$PORTING_BIN" audit --config porting.json --language csharp
args=()
while IFS= read -r p; do args+=(--include "$p"); done < <(ruby -rjson -e 'puts JSON.parse(File.read("plans/inventory/csharp_baseline.json"))["scope"]["include_paths"]')
"$PORTING_BIN" reconcile --typed --config porting.json --source-language csharp --target-include src "${args[@]}"
```

`make lint` includes the format check and Ameba; tests must pass before
changing anything. Check the **Where we are** block for the last recorded gate
results and update it when you rerun them. The parity gates must call the
versioned `porting` CLI against `porting.json`; never replace them with copied
scripts. After any ledger change, export the reviewable manifest:

```bash
"$PORTING_BIN" export --config porting.json --out plans/inventory/csharp_baseline.json
```

## 4. Pick the next feature

Take the first unchecked item in the **Next up** list of `plans/parity.md`
(active detail in `plans/parity/open-work.md`). For each feature:

1. Read the upstream source under `vendor/kiota` and the nearest upstream
   tests.
2. Port the tests first (red → green); never weaken assertions.
3. Satisfy the **Definition of done** in `AGENTS.md` (API, tests, gates,
   ledger updates/export, `plans/parity.md` status + **Where we are** refresh,
   divergences).
4. Commit atomically with the `port: ...` message format from `AGENTS.md`, or
   the Conventional Commit prefix for non-porting changes.

## If the plan is split

Keep `plans/parity.md` within **200 lines / 16,000 UTF-8 bytes**. It holds only
the live handoff, next feature, gate counts and links; check with
`wc -l -c plans/parity.md` after updates. Before either limit is crossed, move
detailed checklists, references and feature history into linked pages under
`plans/parity/`, preserving evidence and updating relative links/anchors. Mark
each page's status and identify the file/feature being worked on next.
Historical counts and next steps must be labeled archived snapshots.

Read only the linked pages needed for the current feature; do not read every
archive at resume time or append long completed-feature narratives back to the
entrypoint. Retrofit this layout when an existing plan is oversized rather than
deleting its history. Check the budget with `wc -l -c plans/parity.md`.

## Environment notes (optional)

This checkout can carry macOS AppleDouble `._*` sidecars (for example under
`plans/inventory/`). They are ignored by `.gitignore`; an `._foo_spec.cr`
sidecar can break test discovery, so remove stray sidecars before `format`/
`lint`/`test`. If a git pack operation prints
`non-monotonic index .../._pack-*.idx`, delete the sidecars with
`find .git -name '._*' -delete`.
