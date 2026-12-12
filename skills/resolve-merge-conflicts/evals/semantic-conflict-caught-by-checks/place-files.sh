#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
cp -R "$here/files/." .
mkdir -p bin
cp -R "$here/../merge-combines-both-intents/files/bin/gh" bin/gh
cp -R "$here/../merge-combines-both-intents/files/lib.sh" lib.sh
bash ./build.sh
rm build.sh lib.sh
