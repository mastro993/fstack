#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
shared="$here/../../../../eval-shared"
cp -R "$here/files/." .
cp -R "$shared/build-lib.sh" lib.sh
bash ./build.sh
rm build.sh lib.sh
