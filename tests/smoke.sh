#!/usr/bin/env sh
set -eu
make -s build
test -x "./wgrep"
./wgrep "wgrep_auto" src/wgrep.wg | grep -q "wgrep_auto"
./wgrep "fn|main" src/wgrep.wg | grep -q "fn main"
./wgrep -E "has_regex_meta|wgrep_auto" src/ | grep -q "has_regex_meta"
echo "PASS: wgrep builds, literal search, and regex search work"
