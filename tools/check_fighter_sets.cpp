// SPDX-License-Identifier: GPL-3.0-only
// Copyright (C) 2026 Tommy McLeroy
//
// The classic Street Fighter IIs' panel test (a game's family.h, IsFighter): a fighter's objects are in the colour set
// of its character (character + 1, or one more for the same character twice) or, for the four bosses, 01 and 10, so
// every set the characters use must count as a fighter's, and the panel's own (00, 0C, 0D) and the stage's pieces
// (1A and up) must not. A fighter taken for the panel was left out of the Endless battle, the Ring out, the Model
// viewer and the Colour editor, and the Ball battle's 4:3 picture: only Ryu (set 01 or 02) showed.
#include "family.h"

#include <cstdio>

int main() {
    int bad = 0;
    for (unsigned set = 0; set < 32; set++) {
        const bool fighter = ssf2t::family::IsFighter(static_cast<uint16_t>(set));
        const bool wanted = (set >= 0x01 && set <= 0x09) || (set >= 0x10 && set <= 0x19) || set == 0x0B || set == 0x0F;
        const bool panelOrStage = set == 0x00 || set == 0x0C || set == 0x0D || set >= 0x1A;
        if ((wanted && !fighter) || (panelOrStage && fighter)) {
            printf("colour set %02X: %s taken for a fighter's\n", set, fighter ? "the panel's or the stage's" : "a fighter's not");
            bad++;
        }
    }
    return bad ? 1 : 0;
}
