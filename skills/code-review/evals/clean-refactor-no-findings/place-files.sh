#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
cp -R "$here/files/." .
cp -R "$here/../pr-spec-and-rules/files/lib.sh" lib.sh
bash ./setup-fixture.sh
