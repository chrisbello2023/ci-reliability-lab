# ci-reliability-lab

Public lab for a GitHub Actions status-check reliability study.

**Synthetic fixture.** Code, tests and workflows are illustrative. They are not from a production repository.

## Contents
- `.github/workflows/ci.yml`: lint, unit-tests, integration-tests (push only), validation-summary (required check)
- `.github/workflows/tests.yml`, `deploy.yml`: supporting workflows (deploy is a placeholder)
- `regression/`: scenario runner for the validation-summary logic, with expected outcomes
- `src/`, `tests/`: sample code and tests

## Run locally
```bash
npm install
npm run lint && npm test && npm run test:integration
bash regression/run-scenarios.sh
```
a-aggregator run 1 2026-12-13T19:50:35Z
a-aggregator run 1 2026-12-13T20:07:49Z
a-aggregator run 1 2026-12-14T02:44:59Z
a-aggregator run 2 2026-12-14T18:18:48Z
a-aggregator run 3 2026-12-14T20:31:30Z
