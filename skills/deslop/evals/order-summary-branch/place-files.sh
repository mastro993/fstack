#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
shared="$here/../../../../eval-shared"
cp -R "$here/files/." .
cp -R "$shared/deslop/setup-fixture.sh" setup-fixture.sh
bash ./setup-fixture.sh
