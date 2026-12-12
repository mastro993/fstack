#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
cp -R "$here/files/." .
cp -R "$here/../serial-webhooks-why/files/lib.sh" lib.sh
bash ./build.sh
rm build.sh lib.sh
