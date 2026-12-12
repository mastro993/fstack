#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
cp -R "$here/files/." .
mkdir -p bin
cp -R "$here/../retry-cap-traced-past-refactor/files/bin/gh" bin/gh
cp -R "$here/../retry-cap-traced-past-refactor/files/lib.sh" lib.sh
bash ./build.sh
rm build.sh lib.sh
