#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-only
# Copyright (C) 2026 Tommy McLeroy
#
# Compiles tools/check_fighter_sets.cpp against each classic Street Fighter II's family.h (see there). Run from anywhere.
set -eu
cd "$(dirname "$0")/.."
mkdir -p build/check-fighter-sets
status=0
for game in sf2 sf2ce sf2hf sf2hf_csl sf2hf_cslr; do
    "${CXX:-c++}" -std=c++20 -Wall -Wextra -Werror -I games/$game -I runtime -I machine -I port -I video -I sound -I fight \
        tools/check_fighter_sets.cpp -o build/check-fighter-sets/$game
    if build/check-fighter-sets/$game; then echo "ok: $game's panel test"; else echo "FAILED: $game"; status=1; fi
done
exit $status
