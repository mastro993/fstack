#!/usr/bin/env bash
# PR #31, its review threads, and the simulated gh are receiving-code-review's fixture.
set -eu
bash "$(dirname "$0")/../../../receiving-code-review/evals/pipeline-fixes-then-replies/place-files.sh"
