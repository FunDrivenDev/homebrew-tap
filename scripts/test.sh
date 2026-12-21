#!/usr/bin/env bash
# Usage: test.sh <scope>. Runs the tests of the scripts in scope: the CI change classifier's and
# check-mise.sh's.
set -euo pipefail

if [[ -n "$(scripts/files.sh "$1" '^scripts/ci-changes')" ]]; then scripts/ci-changes.test.sh; fi
if [[ -n "$(scripts/files.sh "$1" '^scripts/check-mise')" ]]; then scripts/check-mise.test.sh; fi
