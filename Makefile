# SPDX-License-Identifier: GPL-3.0-only
# Copyright (C) 2026 Tommy McLeroy. Part of cps2recomp.
#
# The toolkit and its games. A game is a folder under games/ (game.cfg, its sources, movies, checks); its ROM
# set is the player's own, in rom/<id>/ unless ROM says where (never part of the repository).
#
# One game, as GAME=<id> (build.mk has the targets):
#   make GAME=<id>                  translate its code and build it (on macOS its launcher and app bundle too)
#   make GAME=<id> explore          find its code by made-up play (a fresh tree needs this once)
#   make GAME=<id> check | check-blocks | check-rewrites | check-release | check-widescreen | check-rollback | check-rewind | check-online
#
# Every game, and the collection (one launcher for all of them):
#   make games          build every game whose ROM set is in rom/<id>/
#   make collection     the collection's launcher, with the games built beside it (build/collection/)
#   make collection-app macOS app bundle of the collection (build/collection/<Name>.app)
#   make android        the Android app of the collection (build/release/CPS2Recomp-android.apk: tools/release/android.sh)
#
# The toolkit's own checks, none of which needs a game:
#   make audit      nothing from a game, no keys, no personal paths (tools/audit.sh)
#   make example    the program with no translated code and the launcher, for the stand-in game in example/
#   make smoke      start what make example built (tools/ci_smoke.sh)
#   make check      the audit, the copy of recomp-common, and the smoke test

GAMES := $(notdir $(patsubst %/game.cfg,%,$(wildcard games/*/game.cfg)))

ifdef GAME

CR := .
ROM ?= rom/$(GAME)
export ROM
include build.mk

# The build with no translated code (the interpreters; what CI builds) against the translated build
.PHONY: check-release
check-release: port
	@tools/check_release.sh $(FRAMES)

# The game's own check of its widescreen
.PHONY: check-widescreen
check-widescreen: port
	@games/$(GAME)/check_widescreen.sh

else

.PHONY: check audit example smoke check-common check-socd clean games collection collection-app android
check: audit check-common check-first-to check-fighter-sets check-movie check-socd smoke

.PHONY: check-first-to
check-first-to:
	@sh tools/check_first_to.sh

.PHONY: check-fighter-sets
check-fighter-sets:
	@sh tools/check_fighter_sets.sh

audit:
	@tools/audit.sh

check-common:
	@tools/sync-common.sh --check

example:
	@$(MAKE) --no-print-directory -C example NO_APP=1
	@$(MAKE) --no-print-directory -C example launcher

smoke: example
	@tools/ci_smoke.sh

# (each game whose ROM set is here; the others are left out, and said so)
games:
	@for g in $(GAMES); do \
		if [ -e rom/$$g ]; then $(MAKE) --no-print-directory GAME=$$g NO_APP=1 port || exit 1; \
		else echo "$$g: no ROM set in rom/$$g, not built"; fi; \
	done

collection: games
	@tools/collection.sh

collection-app: collection
	@tools/make_app.sh --collection

android:
	@tools/release/android.sh

clean:
	rm -rf example/build example/work

endif

.PHONY: check-netplay check-online-service check-crossfever-reset
.PHONY: check-movie check-gamepad-slots
check-movie:
	@mkdir -p build/checks
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -std=c++20 -Wall -Wextra -Werror -Wno-unused-parameter -Imachine -Ivideo -Isound \
		tools/check_movie.cpp port/movie.cpp -o build/checks/movie
	@build/checks/movie build/checks/movie-check.txt

check-socd:
	@mkdir -p build/checks
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -std=c++20 -Wall -Wextra -Werror -Wno-unused-parameter tools/check_socd.cpp -o build/checks/socd
	@build/checks/socd

check-gamepad-slots:
	@mkdir -p build/checks
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -std=c++20 -Wall -Wextra -Werror tools/check_gamepad_slots.cpp \
		$(shell pkg-config $(if $(filter 1,$(SDL_STATIC)),--static) --cflags --libs sdl3) -o build/checks/gamepad-slots
	@build/checks/gamepad-slots

check-netplay:
	@tools/check_netplay.sh

check-online-service:
	@node --test online/test/*.test.js

check-crossfever-reset:
	@mkdir -p build/checks
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -std=c++20 -Wall -Wextra -Werror -Wno-unused-parameter \
		-Iruntime -Ifight -Imachine -Ivideo -Isound -Igames/mvsc/src \
		games/mvsc/check_crossfever_reset.cpp games/mvsc/src/crossfever.cpp games/mvsc/src/tag.cpp fight/tag.cpp recomp-common/settings.cpp \
		-o build/checks/crossfever-reset
	@build/checks/crossfever-reset
