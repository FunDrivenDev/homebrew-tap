#!/usr/bin/env bash
# Usage: test.sh <scope>. Runs the tests of the scripts in scope: the CI change classifier's
# (scripts/ci-changes.test.sh) and check-mise.sh's (tests/check-mise.sh).
set -euo pipefail

if [[ -n "$(scripts/files.sh "$1" '^scripts/ci-changes')" ]]; then scripts/ci-changes.test.sh; fi
if [[ -n "$(scripts/files.sh "$1" '^(scripts|tests)/check-mise\.sh$')" ]]; then tests/check-mise.sh; fi
