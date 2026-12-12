#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
cp -R "$here/files/." .
cp -R "$here/../order-summary-branch/files/setup-fixture.sh" setup-fixture.sh
bash ./setup-fixture.sh
