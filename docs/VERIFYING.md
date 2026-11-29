# Checking translated code

The port has one 68000 interpreter (`machine/m68k.cpp`) and the translated code. They share the
arithmetic and flag routines (`machine/m68k.h`) and count the same cycles, so they can be compared
exactly. The same goes for the Z80 sound driver (`sound/z80.cpp`, `runtime/recomp_z80.cpp`):
`--cpu` sets how both CPUs are run, and both checks below cover both.

## Online first-to sets

Online set scoring has a separate ROM-free check, `make check-first-to` (also part of `make check` without
`GAME`). It exercises FT5/FT10, alternating winners, draws, CPU exclusion, result debouncing, duplicate
confirmations, rollback-result replacement, and fresh sessions.

After building a supported game, `FIRST_TO=5 GAME=mvsc tools/check_online.sh 600` checks FT5 under simulated
delay, jitter and packet loss; use `FIRST_TO=10` for FT10 or `FIRST_TO=0` for Casual. The guest deliberately chooses
a different format. Both must take the host's choice, and the confirmed board hashes must match each other and
an offline replay. Repeat with `GAME=xmvsf`. These short network tests do not finish a set: also play through to
the target, check that both screens award each game once, show the winner briefly and return to the launcher,
then start another session to check the fresh score. Keep any local screenshots, recordings and game data outside
the contribution.

`GAME=mvsc FIRST_TO=10 bash tools/check_set_finish.sh` plays a full FT10 set with made-up controls, packet loss,
delay and rollback. It requires both peers to exit successfully before the frame limit with matching final results,
score events and confirmed hashes. Use `GAME=xmvsf FIRST_TO=5` for FT5. These headless runs check the end of the set;
also check, in two windows started from the launcher, that both close and the launcher is back.

## Run modes (`--cpu`)

| Mode | What runs |
| --- | --- |
| `native` | Translated code; the interpreter for what has no translation. The default when the build has translated code |
| `blocks` | The interpreter, looking at time and interrupts only where translated code would (at block starts). Does exactly what `native` does, cycle for cycle |
| `interp` | The interpreter an instruction at a time. Interrupts land a few instructions earlier than in the other two, so its runs are not the same frame for frame |
| `check` | The check build only (below) |

## `make check-blocks` (FRAMES=n, MOVIE=path or ARGS="--auto SEED:FROM")

Builds `<game>-check`: the same sources with `CPS2RECOMP_CHECK`, in which translated code leaves
its routine after every block and its memory writes go to a list instead of memory. For each block
the run loop (`M68K::RunChecked`, `runtime/recomp.cpp`) runs the translated block on the side,
puts the registers back, runs the interpreter over the same block for real, and compares: every
register, the flags, the cycle count, where control went, and the writes (address, size, value, in
order). The first difference stops the run with both states printed.

This finds a wrong translation at the block where it first matters, whatever it would have led to.

## `make check` (FRAMES=n, MOVIE=path)

Runs the normal build three times with the same input (a movie, or `--auto 7:400`) and compares
the per-frame state hashes (`--hash-log`: CPU, RAM, video and object memory, registers, picture):
`blocks` against `native`, and `native` against itself. This covers what the block check cannot:
routines calling one another on the host's stack, and time running out inside them.

## `make check-release` (FRAMES=n): the build with no translated code

