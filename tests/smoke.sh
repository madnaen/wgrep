#!/usr/bin/env sh
set -eu
make -s build
test -x "./wgrep"
echo "PASS: wgrep builds and is executable"
