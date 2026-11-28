#!/usr/bin/env bash
# Parent #40 and its sub-issues come from epic-runs-first-batch-only; the app and the simulated gh from
# feature-design's and implement-issue's fixtures.
set -eu
here="$(dirname "$0")"
cp -R "$here/../../../feature-design/evals/challenges-idea-before-interview/files/." .
cp -R "$here/../../../implement-issue/evals/clear-issue-built-test-first/files/bin" .
cp -R "$here/../epic-runs-first-batch-only/files/." .
git init -q --bare remote/readwell.git
git -C readwell init -q -b main
git -C readwell remote add origin https://github.com/millbrook/readwell.git
git -C readwell config url."$PWD/remote/readwell.git".insteadOf https://github.com/millbrook/readwell.git
git -C readwell add -A
git -C readwell -c user.name=fixture -c user.email=fixture@example.org commit -qm "Readwell"
git -C readwell push -q -u origin main