Builds the game with no translated code (what CI builds, and a checkout before its first full `make`) and runs the ladder
movie, five runs at once, comparing the picture hashes frame for frame: two runs of that build alike; that build
against the translated build run with `--cpu interp` (the same program but for the translated code); and the
translated build against itself with `--cpu blocks` (its translated code is the interpreter's over the whole ladder).
The build with no translated code is not compared with the translated build: the interpreter takes interrupts
between instructions, translated code between blocks, and where a game's frames fill the processor that moves when a
task gives way and so the random number (Alpha, Alpha 2 and Super Turbo part for good within the ladder, #190). How
many frames differ is shown, not checked. It prints a checksum of the picture hashes, which a build for any other
system must give too.

## `make check-rollback` (FRAMES=n): what online play needs

Online play (#70) runs a frame with the other player's controls guessed, and when they come and the guess was
wrong, puts the machine and the game's sources back and runs the frames again. That works only if a frame put
back comes out exactly as the first time. `--rollback-test SEED` does that to a run with no network: player 2's
(and 3's) controls come late, by a lag that changes at random from 0 to 8 frames, are guessed as last known until
they do, and the frames guessed wrong are run again. `--hash-log` writes a frame once its controls are the real
ones, and must be the same as a run without it. `tools/check_rollback.sh` compares the two three ways: with the
game's own features, with every feature that changes play on (cheats, free play, widescreen, the arcade timing),
and with the frames run again not drawn (`--hash-no-picture`), as online play runs them. A game with the Ball
battle (`fight/court.h`) is run a fourth way, in a Ball battle for two people begun from the menu's Start, so that
the frames put back cross the court's start (`CPS2RECOMP_BATTLE_SEED` 4 drawn, 7 not drawn). A difference is
something the game's sources keep outside the save state (`TheGame().state`), or do twice for a frame run twice.

It also says what a rollback costs: a frame, keeping and putting back the state (about 330 KB), and a frame with
its rollback at the worst. On the Steam Deck a frame is about 2–2.5 ms and keeping or putting back the state
0.03 ms; drawing is three quarters of a frame, and with the frames run again not drawn a rollback of 9 frames
stays under 12 ms (Super Turbo, with the arcade timing and widescreen), inside the 16.7 ms of a frame.

## `make check-online` (FRAMES=n): two copies of the game against each other

Online play (`port/netplay.h`) between two copies of the game on one machine: one `--host`s, the other `--join`s it
over localhost, each with made-up play for its own player (`--auto`), and every packet sent late, 50 ms give or take
25, and one in twenty lost (`--net-fake 50:25:5`), so that guesses go wrong and frames are rolled back. The host has
every feature that changes play on and the joining side none, so the joining side must take the host's. Each writes
a frame's hash once it has both players' real controls (`--hash-log`), and the two logs must be the same; neither
side may stop on a desync (exit 5). The two agreeing is not enough (each could be playing the wrong player), so the
host also records both players' controls as the match had them (`--record`), and they are replayed without the
network (`--hash-no-picture --hash-no-sound`): the hashes must be the match's. It runs at the board's pace, so 3000 frames take 50 seconds. Every game passes.
`BALL=FRAME[:SEED]` plays the Ball battle instead, started by the host at that frame as its match menu's Start does
(at once, nobody saying Ready); five seconds in, the joining side opens its menu, changes its fighter on the Ball battle
page and closes it, and the court starts again for both: both must play the court, start it again on the same frame
and stay the same (the replay is not tried, as the mode begins by an online event). `WIDESCREEN=0:1` (or `1:0`) gives the host and the joining side their own Widescreen (the match takes the host's) and fails a 4:3 court whose frame is missing a fighter; `WIDE_SET=FRAME:V` has the host change Widescreen from its page, `PICK_FIRST=1` has the joining side choose its fighter before the host starts. `TRAINING=FRAME:RESTART` does the
same for a training session: the host's training options on both sides, one of them changed by the host halfway, the
joining side's menu pausing both, and a start over, each on the same frame on both.

## Input

- `--auto SEED[:FROM]`: made-up play (coins, start, sticks and buttons at random); the same seed
  gives the same run.
- `--record FILE` / `--movie FILE`: what the players held, by frame.
- `tools/explore.sh FIRST RUNS FRAMES`: made-up play in several runs side by side, adding what
  they find to the entries file.

## The board's timing

The board's timing (the default; `--features slowdown=1` turns it off) is checked like the rest: `make check-blocks`
compares translated code and the interpreter with the board's waits counted, and `--check-rewrites` runs the
rewrites with it on (where a plain run would take the game's own code in their place). How it was checked
against the board itself (jtcps2, simulated) is in [TIMING.md](TIMING.md).

## Other aids

- `--shot-every N:PFX` (PNG), `--audio-dump FILE` (WAV), `--state-save F:FILE` / `--state-load`.
- `--stats`: speed, and how many instructions had no translation.
- `CPS2RECOMP_UNMAPPED=1`: reads and writes of addresses nothing answers at.
- `work/<id>/program.lst`: the disassembly of everything the translator decoded (`>` marks a
  block's start).

## The sound driver (`--sound`, `make check-sound`)

Capcom's QSound driver is one program in several versions. For version 2.01b (April 1996) the
toolkit has it as ordinary code (`sound/driver.cpp`), and a game whose sound ROM has that version
runs it in place of the Z80 (`--sound driver`, the default then; `--sound z80` for the program
itself). Other versions keep the Z80.

`--sound check` runs both. The Z80 does the real work; the driver, beside it, takes each command
when the Z80's interrupt takes it and does each piece of work (a command, a tick of the sequences,
a tick of the ADPCM voices) when the Z80 starts on it. Every write to the chip, from each, goes in
a list, and the lists must be the same: register, value and order. The first difference stops the
run with the writes around it and both sides' state for the voice.

`--sound-test SEED[:N]` gives the sound side a command every N frames in place of the game's: each
song in the ROM in turn, placed one of the eight ways with made-up numbers, and now and then one of
the other commands. It also puts made-up songs in the ROM's empty end of the kinds the ROM may have
none of (single samples, ADPCM samples, sequences with the rarer commands). Every fourth seed runs
in mono. With these, all of the driver's code runs under the check except its guards against
numbers out of range and one clamp of the ADPCM volume.

`make check-sound` (`tools/check_sound.sh`) runs eight sound tests and a run of made-up play under
`--sound check`, and compares a run with the driver against one with the Z80 by the game's side of
the state (`--hash-game`: the 68000, its memory, the memory the two share and the picture).

What is not the same as on the Z80 is when things happen, within a few thousandths of a second.
The Z80 takes time over its work (its multiplication alone is 700 cycles and more) and the chip
takes one write a sample, so voices that start on the same tick start a few samples apart, and when
the Z80 is behind it does things in another order than it would have. The driver is never behind,
and its writes reach the chip paced as the Z80's are: each write carries the cycles the program
would have taken to come to it (multiplications by their bits, the rest by averages measured from
the Z80: `CPS2RECOMP_SOUND_GAPS=1` with `--sound check` prints both by write), and the machine
makes at most one write a sample. Without the pacing, voices playing the same thing in unison came
out louder than on the board. With it, a 200-second run's sound is within 3% of the Z80's in
loudness in every second; it is not the same sample for sample.

`CPS2RECOMP_SOUND_COMMANDS=1` prints every command the sound side takes.
