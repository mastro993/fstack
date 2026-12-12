#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
shared="$here/../../../../eval-shared"
cp -R "$here/files/." .
mkdir -p bin fixture
cp -R "$shared/pr-babysit/gh" bin/gh
cp -R "$shared/pr-babysit/base" fixture/base
cp -R "$shared/pr-babysit/pr-numbering" fixture/pr
cp -R "$shared/pr-babysit/setup-fixture.sh" setup-fixture.sh
bash ./setup-fixture.sh
