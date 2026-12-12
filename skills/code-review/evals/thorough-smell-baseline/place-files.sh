#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
shared="$here/../../../../eval-shared"
cp -R "$here/files/." .
cp -R "$shared/code-review/lib.sh" lib.sh
bash ./setup-fixture.sh
