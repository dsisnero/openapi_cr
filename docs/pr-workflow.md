# PR Workflow

## Before Submitting

- [ ] `make test` passes (699 specs, 0 failures)
- [ ] `make format` passes (no formatting changes)
- [ ] `make lint` passes (no ameba violations)
- [ ] `make examples` regenerates example clients successfully
- [ ] Example clients compile: `crystal build examples/*.cr`
- [ ] Documentation updated if needed (README, CHANGELOG, docs/*)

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
