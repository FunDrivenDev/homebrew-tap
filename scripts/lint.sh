#!/usr/bin/env bash
# shellcheck disable=SC2086 # one argument per file: the tap's paths hold no space
# Usage: lint.sh <scope> [family]. Lints the files in scope, by family: shell (shellcheck),
# actions (actionlint, which also shellchecks the run: blocks) and casks (brew style, then
# brew audit, scripts/casks.sh) and mise (just-helpers check-mise, fundrivenOS rules/ci/mise.md). No
# family runs all four.
set -euo pipefail

scope=$1
family=${2:-}
case "$family" in
    "" | shell | actions | casks | mise) ;;
    *) echo "unknown family $family: shell, actions, casks or mise" >&2; exit 2 ;;
esac
want() { [[ -z "$family" || "$family" == "$1" ]]; }

if want shell; then
    files=$(just-helpers files "$scope" '^(scripts|tests)/.*\.sh$')
    [[ -z "$files" ]] || shellcheck $files
fi

if want actions; then
    files=$(just-helpers files "$scope" '^\.github/workflows/.*\.ya?ml$')
    [[ -z "$files" ]] || actionlint $files
fi

if want casks; then
    files=$(just-helpers files "$scope" '^(Casks|Formula)/[^/]+\.rb$')
    [[ -z "$files" ]] || scripts/casks.sh check $files
fi

# The mise setup installs the same tools on every machine.
if want mise; then
    files=$(just-helpers files "$scope" '^(\.?mise(\.runtime)?\.(toml|lock)|\.miserc\.toml|\.mise/locks/.*|Justfile|hk\.pkl|\.github/workflows/.*|scripts/.*\.sh)$')
    [[ -z "$files" ]] || just-helpers check-mise
fi
