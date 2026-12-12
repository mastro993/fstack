#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
shared="$here/../../../../eval-shared"
cp -R "$here/files/." .
mkdir -p bin
cp -R "$shared/resolve-merge-conflicts/gh" bin/gh
cp -R "$shared/build-lib.sh" lib.sh
bash ./build.sh
rm build.sh lib.sh
