#!/usr/bin/env bash
set -euo pipefail
echo "lint=$LINT unit=$UNIT integration=$INTEGRATION event=$EVENT"
[ "$LINT" = "success" ] || { echo "lint must succeed"; exit 1; }
[ "$UNIT" = "success" ] || { echo "unit-tests must succeed"; exit 1; }
case "$INTEGRATION" in
  success) ;;
  skipped) [ "$EVENT" = "pull_request" ] || { echo "integration skipped outside pull_request"; exit 1; } ;;
  *) echo "integration must succeed or be skipped on pull_request"; exit 1 ;;
esac
echo "validation passed"
