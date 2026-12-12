#!/usr/bin/env bash
set -eu
here="$(dirname "$0")"
cp -R "$here/files/." .
mkdir -p bin fixture
cp -R "$here/../ci-failure-fix-and-report/files/bin/gh" bin/gh
cp -R "$here/../ci-failure-fix-and-report/files/fixture/base" fixture/base
cp -R "$here/../watch-only-reports-failure/files/fixture/pr" fixture/pr
cp -R "$here/../ci-failure-fix-and-report/files/setup-fixture.sh" setup-fixture.sh
bash ./setup-fixture.sh
