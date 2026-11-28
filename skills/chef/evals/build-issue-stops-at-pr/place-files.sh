#!/usr/bin/env bash
# Issue #14 and the simulated gh are implement-issue's fixture.
set -eu
bash "$(dirname "$0")/../../../implement-issue/evals/clear-issue-built-test-first/place-files.sh"
