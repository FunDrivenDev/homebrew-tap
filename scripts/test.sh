#!/usr/bin/env bash
# Usage: test.sh <scope>. Runs the tests of the scripts in scope: the CI change classifier's
# (scripts/ci-changes.test.sh).
set -euo pipefail

classifier=$(just-helpers files "$1" '^scripts/ci-changes')
[[ -z "$classifier" ]] || scripts/ci-changes.test.sh
