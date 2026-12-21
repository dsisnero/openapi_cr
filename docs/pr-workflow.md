# PR Workflow

## Before Submitting

- [ ] `make test` passes
- [ ] `make format` passes (no formatting changes)
- [ ] `make lint` passes (no ameba violations)
- [ ] `make examples` regenerates example clients successfully
- [ ] Examples pass: `make example-projects` and `make example-corpus`
- [ ] Documentation updated if needed (README, CHANGELOG, docs/*)
- [ ] Generated-client examples demonstrate the public API rather than generated implementation class names

## Commit Messages

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
feat(scope): description
fix(scope): description
chore: description
docs: description
refactor(scope): description
test(scope): description
```

Examples:
- `feat(codegen): add paging support for collection responses`
- `fix(serde): skip empty arrays in to_json`
- `docs: update architecture overview`

## Review Checklist

- [ ] Behavior matches upstream kiota semantics
- [ ] TDD: spec was RED before fix, GREEN after
- [ ] No regressions in existing specs
- [ ] Generated code compiles and runs correctly
- [ ] No hardcoded paths or secrets in code
