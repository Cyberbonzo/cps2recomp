# Changelog

## Unreleased

- **The Punisher** gains an optional 16:9 view under **Display → Widescreen**. Players can move into the extra
  space on both sides, and the barrel bonus sight can aim all the way to either edge.
## 2.0.0

**CPS-2 Recomp 2.0: out of beta, with a new launcher and a new in-game menu.** The launcher opens at once and shows
your games as a grid of pictures (each game's last screen), with drawers above it for updates, for searching,
filtering by series and sorting (by name or by when you last played, either way), and for finding your ROM sets and
your files; only what matters before a game starts is left on its other tabs. The in-game menu is in tabs, the same
in every game, with only what you change while playing, and a CRT look that is sharp on a 15 kHz screen; the online
match's menu is tabbed too. One Overlay opacity setting fades everything the game draws over the picture, online
and in the modes. A CRT needs one setting and nothing installed on Windows. Online, the modes start at once, the
other player picks their own Ball battle fighter, chat lines wrap and can be recalled, and fighters no longer go
missing in the Street Fighter II games' Ball battle and modes. The collection has an icon. Both players of an online
match need this version.

**Known issue:** in Vampire Savior 2 and Vampire Hunter 2, widescreen shows a blank strip at one end of Cyberbots'
space stage (#436), the last of the ten other games' stages it showed on. Their own stages, and every other game,
are not affected.

- **The launcher's Library**: above the games, drawers that stay closed until opened: **Update** (the version, Check
  now and Update; it opens by itself when a new version is out), **Filter & Sort** (search by name or series; a pill
  for each series and Other for the rest; Only installed games; sort by Series, Name or Last played, pressed again for
  the other way, a caret showing which) and **Tools** (Find your games, Your files, the scene diorama). With no game
  set up yet, Find your games is where the games would be. The Discord and GitHub links are in the top bar.
- **The launcher opens at once**: the ROM sets are checked behind it, a few at once ("Loading games…" meanwhile):
  about 1.7 s with every game, from 5.5.
- **Language** is at the top of the launcher's Settings tab. The game page's Move up and Move down are gone from the
  Tabs layout (the Library's sorts do it).
- **Save state slot**: its < and > are buttons, the slot before and the next.
- **The Ball battle's Widescreen** is its own (on in the Enhanced preset): it widens the court while the Ball battle
  lasts, and the game's own Widescreen (the Display tab's) is as it was afterwards. Online the host chooses it for both.
- **A leaner in-game menu**: each tab keeps what a player changes while playing, the most changed first (Game: free
  play, run-ahead, rewind, practice point, rapid fire; Display: the shader, the picture's shape and scaling...). Set-once
  settings moved to the launcher: SOCD cleaner, Slowdown, Hidden characters, Straight to the title, SVG pictures, the
  window, VSync and the picture's drawing, the board's settings (its Board card), the arcade monitor, the video and
  export sizes. Its Online tab is Host a match and Set format alone (the match's readouts are on the match's own menu
  and the launcher's Online page). Keyboard only is on the launcher's Controllers page.
- **Training**: the Dummy's page comes right after Start and Start over; the old Training session switch is gone (Start
  and Reset already turn a session on and off).
- **Bests** (Survival, Ring out) can't be set in the menu: only beating them changes them.
- **The online match's menu is the tabbed menu too**: the same top row (Back, Mute, Leave the match, Resume) and a tab for
  the match and each of its pages (a mode's own, Network stats), in a window over the game like the in-game menu's (the CRT look only on a
  CRT, or when it's chosen).
- **Hide names, Hide win streak and Chat text** are set on the launcher's Online page only: no longer in the in-game
  menus.
- **Overlay opacity** (was Online HUD opacity) is on the Display tab and the launcher's Display settings, and fades
  everything the port draws over the picture, not just the online names and readings: the training readouts and boxes,
  the modes' counters and labels, and the notices. The game's own graphics and the menu stay as they are. Your old
  choice carries over.
- **The icon** is the two boards alone, no 2 on them (the collection has CPS-1 games as well).
- **Online Ball battle, from playtesting.** The other player has the Ball battle's page (and the tag team battle's) in
  the Online menu before the host starts it, so they can choose their own fighter first; before, it came only once the
  mode ran. The host chooses Widescreen on the Ball battle page for both players, from that page, and both screens
  take it on the same frame without the court starting again (it is only how much of the court is shown); before, it
  stayed as the match began. The rules the host set (Tag team, its order, Cross Fever, its meter and Duo controls) show
  on the online menu only where they are in use, not as a greyed "Off" nobody can change.
- **Online Ball battle at 4:3: no fighter is missing.** In the Street Fighter II games (World Warrior, Champion
  Edition, Hyper Fighting, and their variants) a fighter whose colours the game keeps in other sets than 1 and 2 was
  taken for part of the panel and left out of the picture the 4:3 court is looked at through, so with the host at 4:3
  one player's character was invisible on both screens. `tools/check_online.sh` now fails a Ball battle whose 4:3
  picture is missing one (`WIDESCREEN=0:1`, `1:0`).
- **Street Fighter II (all five CPS-1 games): every fighter shows in the Endless battle, the Ring out, the Model viewer
  and the Colour editor**, not only Ryu. A fighter is drawn in the colour set of its character, and the sets other than
  01 and 02 were taken for the panel and left out; the Model viewer also took every set but 01 for another player's,
  and put the second player where a CPS-1's 512 columns show it again.
- **Online chat**: a long line goes on to the next instead of off the picture (4:3 above all), lines can be twice as
  long (120 letters), T (typing a line) shows the last eight said again for whoever looked away between rounds, and
  **Chat text** (the Online menu, Normal or Small) makes the letters smaller.
- **An icon**: the A board and B board, stacked. On macOS, Windows, Linux and Android, on each game's window, beside
  the name in the launcher and at the left of the in-game menu's top row.
- The menu on a stood-up (vertical) picture fits: its top row no longer runs into itself.
- **Online modes start at once, with no Ready.** The host's Start begins Ball battle, the tag team battle or a training
  session for both players straight away. To change their fighter, the other player opens their menu: the game pauses
  for both, the host's screen says "Bob is changing their settings", and when the menu closes with a fighter changed
  the mode starts again for both with it (closed with nothing changed, the game just goes on).
- **The modes' own pages in the online menu.** The Online match page has a page for each mode, as on the Alternative
  modes page offline: Ball battle, Tag team battle and Training mode, each with its Start and its options. The host
  sets the options for both; the other player sees them, picks their own fighter, and has the page of the mode being
  played. The host's changes while a mode is played reach both machines on the same frame.
- **The host drives online training.** Every Training mode option is the host's on both screens, hit boxes, frame data,
  the frame meter, the input display and the readouts as well as the refills and fixed damage, and the host changes
  them while playing. Before, each player had their own display aids, so the other player saw no hit boxes unless they
  had turned them on themselves.
- **A Network stats page in the online menu**: the network readout, Ping, Show direct link RTT, the input delay readout
  and Input during network waits, out of the Online match page's way. Keyboard only is no longer on the online menu
  (it is a Game page setting, kept as set before the match).
- **Online names always along the top.** The Names shown option is gone: each side's names and win streak are on one
  line along the top of the picture, where they never cover the life bars. Hide names and Hide online win streak stay.
  Both players need this version (online protocol 22).
- **The fighters stay drawn all over the Ball battle's court in The World Warrior, Champion Edition and Hyper
  Fighting (and its CSL editions).** These games run on the older CPS-1 board, which places its sprites across only 512
  columns, but their courts were made as wide as the stages are drawn (up to 768). A fighter who walked out towards a
  court's ends disappeared, or was drawn on the other player's side, and on some stages player 1 was hardly seen at
  all, online and off. Their courts are now the widescreen picture, 512 columns, on every stage, where the board draws
  everything.
- **Full screen and Widescreen are set once, for every game.** They were on each game's own page, so a player set them
  again for every game. They are now a Display card on the launcher's Games page, kept for all the games; a game that
  has no widescreen ignores that switch. Each game starts as the Games page says, and `--fullscreen` / `--window` on the
  command line still decide for a run. Widescreen switched in a game's own menu is kept there too. The first time, the
  launcher takes the values of the game you played last that had them set, so what you had carries over. (A change to
  recomp-common, which other launchers share: `Toggle::global`.)
- **A chime when someone invites you.** The launcher plays a short two-tone chime when a player in the waiting room
  invites you to a match, once for each invitation, and not while Muted is on.
- **A new launcher, in the in-game menu's look**: tabs along the top (Library, Online, Settings, Controllers, Multi game;
  LB/RB go through them) and your games as a grid of pictures, each game's last screen when you quit it, with the one
  chosen beside them: Play, Host online, Full screen, Widescreen, and its own page. Finding your ROM sets, updates and
  the language are on the Settings tab.
- **The launcher shows only what is set before a game starts**: the window, how the picture is drawn, the arcade
  monitor's mode and what a host sets before hosting, on its Settings page (once Features); the board's own settings in
  a card on each game's page; Keyboard only on the Controllers page. Training, the modes, cheats, shaders, the online
  readouts and every other option are in the in-game menu, where they can be tried on the picture.
- **The in-game menu in tabs.** Back, Save state, Load state, Slot, Reset game, Quit game and Resume stay in a row at
  the top; every option is under one of nine tabs, the same in every game: Game, Display, Sound, Online, Training,
  Modes, Stage, Cheats and Capture. LB/RB (or Q/E) change tab, X (or Delete) puts an option back as the Enhanced preset
  has it, Left/Right set a switch, and the mouse reaches everything. An option changed from that preset is marked, and
  each tab says how many it has. Beside the options: what the one chosen does, and its choices. Reset game and Quit
  game ask for a second press.
- **A CRT look for the menu**: on an arcade monitor, the menu is drawn at the board's own
  resolution in capitals, with a solid bar for the row chosen and one tab at a time, sharp on a 15 kHz screen.
- **CRTs with one setting, nothing to install**: the Arcade monitor page's six options are now two, **CRT output**
  (Off, TV, Arcade monitor) and **CRT screen** (Auto finds the CRT by its low-resolution desktop). On Windows the game
  makes its own mode with Switchres as it starts, 2560 x 224 at exactly 59.637 Hz, as GroovyMAME does, so CRT Emudriver
  with EDID emulation is all it needs: no VMMaker modes. It always goes full screen on the CRT (it used to open a
  window too large for the TV, spilling onto the other screen, when full screen was off), synced to the screen with the
  menu compact. Set it again on the launcher: the old options are not carried over.
- **CRT picture**: the picture's size and place on the CRT, set on the CRT itself from the menu (Display > Arcade
  monitor): a test grid, the d-pad to move it, the shoulders to make it narrower or wider. The mode's own timings, as
  GroovyMAME's geometry, never scaled; kept for every game on the computer.
- **Less input lag with VSync on, full screen on Windows**: each frame's controls are read as late before the screen's
  refresh that shows it as the port can (a frame delay, as on an arcade monitor), instead of just after the frame
  before. The game keeps the board's pace and every frame goes up at the refresh it did; up to most of a refresh of
  waiting is taken out of the controls' lag (at 120 and 144 Hz, less). The input lag readout's port time
  now runs to that refresh.

## 1.6.0-beta.7

**Online play that connects where it couldn't, training online, and the Alphas' training in the Street Fighter IIs.**
A player behind a strict router, or a firewall that stops direct connections, now reaches the others through a relay
(RELAY by the ping), and the game asks the home router to open a port by itself, as Fightcade does, so more matches
are made directly. The host can start a training session for both players online. The Street Fighter II games get the
Alphas' training aids and the Ball battle, and online Ball battle no longer goes out of sync; Marvel vs. Capcom gets
the Ball battle, throw techs, a computer-played dummy and a ring out the computer plays; the dummy's guard has new
choices in every fighting game; and Alpha 3 gets air recovery and an infinite guard gauge. Pre-release, as
1.6.0-beta.6 was.

**Known issue:** in Vampire Savior 2 and Vampire Hunter 2, widescreen shows a blank strip at one end of ten of the other
games' stages, as in earlier releases: Darkstalkers' and Night Warriors' Demitri's, Night Warriors' Donovan's, Alpha 2's
Dan's, Alpha 3's Ken's, Sodom's, Guy's and Dhalsim's, Super Turbo's Dee Jay's, and Cyberbots' space stage (#436). Their
own stages, and every other game, are not affected.

- **Online Ball battle no longer goes out of sync as a game begins.** With some fighters and stages (Hyper Street
  Fighter II's most of all, Champion Edition's and Alpha 3's now and then) the two players' games came apart on the
  frame the court began, and the match was stopped as a desync.
- **Ball battle in Marvel vs. Capcom** (Alternative modes > Ball battle): the ball game, one character a side (no tags,
  special partners or Duo Team Attacks while it is played; the partner rests off the picture). The ball's hits are the
  game's own (its reels, knock-downs and guards); the court is as wide as each stage is drawn, up to 768 columns.
- **Ball battle in the Street Fighter IIs**: Super Turbo, Super Street Fighter II, The World Warrior, Champion Edition,
  Hyper Fighting (and its CSL editions) and Hyper Street Fighter II get the ball game on the Alternative modes page:
  each fighter on a half, attacks sending the big ball past the other for a point, first to 3, 5 or 10, the whole
  court as wide as each stage is drawn.
- **The World Warrior: the battle modes offer its eight world warriors only.** M. Bison or Sagat as a fighter there
  (picked, or at random) left the game running off into nothing as the fight began.
- **The Street Fighter II games: the Alphas' training aids** (Super Turbo, Super Street Fighter II, Champion Edition,
  Hyper Fighting, the World Warrior, Hyper Street Fighter II and the CSL editions). **Throw range** (with hit boxes on):
  the box of the throw each player last tried, and the other's place to be thrown by, a yellow bar; the throw reaches
  when the bar is in the box. **Fixed damage**: no random part in a hit's damage (nor a throw's, where the game has
  one). The dummy now **guards high or low by the game's own rule** for each attack: it crouched against everything
  before, so a jump-in always hit it; "Standing only" and "Crouching only" let through what the game lets through.
  It **mashes out of stun** (a stun lasts about a third as long), and can be **played by the game's own computer
  player**. In Super Turbo (and Hyper's Super Turbo characters) it also **softens throws**, for half the damage.
  These games have no quick rise or other way to get up, so the dummy's "Gets up" choice isn't there.
- **Super Street Fighter II, Champion Edition, Hyper Fighting, the World Warrior and the CSL editions: hit boxes fixed.**
  Attack and pushing boxes were read from Super Turbo's places in the box tables, which these games lay out their
  own way, so they showed in the wrong place or not at all (Champion Edition drew no attack boxes).
- **Online: the router opens a port by itself**, as Fightcade and most online games have it. Hosting or joining, the
  game asks the home router (by UPnP or NAT-PMP, which most home routers have on) to forward a port to it, and tells
  the other player that address too, so a router that stops hole punching still lets the match be made directly,
  without the relay's delay. Nothing is set in the router's settings. The forward is taken away when the match is
  over (and lasts two hours at most). `logs/game.log` says whether the router made it, or why not (no UPnP, the port
  taken, another router in front); a router that makes the forward but won't say its own address gets the one the STUN servers saw. `--net-forward off` doesn't ask. Also in the log: the build's commit, and the
  STUN check's end when it has no verdict (how many servers answered, or that no UDP answer came back: a firewall), the game's socket, the first send the system refuses (with why), and every feature on at the match's start (two logs side by side show a setting that differs, for a desync).
- **Marvel vs. Capcom: more training, and a ring out the CPU plays.** The dummy techs throws (off, always, at
  random), guards high or low by the game's own rule for each attack, and can be played by the game's own computer
  player. New aids: a stun readout and fixed damage (no random part in a hit's damage). In the ring out the CPU now
  plays for the ring out: it walks you towards an end, throws or sweeps you over it, and gets out of its own corner,
  more or less often by its difficulty. (The game has no air recovery input, no rolls after a knock-down and no
  dizzy to mash out of, so those dummy choices aren't offered.)
- **Training online** (every fighting game). In a two-person match the host's Esc menu has **Start Training**: the
  board starts again, each player chooses their own character, and the fight has no clock and no knock-outs. The host's
  Training mode settings apply to both (health and gauge refills, fixed damage). Hit boxes, frame data, the frame meter,
  the input display and the readouts are each player's own, on their Online match page. Either player starts the round
  over for both (Backspace or a gamepad's left shoulder, the stick choosing the place). There's no dummy online. Both
  players need this version (protocol 21).
- **Hit boxes no longer change the game's timing.** Drawing them, the readouts and what the dummy looks at read the
  game's memory through the processor's bus, which counted wait states and moved the program's clock a little. These
  reads now count none.
- **Street Fighter Alpha 3: Infinite guard gauge** (Training mode page). Both players' guard gauge stays full, so no
  guard is crushed, and stays the size the round began with (a guard crush or an Alpha counter makes it smaller). It's
  the only game in the collection with a guard gauge.
- **Online: a relay for networks that stop direct connections**. A player
  behind a strict router (a symmetric or carrier-grade NAT) couldn't reach anyone, or be reached. Each copy now also
  takes an address on Cloudflare's TURN relay, said with its others; a match that can be made directly is made
  directly, as before, and only a player who can't be reached otherwise is answered through the relay (a little
  more delay, the same rollback). Older copies play with this one as before, and reach a strict player through their
  relay too. The relay is asked on UDP port 3478, then on 443 if that gets no answer (networks that let only the
  web's ports through), and keeps its address through a minute or two of lost answers mid-match. RELAY by the ping,
  on both sides, while the match goes through it. `--net-relay only` sends everything through it, to try it. Also: a player reaching the host by two of
  their addresses at once (their network's and the internet's) is no longer turned away as a second player.
- **Online: a strict network said so.** When a player can't reach the host, the message now says whether
  their own network is the likely cause: a router that gives each place it sends to a port of its own (a
  symmetric or carrier-grade NAT, common on phone networks, some home internet and school or work wifi) stops most
  direct connections, and the message says to try another network, such as a phone's hotspot; a network that looks
  fine points at the host's instead. The host's waiting line says "strict network" too. The game asks two STUN
  servers where they see it and compares their answers (at most half a second more before the code shows).
- **The dummy's guard: First hit only, Standing only, Crouching only** (every fighting game). Dummy → Guards gains three
  choices. **First hit only** guards an attack, then lets what follows it through until a second has gone by with nothing
  and a new attack begins, to show whether a string or a frame trap leaves a gap. (Hits that land while it still
  reels from the guarded one are guarded by the game itself, as on the board.) **Standing only** and **Crouching only**
  always guard, but in that pose, so that lows, or overheads and jump-ins, get through.
- **The dummy's "After a hit" counts only hits that landed** (every fighting game). A guarded hit used to count too,
  so once it had guarded something it went on guarding, and the first hit of the next string never landed.
- **Street Fighter Alpha 3: the dummy's guard fixed.** "After a hit" never guarded: the game's hits weren't counted
  for the training session, so the combo readout showed nothing either. Both now work. "Always" crouched against
  everything but overheads, standing jabs included. It now stands as a player would, and crouches only against lows.
- **Street Fighter Alpha 3: the dummy recovers in the air.** A new Dummy choice, **Air recovery**: Off, Neutral,
  Forward, Back, or At random (one of the four, off included, for each juggle). Hit into the air, player 2 presses two
  punches as soon as the game allows a recovery, with the stick held the way chosen. Neutral keeps the hit's drift,
  Forward is a short low hop that lands close, and Back drifts quickly away. The game's own rules decide when a
  recovery is allowed: only after the attacker has recovered from the move that hit, and for a juggle only while
  still going up, so a dragon punch or a heavy anti-air never allows one.
- **Street Fighter II, Champion Edition and Hyper Fighting: M. Bison's faster stage tune** has its own file name,
  `bison_later` (tune 84, from the games' own table of low-health tunes by stage), in the soundtrack folder's `songs.txt`
  and [docs/SONGS.md](docs/SONGS.md). Before, it was the one faster stage tune left out of the list (a file named
  `84` still replaced it).
- **Online: the host changes the teams in 2 vs 1, 1 vs 2 and 1 vs 1 too** (Swap sides came only to matches of four,
  #448). The host's in-game menu (Online page) now has, in Marvel vs. Capcom's 2 vs 1 and 1 vs 2,
  **Change teams** (who plays alone) and **Swap partners** (which of the two goes first),
  and in 1 vs 1 **Swap sides** (the host was always player 1). Each names the teams it makes; everyone moves on the
  same frame without leaving, keeps their own controller, and the set's score and win streaks start again. Only the
  host can do it: the others ask in the chat. In 1 vs 1 the ball battle's and tag team's fighter picks go with the side.
  Also: in 2 vs 2 with the Four-player team order on P1/P2 vs P3/P4, Swap sides and Change partners moved the wrong
  people (they took P1/P3 vs P2/P4), and the teams they named were wrong. Both players of a 1 vs 1 need this version
  (protocol 20).
- **Stage page: another game's stage without its ROM set** is now the game's own choice. Before, every round was
  fought on the game's first stage with nothing drawn over it (Apocalypse's lair in X-Men vs. Street Fighter, and
  the same in every fighting game). Online it is as before: both sides fight on the first stage, each drawing the
  other game's if it has the set.
- **Choose which controller is which player** (recomp-common #99). On the launcher's Controllers page each connected
  gamepad can be Automatic, Player 1 to 4, or Not used, so a Steam Deck's own controls can sit out and two gamepads
  plugged into it play each other. A held button shows on its row, to tell two of the same gamepad apart. With nothing
  chosen, the first gamepad is still player 1's.
- **Marvel vs. Capcom: the hidden characters' faces on the character select.** With Hidden characters on **Beside
  the grid**, Red Venom, Orange Hulk, Gold War Machine, Shadow Lady, Lilith and Roll each have their face in their
  place beside the grid (the faces from the fight's life bars, in their own colours), where the arcade showed nothing.
- **Marvel vs. Capcom: hidden characters beside the grid** (Hidden characters, Game page: **Beside the grid**). The
  places the arcade's codes open are all open from the start (as the board opens them itself when its own unlock byte is set): move above Chun-Li, Ryu
  or Zangief, below Gambit or War Machine, or right of Mega Man. No holding Start.
- **Marvel vs. Capcom: a hidden character for the second pick too.** Hidden characters (Game page) gave only the
  first character's hidden other self; holding Start on the second pick now gives it too.

## 1.6.0-beta.6

**Two Street Fighter II: Hyper Fighting mods, rewind in every game, and more for online play.** The CSL Edition and
the CSL Remix Edition, community mods of Hyper Fighting, are listed under its row in the launcher. Every game can now
rewind through its last half a minute and keep a practice point. Online, four players can change teams without
leaving, both players can go back to the character select, spectators are in the chat, and the waiting room shows
which games each player has. A SOCD cleaner (Fightcade's choices) is on every game's Game page. Pre-release, as
1.6.0-beta.5 was.

- **SOCD cleaner** (Fightcade's choices), on every game's Game page, off unless chosen (#459). For keyboard and hit
  box players: Neutral (up and down, or left and right, together are neither), Hit box (up wins, left and right are
  neither) or 4-way (no diagonals: the direction pressed last). Online, each player's choice is their own and the
  other side gets the cleaned controls.
- **Online: both players back to the character select** (#456). After a match either player can choose **Pick
  characters again** on the match's Esc menu; once the other chooses it too, both are put in at the character select
  on the same frame. The set's score stays as it is.
- **Online: spectators in the chat** (#457). A spectator's lines reach the players and the other spectators, as
  "Name (spectator): …", and the players' lines reach the spectators. A spectator's screen shows **SPECTATING** dimmed
  where the ping was.
- **The waiting room lists each player's games** (#458, recomp-common #95): the games you can both play come first,
  in bold.
- **Fix: VSync, the shader and the other settings of the Features page did nothing in the CSL mods** (#460,
  recomp-common #96). The page had set them only for the games there were when they were chosen; a game added later
  kept its own defaults. As it opens, the launcher now gives a game with no value of its own the one the other games
  agree on.
- Online play's protocol is 19: matches are with 1.6.0-beta.6 players only.
- **Street Fighter II: Hyper Fighting CSL Remix Edition** (`games/sf2hf_cslr`): the first CSL mod, a balance mod of
  `sf2hf` (World 921209) whose extras the CSL Edition carried on, with training mode, widescreen, alternative modes and
  online play. Its dizzy works as Super Turbo's (30, 34, 35), and the training mode's stun readout follows it.
- **A game's mods under its row in the launcher** (game.cfg `mod_of`, recomp-common #90): the CSL Edition and CSL
  Remix Edition are listed under Street Fighter II: Hyper Fighting, whose row opens and closes like a series' row, so
  mods of an official game don't fill the list. The series' page says which game each mod is of.
- **Rewind and a practice point, in every game** (#443), as the Cave shooters in spelunkomp have them: two switches
  on the Game page, off unless chosen, never online. Hold R (a gamepad's left trigger) and the game runs backwards
  through its last half a minute; `]` (the left shoulder held) keeps the game as it is, Backspace puts it back and
  Backslash replays the last attempt from it. Made for the shoot-'em-ups' training mode, where Start over could only
  go back to where training began. Also: the left trigger held with the left shoulder now does Replay, as the
  shooters' training mode page always said it did.
- **Online, four players: change teams without leaving** (Marvel vs. Capcom, X-Men vs. Street Fighter, Marvel Super
  Heroes vs. Street Fighter, and the other games' 2 vs 2; #448). Who plays with whom was fixed by the order people
  joined. The host's in-game menu (Online page) now has **Swap sides** and **Change partners**, each naming the teams it
  makes; everyone moves on the same frame, keeps their own controller, and the set's score and win streaks start again.
- **The arcade monitor's code shared with the other arcade ports** (recomp-common's `arcade_screen.h`, recomp-common
  #88): Switchres's modes at the board's exact rate, the frames synced to the screen and the frame delay are now
  recomp-common's copy, which sf3comp, spelunkomp and naomicomp use too, instead of `port/arcade_screen.cpp` and the
  frontend's own; Switchres is downloaded by recomp-common's `switchres.cmake`. Nothing changes for the player. The
  recomp-common sync also brings the launcher's Discord link for a game of its own (#87).

- **CPS-1: the bus's hand-over to the video chip's DMA**, a clock each time (the 68000 and the DMA are on
  different clocks). With it World Warrior and Champion Edition keep step with jotego's jtcps1 tick for tick from
  power-on through their loading screens (Champion Edition: work RAM byte-identical on 2,530 of 2,980 frames); Hyper
  Fighting is unchanged (tick for tick to its character select either way).

- **Street Fighter II: Hyper Fighting CSL Edition** (`games/sf2hf_csl`): support for the Corner Store Legends Edition
  community mod based on `sf2hf` (World 921209), with training mode, widescreen, alternative modes, online play and the
  classic CPS-1 board (#440).
- **Fix: the launcher froze on Windows with "Only the games you have" on** (Games page). The Features page did
  thousands of file lookups each frame and the launcher stopped answering; it now looks once and stays responsive
  (recomp-common #86).
- **Fix: the games crashed at start on Windows PCs with Bandicam installed**, even with it closed: its Vulkan
  capture layer, which Windows loads into every Vulkan program, crashed as the game made its GPU device. The games
  now leave Bandicam's layer out (OBS capture and the other overlays still work).
- **A crash leaves its log.** A game's output reached `logs/game.log` only in blocks, so a crash lost it and the
  launcher's report pointed at an empty log. It is now written as it goes, and on Windows a crash adds where it
  happened and the calls that led there (the build's unstripped programs and `tools/release/crash_where.sh` name them).

## 1.6.0-beta.5

**Online play from players' feedback, closer arcade timing, and fewer antivirus false alarms on Windows.** Online,
every fighting game now plays sets (first to 3 and more), the Online page and the match's display show the network's
numbers, the lobby starts in 3 seconds, and each player chooses their own input delay and run-ahead, with a readout of
what each press costs. Two more of the board's clocks are counted (a `dbra` loop's last pass in every game, and a
CPS-1's work RAM writes), found against the FPGA cores; the proof of the Street Fighter II games' speed is now one
page, [docs/ACCURACY.md](https://github.com/tmcleroy/cps2recomp/blob/main/docs/ACCURACY.md). On Windows the programs
say what they are and no longer start a hidden `curl.exe`, which Windows Defender took for malware. Pre-release, as
1.6.0-beta.4 was.

- **Online page, from players' feedback** (Kevin62 on the Discord): the Discord link at the top; Host a match comes
  right after the open matches, with **Set format** in it; the waiting room lists you first, saying whether the
  others see you, ready to play; your name, country and invitations are in a **You** card at the bottom, and Join with
  a code is folded under it (it is only for unlisted matches: a listed one joins with its Join button). The lists
  update every 3 seconds (were 10), and a match that starts is shown to watch at once.
- **Online sets in every fighting game**, and **FT3** (Casual, FT3, FT5, FT10; the setting is now `online_first_to`, so
  an earlier choice is back to Casual). In Casual the strip at the top keeps the score too: the games each side has
  won. A game's rounds count across the few frames between them (Super Street Fighter II Turbo's, and Vampire Savior's six seconds).
- **Online → Network stats**: at the top right, in small letters, the ping and its jitter, each player's input delay
  and run-ahead, and the last second's rollbacks (protocol 16: the hello says the machine's run-ahead).
- **Online defaults**: input delay 0 (was 2) and Allow spectators on.
- **Two more of the board's clocks**, found against the FPGA cores' bus traces: a `dbra` (DBcc) loop's last pass reads
  a word more, a wait more on the board (every game); and a CPS-1's work RAM writes a clock more, as its video RAM does
  (jtcps1). Super Turbo's attract mode keeps step with jtcps2 tick for tick 205 frames longer; World Warrior's
  loading screens run 2 catch-up ticks more than jtcps1's instead of 8.
- **Windows: fewer antivirus false alarms.** Windows Defender quarantined a game (`sf2.exe`) as
  `Program:Win32/Wacapew.A!ml`, its machine learning's guess about new, unsigned programs. Every program now says
  what it is (name, version, publisher and a manifest, in its Properties), the launcher and the games make their
  internet requests themselves (WinHTTP) instead of starting a hidden `curl.exe`, and the release build signs the
  programs when it is given a certificate (docs/RELEASING.md).
- **Online: each player's own input delay** (protocol 15). Each machine holds back its own controls by its own delay,
  chosen on the launcher's Online page (now passed on Join too) or the game's **Online → Your input delay**; it was
  the host's for everyone. The DELAY readout shows the other player's when it differs ("DELAY 0 (2)").
- **Online: run-ahead, each player's own.** Its frames are put back, so only the picture this machine shows
  changes; the other player's moves in them are guessed and put right with the next rollback.
- **The input lag readout** (Display page), from sf3comp: the game's own frames to show a press (measured in a fight),
  online the player's delay, less run-ahead, plus the port's time from the press to the screen. Online too. In a
  smaller font (recomp-common's `kSmallFont`).
- recomp-common synced to 44bc583 (the Online page's new order, its community link, `online_host_features`,
  `spectators_default`, `delay_default`; before it 641c65d: the smaller font, `delay_own`, the arcade monitor's modes header, the menu's compact
  layout and Reset all options' question).
- **The proof of the speed, in one page** (docs/ACCURACY.md, linked from the README): the Street Fighter II games against
  jotego's FPGA cores, the same fight on both sides, with the numbers and the side-by-side videos; Hyper Fighting now
  also against jtcps1 at the board's 12 MHz. `tools/reference/emulators/` runs FinalBurn Neo the same way, for context.

## 1.6.0-beta.4

**Every game now runs at its arcade board's speed by default, and the Street Fighter II family is proven to.**
Testers found Street Fighter II: Hyper Fighting and Super Street Fighter II Turbo running too fast; they were: the
port gave the processor every clock unless Arcade timing was chosen, and the CPS-1 games had no board timing at all.
Now every game takes the time the board takes (its memory waits, its video chip's copying, and the 68000's own
clocks, five of which were wrong), CPS-1 and CPS-2 alike. **Slowdown → None** (Game page) gives the processor every
clock instead. Also: Marvel vs. Capcom four-player teams and Cross Fever rematches, online Tag team and Ball battle
chosen while paused with a Ready, and exact-rate arcade monitor modes (Switchres). Pre-release, as 1.6.0-beta.3 was.

**The proof.** jotego's FPGA cores of the boards (jtcps2, jtcps1), simulated cycle by cycle, and the port play the
same fight: the same inputs on the same frames from the same game state. The round clock's frames a second (more is
slower):

| Game | FPGA core | This release | 1.6.0-beta.3 |
| --- | --- | --- | --- |
| Super Turbo, Turbo 1 | 32.12 | 32.12 | 27.8 |
| Super Turbo, Turbo 2 | 31.58 | 31.47 | 26.9 |
| Super Turbo, Turbo 3 | 30.92 | 30.92 | 26.0 |
| Super Turbo, Turbo 4 | 30.07 | 30.60 | 24.9 |
| Hyper Fighting | 34.96 | 34.88 | 30.9 |

Super Turbo's game state is the core's byte for byte through character select, the VS screen and the round's first
seconds at every turbo setting (where it then parts, one turbo tick a frame apart, the scripted fight goes another
way, and the speeds after that differ either way: Turbo 4's 0.5 is that). World Warrior and Champion Edition keep the
core's pace through the fight; Alpha 2's attract mode keeps step with its core for 5,705 of 5,710 frames. How it
was measured, and how to repeat it: docs/ARCADE_ACCURACY.md.

Super Turbo, Turbo 4: the FPGA core, this release, and 1.6.0-beta.3 (every clock), the same fight from the round's start:

![Super Turbo Turbo 4: core, this release, 1.6.0-beta.3](https://raw.githubusercontent.com/tmcleroy/cps2recomp/main/docs/evidence/ssf2t-turbo4-vs-jtcps2.gif)

Super Turbo, Turbo 1:

![Super Turbo Turbo 1: core, this release, 1.6.0-beta.3](https://raw.githubusercontent.com/tmcleroy/cps2recomp/main/docs/evidence/ssf2t-turbo1-vs-jtcps2.gif)

Hyper Fighting against jtcps1:

![Hyper Fighting: core, this release, every clock](https://raw.githubusercontent.com/tmcleroy/cps2recomp/main/docs/evidence/sf2hf-timing-vs-jtcps1.gif)

- **Arcade monitor: modes at the board's exact rate, and a frame delay**: on Windows, **Make the mode at the board's
  rate** (Arcade monitor page) has Switchres make the 384 x 224 or super resolution mode at exactly 59.637 Hz and
  switch the screen to it, for the **Monitor** chosen (Arcade 15 kHz, a TV, the tri-sync monitors...), as GroovyMAME
  does; the desktop's mode comes back when the game ends. And synced to the screen, each frame's controls are read
  and its picture made as late before the screen's refresh as it can be (a frame delay, worked out by itself), which
  takes most of the wait for the refresh out of the controls' lag. The log says the mode made and the delay.
- **Online Tag team and Ball battle: both players choose while the game is paused**: the host's Esc menu now pauses
  the game for both players and opens the other player's, so each chooses their fighters there. The other player
  then says **Ready**, and the host's **Start** waits until they have (changing a fighter takes Ready back). The other
  player no longer has to choose before the host starts.
- **The 68000's own timing, checked against jtcps2's and jtcps1's bus traces**: long ADD/SUB/AND/OR/ADDA/SUBA from a
  register or an immediate take their 8 clocks (they took 6), EOR into a register its 4 (it took 8), a MOVE to `-(An)`
  what one to `(An)` does (it took 2 more), and the waits the board takes for the 68000's hidden accesses (its
  refetch after a change of SR or CCR, its read before a CLR or Scc); and a CPS-1's video RAM writes a clock more, as
  jtcps1 has it. With them the Street Fighter II family plays the same fight as its FPGA core at the core's speed:
  Super Turbo at every turbo setting, Hyper Fighting, World Warrior, Champion Edition (docs/ARCADE_ACCURACY.md, the
  table); Alpha 2's attract mode keeps step with its core for 5,705 of 5,710 frames (3,760 before).
- **Every game runs at the board's speed** (testers: Hyper Fighting and Super Turbo too fast): the board's timing is
  now the default for every game, the CPS-1 games included. Street Fighter II's turbo speeds (Hyper Fighting's, Super
  Turbo's) fit in more of the game's work wherever a frame has time to spare, so with every clock the port ran them
  faster than the board: in a fight Super Turbo's round clock ticked every 27.3 frames, and every 31 with the board's
  timing; Hyper Fighting's every 29, and every 33.5 with the board's timing. **Slowdown** (Game page, every game but the shoot-'em-ups, which
  have their own) replaces Arcade timing, off unless chosen: **Arcade perfect** (the default) or **None** (every clock).
- **The CPS-1's board timing**: its PAL's wait on every access outside 400000-7FFFFF (F00000-FEFFFF on the QSound
  board), and the CPS-A's DMA as on the CPS-1, where the objects are in video RAM: one entry of the object table a line,
  all 256 from the line after the game sets the table's base, as well as the row scroll, the tile rows and the palette.
  The DMA's time is counted in its own 16 MHz and turned into the 68000's clock (16, 12 or 10 MHz), with the step its
  scheduler takes at each of its eleven tasks' places up to the last one in use (jtcps1_dma.v). Checked against jtcps1
  simulated (docs/ARCADE_ACCURACY.md): the DMA within 0.05% a frame, and Hyper Fighting's fight at the core's speed
  within 0.2% (34.90 frames a round-clock second against 34.96; every clock: 30.89, 11.6% fast). On CPS-2 the same rule leaves Street Fighter Alpha 2 the reference's at
  5,634 of 5,671 frames (5,639 before; single frames in the fight), its DMA within 0.16% a frame (0.3% before).
- **The evidence**, in `docs/ARCADE_ACCURACY.md`: Hyper Fighting's fight side by side with jtcps1 (a video, a GIF and a still in `docs/evidence/`),
  how to repeat the comparison, and `tools/reference/compare.py` (the frame-by-frame match and a fight's speed).
  `--ram-log FILE` writes work RAM at every vertical blank as the reference harness logs the board's, and
  `--cpu-clock 10|12` runs a CPS-1's 68000 at another board's clock.
- `--check-rewrites` runs the readable rewrites with the board's timing on too (a plain run takes the game's own code
  in their place). Version 14 saves include the board’s object-copy progress, the DMA clock and MVC’s partner-tag state.
- **Marvel vs. Capcom Tag team** supports three players, with the two teammates on either side. In a four-player
  match the host can pair P1/P2 against P3/P4 in classic Tag team or Cross Fever. P1/P3 against P2/P4 remains the
  default. A reserve player can hold HP+HK to tag when the game allows it, or release to cancel. Only the point
  player's own command can spend meter on a team Hyper or Duo.
- **Cross Fever** now defaults to **Only by fighting** for both teams' gauges. The host can choose **Fill by
  themselves** for Dreamcast meter gain and set the Duo countdown, who can request a tag, the Dreamcast taunt chord
  and whether both teams reselect for a rematch. A fresh board clears both teams' previous starting order.
  [Controls and Dreamcast comparison](games/mvsc/CROSS_FEVER.md).
- **Controllers** keep their player numbers when another pad disconnects. A returning pad reclaims its slot when
  the system recognizes it. In a local MVC fight, **Pause on controller disconnect** shows which player's pad to
  reconnect.
- **Keyboard controls** now read a bound left or right Alt during play, including attacks and directions held by
  another player. **Game → Keyboard only** lets JoyToKey users play through their mapped keys without also sending
  native stick clicks to chat or the menu. Each machine chooses its own setting.
- **Hosting and match settings** let the host set input delay and choose an unlisted match from inside the game.
  Hosting from Esc also reads the launcher's **Allow spectators** choice, including when hosting again.
  The match menu includes MVC's host rules and each player's own display and input settings. Protocol 14 carries board timing and four-player state, supports
  three-person rooms and requires matching builds for players and spectators. [Hosting](docs/ONLINE.md).
- **Input during network waits** defaults to **Retain short taps**, which keeps sampled presses and releases in
  order while the match waits. Choose **Current state** to use the controls held when each frame advances. Online
  input movies record changes and the final frame.
- **Online timing** keeps late inputs, discards stale clock estimates and uses fresh peer progress to pace four
  machines. A quiet link retries every 32 ms. The match log shows each direct link's round-trip time and separates
  waits for input prediction from waits for clock pacing.
- **Online HUD** adds Soft, Faint and High contrast. The set score's background fits its text and MVC team names
  sit below the helper count. Each player can change name, streak, ping and delay visibility in the match menu.
  [Matched screenshots and test results](docs/ONLINE_TESTING.md#four-player-input-and-timing-checks-november-18-2026).

## 1.6.0-beta.3

**Online matches get the in-game menu, with the host starting Tag team or Ball battle from it; the game can record
video and save the last 30 seconds as a replay; scenes export as layers, SVG and 3D models; and arcade monitors get
their own resolutions.** Pre-release, as 1.6.0-beta.2 was.

- **Arcade monitor: synced to the screen**: in full screen at an arcade resolution, the game now runs one frame for
  each of the screen's refreshes instead of on the board's own 59.64 Hz clock, so a mode that isn't exactly that rate
  (most CRT Emudriver modes run at 59.98 or 60 Hz) no longer shows a frame twice every few seconds or tears. **Keep
  the board's pace** (Arcade monitor page) goes back to the board's clock. The log (logs/game.log) says which arcade
  mode was chosen and the screen's refresh as measured.
- **Online: your fighters for Tag team and Ball battle are the ones you chose**: the match's menu sometimes started a mode
  with an earlier pick of a row instead of the last one (scrolling through the fighters and back, say), which looked
  random. And during a Ball battle Esc opened the match's menu without showing it (the court's own framing of the picture
  left out the menu, the chat and the names); it is shown now.
- **Endless battle: the stage's front in front of the fighters**: with the stages shuffled or scrolling, a stage's
  pieces that the board draws in front of the fighters (Fetus of God's bulbs, say) were covered by the fighters and
  their shadows. They are in front again, as in a match.
- **Online: the in-game menu in a match**: Esc (or the gamepad's menu button) opens the in-game menu, small, over the
  running match (it goes on for both players; your fighter stands still while it is open), in place of the overlay.
  Its **Online match** page has the host's **Start Ball battle**, **Start Tag team battle** and **Back to Versus**, and
  each player's own fighters; the first page has Mute, Resume and **Leave the match**.
- **Online names out of the way, and Cross Fever's gauge filling optional** (issue #363): the Online page's **Names
  shown → At the top** puts each side's names and win streak on one line along the top edge of the picture, clear of
  Marvel vs. Capcom's partner life bars; **Hide names** now hides the streaks too. Marvel vs. Capcom's **Cross Fever
  gauges → Only by fighting** (Alternative modes page; online, the host's) stops the hyper combo gauges filling by
  themselves.
- **Instant replay**: the in-game menu's **Game > Video** page's **Save replay** (Alt+Shift+F12) saves the last 30
  seconds just played as a video, with no recording started (**Replay length**: 30, 60 or 10 seconds, or off). The
  game keeps a state every second and every frame's controls, and plays them again into the video beside the game in a
  few seconds, which goes on as it does.
- **The scene diorama as a 3D model**: **Save 3D model (glTF)** writes the scene as shown as a `.glb`: each layer, object
  picked out and overlay a flat cut-out at its depth, named as in the list, with the camera, for Blender (File > Import
  > glTF 2.0) and other 3D programs. From its camera Blender draws the game's picture.
- **Super resolution at 240 lines**: where the screen has no super resolution of 224 lines (CRT Emudriver's sets on some
  cards go no lower than 240p), the Arcade monitor's **Super resolution** uses one of 240 lines and 1920 or more
  columns, 2560 x 240 say, with the picture's 224 lines one for one in its middle and 8 black lines above and below.
  Before, it found no mode and full screen stayed at the desktop's resolution (480i on such a card).
- **Arcade monitor** (its own section on the launcher's Features page; in the menu, under Display), every game:
  **Full screen resolution → 384 x 224** switches the screen to the board's own resolution (an arcade monitor's
  modeline from CRT Emudriver, or a custom resolution) and fills it pixel for pixel; **Super resolution** switches it
  to a mode of the board's 224 lines and 1920 or more columns (CRT Emudriver's 2560 x 224) and stretches the picture
  across it, line for line, which the monitor's own blending makes even. Only such a mode is used, at the refresh
  nearest 59.64 Hz; if the screen doesn't list one, full screen stays at the desktop's resolution. A vertical game is
  shown as the board sends it (turn the monitor). **Screen** chooses which monitor the game opens and goes full screen
  on. Both are set on the launcher: the in-game menu can only turn them back off, so a wrong mode is never sent to the
  monitor while playing. **Compact menu**: the in-game menu in small letters with its rows close together (on by
  itself at an arcade resolution). The menu is also drawn on the screen's own pixels wherever the picture is under 672
  lines, so its letters are no longer shrunk.
- **SVG pictures** (issue #368): the Game page's **SVG pictures too** writes an SVG beside the PNGs of screenshots,
  Save scene, Save whole stage and the model viewer's saves: each pixel a square, so it scales to any size exactly, in
  the Display page's shape. A scene's (`scene.svg`, `parts.svg`) and a whole stage's (`stage.svg`) has each layer as a
  layer of its own, for drawing programs. Drawn, each is its PNG pixel for pixel.
- **Video recording** (issue #376): the in-game menu's **Game > Video** page, every game. **Record video** (Alt+F12)
  records what you play and hear as an MP4 (H.264 and AAC, which plays anywhere) in `videos/` beside your saves, until
  you stop it: the picture as screenshots take it, larger (3 times the board's lines unless **Video size** says 2, 4
  or 1080 lines) with each pixel a sharp block, in the Display page's shape; the game's sound and the custom
  soundtrack's. Stopped or in the menu nothing is recorded; slowed or sped up it plays at the board's speed.
  `--record-video FILE.mp4` records a whole run, and with `--movie` and `--headless` makes a movie into a video.
- **Each object by itself** (issue #397): Save scene also saves every object entry of the board's list drawn alone and
  whole, side by side in `entries.png`, with `entry-map.png` (which entry each object pixel is of) and an `entries`
  list in `scene.json`: entry number, tile, colour set, level, the box it covers, its layer, its part and what the game
  says it is. A clip's frames have the map and the list (`entry-map/`, `entries/`). In the scene diorama, click an
  object to pick it out of its layer: hide it, show it alone, or bring it forward or back; its layer is drawn again
  without it. The CPU picture can now say which entry is in front at each pixel (`PictureOptions::objectEntries`).
- **Training mode's aids in the scene export** (issue #398): Save scene and Record clip also save what is drawn over the
  picture, as layers of their own: `overlay-boxes` (the hit boxes) and `overlay-hud` (the input display, the combo
  readout, frame data and the frame meter); and `scene.json` lists each frame's hit boxes with their player, kind and
  rectangle. The scene diorama shows each player's boxes beside that player, and the readout in front, each with a switch.
- **Scene export by what is in it** (issue #367): in a round of a fighting game, Save scene and Record clip also save the
  picture as its parts: the stage behind the fighters, each player, the stage in front of them and the panel, each
  whole (`part-*.png`, `parts` in `scene.json`). The scene diorama shows them by default, the board's layers when chosen.
- **Each game's files on its page**: every game's page in the launcher has a **This game's files** card with that
  game's folder (its settings, saves, save states and logs) and a **Show** button that opens it.
- **Input delay for hosting**: the launcher's Online page has an **Input delay** choice (0 to 8 frames, 2 unless chosen)
  under Host, for the matches you host and the invitations you send; the other player gets the same.
- **Country flags in the waiting room**: choose **Your country** on the Online page (none unless you do) and the
  others in the waiting room see your flag and country beside your name, as you see theirs. Needs the online service
  deployed with it (`online/`); an older service just doesn't pass countries on.
- **Sound filter**: the in-game menu's **Game > Sound** page, every game. The QSound chip plays its samples without
  smoothing between them, which leaves a hiss and grit in the treble that headphones and good speakers bring out;
  **Soft** takes the treble down from about 8 kHz, **Softer** from about 5 kHz (a second-order low-pass on what is
  played only: recordings and online play are as before). Off by default (`port/sound_filter.h`).
- **The other set a game reads is looked for too** (#208, the check's other half): Vampire Savior Definitive reads
  `vsavj` and `vsav2`, and the game stops on Play without the second, which it looks for beside the first; the
  launcher's check now looks there too (the folder's `<set>`, then `<set>.zip`, as `port/main.cpp` does) and says it
  before Play. In a collection, where that set may be chosen on the page of the game it is, the set is marked usable
  with a note rather than refused.
- **Scene export** (issue #366): the in-game menu's **Game > Scene export** page, every game. **Save scene**
  (Shift+F12) saves the picture and each of the board's layers by itself as see-through PNGs (scroll screens 1-3; the
  objects, a CPS-2's split by where their level puts them among the screens), with `scene.json` of their order; a fight
  on another game's stage has that stage's layers too. **Record clip** (Ctrl+F12) does it for every frame of 3, 5 or
  10 seconds. In `exports/scenes/` (`port/scene.h`). The CPS-1's picture now marks a scroll screen's pixels when asked
  (`markLayers`), as the CPS-2's did.
- **Whole stage export** (issues #370, #371): the stage viewer's **Save whole stage** goes from the stage's left end
  to its right and puts each layer together in full, by its own scroll on each line, with all of them put together and
  `stage.json` of each layer's parallax pace. In `exports/stages/`.

- **Model viewer exports**: **Save picture** saves the character as shown on a see-through background (PNG);
  **Save animation** saves every frame of the animation shown, each as a PNG, a sheet of them, a looping animated PNG
  and GIF with the game's own frame times, and `animation.json`, in `exports/` beside the saves, at 1x to 8x (Export
  size). Every game with the model viewer: the fighting games and the beat-'em-ups (`model/model.cpp`,
  `model/image_files.h`).

## 1.6.0-beta.2

**Seven games that stopped as they started in 1.6.0-beta.1 play again, Final Fight joins the collection, and stages
draw out to the wide picture's edges.** Pre-release, as 1.6.0-beta.1 was.

- **Fixed: seven games stopped as they started** (issue #363): Marvel vs. Capcom, Marvel Super Heroes vs. Street
  Fighter, Hyper Street Fighter II, Super Gem Fighter, Street Fighter Alpha, Alpha 3 and Zero 2 Alpha in 1.6.0-beta.1
  said "the hook ... was added after the game's code was translated" and closed: their downloads held code translated
  before their newest hooks. A release now translates every game again before building it (`tools/release/lib.sh`,
  `translate_games`) and starts every game's program before the Mac archive is made (`check_programs_start`).
- **VS CPU** (Alternative modes, the fighting games): one-on-one against the CPU at the difficulty you choose, with a
  rematch or a new opponent (Opponent: Random) after each match.
- **Final Fight** (issue #308, `games/ffight`): added `ffight` (World, set 1, classic CPS-1 with YM2151 + OKI
  MSM6295) with free play, straight to the title, start at stage, infinite health/lives/time, custom soundtrack
  (19 tracks), board DIP settings, attract mode show selection, score attack, and stage viewer.
- **Widescreen: a stage's pieces at the picture's edges** (issue #344): the things on a stage that are objects
  (Blanka's fish, Honda's lantern, Guile's crates, Chun-Li's bicycles, Dhalsim's elephants, the barrels and signs of
  Darkstalkers' stages, the people and cars at the Marvel games' edges) vanished in the wide picture's added columns:
  each engine draws an object only while it is near the board's picture. Played wide, "near" now counts the wide
  picture's columns too, in the Street Fighter II games (The World Warrior, Champion Edition, Hyper Fighting, Super,
  Super Turbo, Hyper), Darkstalkers and Night Warriors, the three Alphas and Zero 2 Alpha, Pocket Fighter, Marvel Super
  Heroes, X-Men vs. Street Fighter, Marvel Super Heroes vs. Street Fighter and Marvel vs. Capcom (`fight/wide_near.h`,
  `marvel::InPicture`). Cyberbots and Children of the Atom already drew that far.

## 1.6.0-beta.1

**Four players on four machines, Marvel vs. Capcom's Cross Fever, and a `roms` folder beside the launcher.** Pre-release for testing four-machine online play, Cross Fever, and reliability fixes before 1.6.0.

- **Online: four players, on up to four machines** (issue #70): with Tag team at 2 vs 2 on the host (X-Men vs. Street
  Fighter, Marvel Super Heroes vs. Street Fighter, Marvel vs. Capcom), a match is four people on two, three or four
  machines, all joining with the host's one code (or its address): **People at this machine** (the Online page, under
  In a match) says whether one or two of the four play at each, two with that machine's player 1 and player 2
  controls. The match begins when all four are there: the host's are players 1 (and 3), the others' the rest in the
  order they came. The host is between the joining machines: each sends it its controls, its hashes and its chat, and
  it sends each the others' with its own. One leaving or dropping ends the match for all, saying who; in a window the
  host waits again with the same code and the others go back to it by themselves. Tag team is the host's in a match
  now (it was off), co-op vs. computer too (one player at each machine), and so is any mode a game marks for matches
  (`kFeatureMatch`). Protocol 10 combines four-machine play with spectators, first-to sets and two-person mode
  changes. The introduction service (`online/`) lets a code be joined by as many as its match has room for, each
  given a number that the host says back if they go before the match begins (their place
  is free again); a host from before is told the one who joined, as it always was. `make GAME=<id> check-online
  MACHINES=4` plays a match at four machines over localhost (`MACHINES=3`: the host's two and two of one; `FOUR=1`:
  two machines of two).
- **Marvel vs. Capcom: Cross Fever**, the Dreamcast's mode for four people, on the Alternative modes page with Tag team
  on: each character is moved by its own person all the time, both of a team's in a Duo Team Attack, which lasts twice
  as long, and the person on point tags out, as on the Dreamcast (`games/mvsc/src/crossfever.cpp`; `fight/tag.h`'s
  `Held` gives each person's controls before the routing). As the Dreamcast's mode does, both teams' hyper combo gauges
  also fill slowly by themselves, the partner off point has its moves looked for when it is in the fight (a Variable
  Counter's newcomer), and holding Start keeps the one on point taunting. `games/mvsc/movies/cross_fever.txt` has both
  teams' attacks at once with four people.
- **Marvel vs. Capcom and Marvel Super Heroes vs. Street Fighter, Tag team**: a side that starts with its second
  character (the three punches held as the choosing ends) has each person still playing the character they chose;
  before, the two people swapped characters. Kept with save states (version 12). (X-Men vs. Street Fighter has no such
  swap.)

- **Online reliability**: preserve unacknowledged departures and mode changes for retry, keep admission tickets
  unique across same-code rehosting, and require every playing machine to agree before a first-to set finishes.
  Spectators receive all four players' confirmed controls and can join after the retained input window.
  Reordered result packets no longer revoke an agreed score. Invitation replies preserve concurrent admissions
  and ticket counters, and cannot overwrite a newer match generation.
- **Command-line diagnostics**: `--watch` watches a match; memory-write tracing uses `--watch-writes` so the two
  commands no longer collide.
- **A `roms` folder beside the launcher** (#208): a release that ships its games' sets beside the launcher has them
  found when it opens. A game with no set chosen, or whose remembered one is not usable, gets the zip named for it —
  its set, its parent's, another region's — and each is put through the game's own check, so only a set it says is
  usable becomes the game's, kept in `launcher.ini`. A zip renamed is found by the files in it
  (`launcher/src/romcheck.cpp`, the check `tools/validate_cps2_roms.py` makes). The folder is only read, once, on a
  thread.

## 1.5.0

**Ball battle, five more games, and modes online.** Ball battle, a new ball game mode, comes to the Vampire Savior
games and the Street Fighter Alphas, and the host of an online match can switch to it or the tag team battle at any
time. Five more games: Super Street Fighter II: The New Challengers, Street Fighter II: The World Warrior and Champion
Edition on the classic CPS-1 board, Cyberbots, and two shoot-'em-ups with training mode, Progear and Dimahoo (the
first vertical game, its picture shown upright). Also a Stage page for every way of playing, watching online matches
and first-to-5 or 10 sets, a camera zoom that follows the distance between the fighters, the picture drawn on the GPU
by default, and Hyper Street Fighter II's difficulty fix.

**Known issue:** in Vampire Savior 2 and Vampire Hunter 2, widescreen shows a blank strip at one end of ten of the other
games' stages: the nine of 1.4.0 (Darkstalkers' and Night Warriors' Demitri's, Night Warriors' Donovan's, Alpha 2's
Dan's, Alpha 3's Ken's, Sodom's, Guy's and Dhalsim's, and Super Turbo's Dee Jay's) and Cyberbots' space stage. Their own
stages, and every other game, are not affected.

- **Hyper Street Fighter II: Difficulty fix** (from danielhuebert, #341; Game page, off unless chosen): every region
  follows the difficulty setting. The USA and Asia sets otherwise take a harder table for their region (the CPU's stage
  ramp at its top from the first fight, and its lowest setting where the Japanese set's fifth begins); the fix keeps
  the standard one, as bankbank's ROM patch does, without changing the ROM.
- **Stage select, in every mode (the fighting games).** The in-game menu's first page has a **Stage** page, after
  Game: the game's own choice, or a stage by name, the game's own or another game's (with its favourites, as before).
  It now holds whatever is played: the board's one- and two-player games, training, survival, the team battle and the
  endless battle's one stage (and Ball battle's: its own Stage row is gone too); online, the match is fought on the host's. The Training page's Stage row and the team
  battle's are gone (their settings, `training_stage` and `team_stage`, are no longer read: the one setting is
  `stage`), and the endless battle's row is now **Stages**: Shuffle, Scroll or One stage, the Stage page's. The ring
  out, Shuffle and Scroll and the stage viewer keep their own stages; with "Other games' stages" an arcade match with
  the game's choice is still on another game's.
  - In a one-player game the opponents come as the board has them, on the stage chosen; a last opponent that is part of
    its stage keeps it (Apocalypse, Onslaught). The Street Fighter II games (Hyper too), Night Warriors and Darkstalkers
    are the exception: their stage is the opponent's own and the game goes by it (who comes next, the last opponents,
    the bonus stages), so a one-player game there keeps its stages, and only another game's stage is shown over them.
  - In the games whose one-player game chose each next opponent's stage at a place the port did not watch (Vampire
    Savior and the games made from it, Street Fighter Alpha and Alpha 2, Zero 2 Alpha, Pocket Fighter), it now does.
- **Ball battle and tag team online**: in an online match the host can switch to Ball battle or the Tag team battle
  (and back to Versus) from Esc's overlay, and each player picks their own fighters there. The choices go with the
  players' controls, frame-exact on both sides, rolled back like the controls; the modes' state is all in the save
  state now (the court's per-game memory, the games' live tag). The online protocol is now 9
  ([docs/ONLINE.md](docs/ONLINE.md#ball-battle-and-tag-team-online)).
- **Ball battle** (the Vampire Savior games: Vampire Savior, Definitive, Vampire Savior 2, Vampire Hunter 2; Alternative modes > Ball battle): a ball game. A line splits the
  stage and each fighter keeps to a half; attacks strike a big ball (light, medium, hard, special and gauge moves each
  faster, the place struck deciding the angle and the spin, up or down held bending it), a crouching light kick chips
  it up, three hits in a row make a power shot, and the ball makes whoever it hits reel or fall unless they block. The
  fighters can hit each other too, and nobody loses health or is caught. A ball off an end of the court is the other
  fighter's point; first to 3, 5 or 10, against the CPU (easy, medium, hard) or player 2. The court is as wide as each
  stage is drawn (up to 768 columns), shown whole in a 16:9 frame or followed by its own camera. The toolkit's part
  is `fight/court.h`; a game describes its boxes and its attacks' power ([docs/COURT.md](docs/COURT.md), with the
  steps for the next game).
- **Ball battle in the Street Fighter Alphas** (Alpha, Alpha 2, Zero 2 Alpha, Alpha 3; Alternative modes > Ball battle): the ball
  game, as in the Vampire Savior games. The court is as wide as each stage is drawn (512 to 768 columns). In every game the
  health bars, names and clock are not shown in a ball battle (health stays full and there is no clock); the super
  gauges stay.
- **The overlay's boxes under the zoom by distance**: hit boxes (and the court's ball) are drawn on the picture that is
  zoomed, where they were drawn on the panel's layer and left out of it. Boxes can be round (`HudBox::round`).

- **Online: watching a match** (from liquidmetalxy-debug, #331; recomp-common #64): a host who switches on **Allow
  spectators** lets up to eight others watch. Once the match is under way its lobby entry offers **Watch**; the viewer
  comes in at any point, from the host's game and both players' confirmed controls, a moment behind (an FT5 or FT10
  set's score too). Viewers never reach the match, and the players never wait for them. The lobby list is now
  **Online matches**. The online protocol is now 8, and the online service has a `/v1/watch` route.
- **Online: first to 5 or 10** (from liquidmetalxy-debug, #242): in Marvel vs. Capcom and X-Men vs. Street Fighter
  the host chooses **Online > Set format**: Casual (the default, and in Pure), FT5 or FT10, for both players. A strip
  at the top shows the score; only finished games between the two players count (not draws, not the computer). When a
  player reaches it, both games agree on the score, show the winner for two seconds and close, back to the launcher.
  Both players need this version.
- **The shoot-'em-ups (Giga Wing, Progear, Dimahoo): tester feedback.**
  - **Training mode**: practice is now called training mode, as in the fighting games.
  - **Hit boxes in every mode**: Player hit boxes, Enemy hit boxes and Bullet hit boxes (the enemies' shots, apart from
    their bodies now) are switches on the Cheats page and are drawn in every mode, the board's own game too; online,
    each player keeps their own. They are drawn with the objects the board shows: the board shows the object list the
    game made in the frame before, and Giga Wing and Progear make theirs from the places of the frame before that (Giga
    Wing every other frame), so the boxes were a frame or two ahead of the sprites, more so in motion. Dimahoo's were
    also out sideways: its stage is wider than the screen and pans with the ship (A5+68E), which the boxes now follow.
  - The player hit box is left out while the game lets hits by: in Dimahoo while a bomb goes off (its box is then the
    bomb's, 40 by 88, which takes the shots in). Giga Wing's box can sit off the ship's middle (down -1): it was read
    unsigned and drawn as a box the screen's height.
  - **Boss rush goes on past the first boss**: the summary's count of the boss's flag hid the boss's end from the rush
    (the flag goes as the next stage begins); and a game over between bosses now ends the rush with its score, where
    it waited on the show.
  - **Stage viewer**: a scroll speed (stopped, a quarter, half, normal, twice, four times), and the controls take it
    over: up or right faster, down or left back the way it came (from states it keeps every half second, the frames
    behind remade unseen, so the picture runs back smoothly), the shot button stops and starts it.
  - **Slowdown** on the Game page: arcade perfect (the default: the board's timing, the processor waiting for its
    memory and the video chip, `arcade_timing` for these games) or none (the 68000 overclocked four times). The scored
    modes keep their bests apart for each. A game's sources can now decide the board's timing (`Game::boardTiming`)
    and ask for faster play (`SetFastMotion`, beside `SetSlowMotion`).
  - Caravan is described as what it is: a score attack against the clock.
- **Arcade timing: a jump to the next word refetches.** A one-word instruction that always goes elsewhere (`jmp` and
  `jsr (an)`, `rts`, `rtr`, `rte`, `trap`) refills the 68000's prefetch even when it lands on the next word, as a jump
  table's first entry does; the interpreter left that word's wait out where translated code counted it, so Dimahoo's and
  Giga Wing's checks with the board's timing came apart (at frames 1442 and 1259). Both count it now.
- **Input lag with VSync on**: one frame in flight on the GPU, so the picture made is the next one shown, none queued
  behind another. (Without VSync, the default, the port paces the frames and shows each as soon as it is made.)

- **Dimahoo** (`dimahoou`, USA 000121; the European set and the Japanese *Great Mahou Daisakusen* of the same date play
  too), Raizing's vertical shoot-'em-up and the collection's third shooter, on the toolkit's `shmup/`: free play (the
  board's own), straight to the title, start at stage, the Board page (difficulty, ships, bombs, extra ships, one loop or
  two, continue, demo sound), the cheats (infinite ships and bombs, invincibility for each player), a custom soundtrack
  with its music named, and the shooter's modes: practice (with the character, ships and bombs chosen) with the ship's
  true hit box, the enemies' shots and bodies, a readout of the magic gauge and a summary at each boss and stage end, score attack, caravan, boss
  rush, the stage viewer and attract mode. The collection's first vertical game: its picture is shown upright in a
  tall window, or on its side (the Display page's new Picture turned, for a vertical game only). The game keeps its
  variables in the video memory: a game's sources now reach it by address as they reach work RAM, and `--trace` takes
  it too.
- **Progear** (`progearu`, USA 010117; the Asian set of the same date plays too), Cave's horizontal shoot-'em-up and
  the collection's second shooter, on the toolkit's `shmup/` as Giga Wing is: free play (the board's own), straight to
  the title, start at stage, the Board page (difficulty, ships, extra ships, rapid fire, continue, demo sound), the
  cheats (infinite ships and bombs, invincibility for each player), a custom soundtrack with its music named, and the
  shooter's modes: practice (with the pilot and gunner, ships, bombs and the shot's power chosen) with the ships' true
  hit boxes, the enemies' shots and bodies, a readout of the power and a summary at each boss and stage end, score attack, caravan, boss rush, the stage viewer and attract mode. A game can now give the practice
  page's readout its own words, and a game with no multiplier has its summaries count its points (Giga Wing's are as
  they were).
- **Alien vs. Predator's free play with a chute each**: with the Board page's Players on "Three, a chute each", free
  play now gives each player a credit on their own count (the game keeps one for each chute then), so players 2 and 3
  can join too; before, only the first player's count was filled.
- **Alien vs. Predator's player mode as the board has it**: the Board page's hook worked out the two variables
  the game reads from the player mode with modes 0 and 2 the other way round, so a board as it left the factory (two
  players, one chute) played as three players with a chute each, taking the third player's coin and start, and
  "Three, a chute each" played as two. They are now worked out as the game's own 003C5E does (found comparing work RAM
  with MAME frame by frame).
- **Other games' stages are drawn by the game showing them**: a borrowed stage's board keeps only what its code hands
  over each frame, and the game's own renderer draws the stage from that, with the fighters over it (the same picture;
  the other board no longer draws one of its own).
- **Super Street Fighter II: The New Challengers**, set `ssf2` (World 931005): the first CPS-2 game, built from Super
  Turbo's sources (as Zero 2 Alpha is from Alpha 2's), so it has everything the other fighting games have: free play,
  straight to the title, the Board page, the cheats, a custom soundtrack with its music named, training mode, attract
  mode, the stage and model viewers, survival, endless battle, ring out, the tag team battle, widescreen and invisible
  walls, the camera's zoom, custom colours and the colour editor, and the other fighting games' stages as Super Turbo
  has them. Its own stages are Super Turbo's (the same graphics), which the other games already show.
- **Street Fighter II: The World Warrior** (set `sf2`, World 910522) on the classic CPS-1 board, and **Champion Edition
  and Hyper Fighting brought up to the other fighting games**: all three now build Super Turbo's sources (each with a
  `family.h` of its own places and facts, as Super SF2), so each has free play, straight to the title, the cheats,
  training mode, attract mode, the stage and model viewers, survival, endless battle, ring out, the tag team battle,
  widescreen and invisible walls, the camera's zoom, custom colours and the colour editor, the other fighting games'
  stages (Super Turbo's among them), and a custom soundtrack with its music named. Their Board page stays the board's DIP switches; free play is the board's own switch, set by the
  feature (the Board page's Free play and the game.cfg cheats are replaced by the Game page's and the sources' own).
- **A custom soundtrack on the classic CPS-1 board** (Street Fighter II's): the 68000's requests to the sound board's
  latch are looked at as on the CPS-2, the songs found from the classic sound program's table (`Game::songEntry` 2).
- **Custom colour files' set names** are read as written or not: `[Start]`, `[Held]`, `[OldP]` and `[OldK]` in Super
  Turbo's and Hyper Street Fighter II's files were never taken before.
- `--stats` counts apart the game's own code run in RAM (Champion Edition calls routines it writes into video RAM),
  which no translation can have.
- **Super Turbo's tag team battle**: after a tag, the newcomer's health bar was drawn empty (the bar only steps down to
  the health, and went on past nothing); it is put at the health now.
- The toolkit: `colours::Description::palettesOf` (a game whose characters' colour sets have different counts of
  palettes), `Game::songAddresses` (a song table whose places carry a bank above the sound ROM's size), and
  `modes::Description::soundEntry` (a sound queue of words, the classic CPS-1's).

- **Super Turbo's stages in other games have their breakable pieces**: Guile's crates, Ken's barrel, Blanka's fish
  (their pool of objects was never run, so they stood unmade and undrawn).
- **Windows** (from Fileover, #208): a parent set's zip is found beside a game's zip when the path is written with
  backslashes, and the launcher opens without a console window beside it (recomp-common #62).

- **Online: the settings the match decides stay put** (#195): during an online match, the in-game menu no longer changes
  the host's board settings (game speed, difficulty, timer...), the other features that change play, or the cheats.
  A change there reached only one player's game, so the two drifted apart and the match stopped. The rows say the host
  sets them before hosting.

- **The picture is drawn on the GPU by default**: the Display page's **Picture drawn by** (it was "GPU picture (test)",
  off) is the GPU unless you choose the CPU. The same picture, pixel for pixel; frames the GPU cannot draw yet (with a
  shader preset, in the modes that put two pictures together) and machines whose graphics card cannot be used get the
  CPU's, as before. `--video cpu` (or `native`) for the CPU's.
- **The input display** (training mode, every fighting game) no longer shows the stick at rest as 5: a line shows the
  direction held, if any, and the buttons, and nothing held is not a line (as in sf3comp).

- **Zoom by distance** (issue #272): the Zoom row (Display page) and the launcher's Multi game page have **By
  distance**, a camera made for playing: a little closer than the whole picture as a round starts, a quarter closer as
  the fighters come together, out to the whole picture as they part, both fighters always in it. The health bars, clock
  and the rest of the game's panel stay where they are and at their size. `--zoom 1:4` starts with it.
- **Cyberbots: Fullmetal Madness** (#135), set `cybots` (Europe 950424, the set FBNeo and Fightcade play): Capcom's
  giant-robot fighter, with everything the other fighting games have: free play (the game's own), straight to the
  title, the Board page, the cheats, a custom soundtrack with its music named, a training mode (hit boxes, frame data
  and the meter, the input display with the game's four buttons, the dummy), attract mode, the stage viewer, the model
  viewer, survival, endless battle, ring out, widescreen and invisible walls, the camera's zoom, custom colours and the
  colour editor, and the four hidden machines (Super-8, Gaits, Warlock, Killer Bee) at a switch.
- **Cyberbots' stages in the other games**: its fourteen stages, each run from its own stage code alone with its own
  music, in Vampire Savior Definitive, the Alpha games and the Vampire Savior games, after the other guests' in the
  lists (Cyberbots' ROM set needed).
- The toolkit: `fight::SetButtonNames` (a game's own names for its buttons in the input display and the frame data
  log) and `colours::Description::lineAddress` (a game whose colour set's palettes are each in a table of their own).
- **Each game's found code is kept in the repository**: `games/<id>/entries.txt` and `entries.txt.z80` (addresses
  only), so a fresh checkout translates every game's known code on its first build; `make explore` and `make record`
  add their finds to them (`tools/audit.sh` checks they hold nothing but addresses).

## 1.4.0

**Six more games, and every menu in Portuguese and Spanish**: Street Fighter II: Champion Edition, Street Fighter II:
Hyper Fighting and Ghouls'n Ghosts on the classic CPS-1 board, Hyper Street Fighter II: The Anniversary Edition, and
Giga Wing with a shoot-'em-up practice mode. The launcher and every game's in-game menu can be in Brazilian Portuguese
or Spanish, chosen once on the Games page. Vampire Savior Definitive, the Alpha games and every Vampire Savior game fight
on the other fighting games' stages, which now look as in their own games, and the launcher sorts the games by kind.
Also favourite stages in the menu, held arrows that repeat, and the picture drawn from the game's level by default.

**Known issue:** in Vampire Savior 2 and Vampire Hunter 2, widescreen shows a blank strip at one end of nine of the other
games' stages (Darkstalkers' and Night Warriors' Demitri's, Night Warriors' Donovan's, Alpha 2's Dan's, Alpha 3's Ken's,
Sodom's, Guy's and Dhalsim's, and Super Turbo's Dee Jay's). Their own stages, and every other game, are not affected.

- **The launcher and the in-game menus in Brazilian Portuguese and Spanish** (issue #274): the launcher's Games page
  has a **Language** choice (the system's, English, Português (Brasil) or Español), and every game the launcher starts
  has its menu in it: the rows, the features, commands and pages and their descriptions, the hint, the online wait's
  lines. The games' own words (on the board's screen) are not changed. recomp-common's `i18n.h` does the looking up;
  the toolkit's words are in `port/i18n_pt_br.h` and `port/i18n_es.h`, and `--list-text` lists every text a game's
  menu can show, for a table to have. A text no table has stays in English.

- **Favourite stages**: in the in-game menu, Enter or A on a list of stages (training's, the stage viewer's, the endless
  and team battles') marks the stage shown a favourite (a `*` after it), and a **Favourites** row under the list goes
  through the favourites alone. The same favourites in every list, kept in settings.ini.
- **Holding the d-pad (or an arrow key) in the in-game menu** goes on through the rows and the choices, faster after a
  second (recomp-common's `MenuRepeat`).
- **Alpha 2's and Zero 2 Alpha's fighters' shadows** are behind another game's pieces in front of the fighters, as the
  fighters are (they were taken for the panel's, which goes over them).
- **Other games' stages look as in their own games**: what is in front of the fighters in a stage's own game is in front
  of them in another's too (Fetus of God's bulbs, Alpha 3's trees), under the panel; Alpha 3's stages have their objects
  (the castle, the trees, the grass, the pieces that move); pieces that go by the fight's frame counter move (the Tower
  of Arrogance's searchlights); and a wide stage's camera goes no faster than the game's (the skull canyon, the harbour,
  whose pieces ran fast with it). Alpha 3's stage viewer shows its stages' objects too. For checking:
  `tools/stage_look.py`, each other game's stage against the same in its own game's viewer (`--stage-look`).
- **Other games' stages in the Alpha games and every Vampire Savior game**: Street Fighter Alpha and Alpha 3 show them
  now too, and Alpha 2, Zero 2 Alpha, Vampire Savior, Vampire Savior 2 and Vampire Hunter 2 show every other fighting
  game's (not only Darkstalkers' and one more): in training, the stage viewer, the endless and team battles, and with
  Display's **Other games' stages** in arcade matches. Alpha's panel is drawn over them too.
- **Super Gem Fighter's stages in Vampire Savior Definitive**: all eight, each run from its own stage code alone,
  after X-Men: Children of the Atom's in the lists (its ROM set needed).
- **X-Men: Children of the Atom's stages in Vampire Savior Definitive**: all twelve, each run from its own stage code
  alone, after Marvel vs. Capcom's in the lists (its ROM set needed). The sunset is without its sun's glow, which comes
  with a round's fighters.
- **Marvel vs. Capcom's stages in Vampire Savior Definitive**: all ten, each run from its own stage code alone, after
  Marvel Super Heroes vs. Street Fighter's in the lists (its ROM set needed).
- **Marvel Super Heroes vs. Street Fighter's stages in Vampire Savior Definitive**: all twelve, each run from its own
  stage code alone, after X-Men vs. Street Fighter's in the lists (its ROM set needed).
- **X-Men vs. Street Fighter's stages in Vampire Savior Definitive**: all eleven, each run from its own stage code
  alone, after Marvel Super Heroes' in the lists (its ROM set needed).
- **Marvel Super Heroes' stages in Vampire Savior Definitive**: all twelve, each run from Marvel Super Heroes' own
  stage code alone, after Night Warriors' in the lists (its ROM set needed).
- **Night Warriors' stages in Vampire Savior Definitive**: all fourteen (Darkstalkers' in their Night Warriors colours,
  Hsien-Ko's and Donovan's), each run from Night Warriors' own stage code alone, after Alpha's in the lists (Night
  Warriors' ROM set needed).
- **Other games' stages in the endless and team battles**: in Vampire Savior Definitive, Vampire Savior, Vampire Savior
  2, Vampire Hunter 2, Alpha 2 and Zero 2 Alpha, the endless battle's **Stage** and the team battle's list have them
  after the game's own (the endless battle's Shuffle and Scroll still go through the game's own).
- **Street Fighter Alpha's stages in Vampire Savior Definitive**: all thirteen, each run from Alpha's own stage code
  alone, in training's and the stage viewer's lists after Super Turbo's (Alpha's ROM set needed).
- **Street Fighter Alpha's stage viewer plays the music chosen** (it went on with the stage's own).
- **Super Street Fighter II Turbo's stages in Vampire Savior Definitive**: all sixteen, each run from Super Turbo's own
  stage code alone, in training's and the stage viewer's lists after Alpha 3's (Super Turbo's ROM set needed).
- **Darkstalkers' stages have their music** wherever another game shows them (it was silent).
- **Street Fighter Alpha 3's stages in Vampire Savior Definitive**: all twenty-six, each run from Alpha 3's own stage
  code alone, in training's and the stage viewer's lists after Alpha 2's (Alpha 3's ROM set needed).
- **Other games' stages in Vampire Savior, Vampire Savior 2 and Vampire Hunter 2**: the first Darkstalkers' and Street
  Fighter Alpha 2's stages, each run from its own stage code, in training's, versus's and the stage viewer's lists after
  the game's own, and with Display's **Other games' stages** in arcade matches.
- **Alpha 2's stages from its stage code alone**: the Street Fighter Alpha 2 stages Vampire Savior Definitive shows are
  run by Alpha 2's own stage code and nothing else of it, as Vampire Savior's and Darkstalkers' are: all eighteen,
  their pieces and colours as before, with the fight's camera.
- **Darkstalkers' stages from its stage code alone**: in Alpha 2, Zero 2 Alpha and Vampire Savior Definitive, the first
  Darkstalkers' stages are run by its own stage code and nothing else of it, as Vampire Savior's are: no match is
  played behind them. They look and sound as before (Victor's lightning, Anakaris's sarcophagi and fountain) and go
  with the fight's camera.
- **Other games' stages scroll with the fight**: Vampire Savior's stages in Alpha 2 and Zero 2 Alpha stood still while
  the fight's camera moved (the fighters seemed to slide against them). Their camera now goes where the game's does,
  every frame, round starts and fast moves too, the train's stage among them. A check of it for the test runs,
  `--stage-check`, fails a run whose borrowed stage's camera is off for more than a few frames.
- **Vampire Savior's stages from its stage code alone**: the stages Alpha 2 and Zero 2 Alpha show from Vampire Savior are
  run by Vampire Savior's own stage code and nothing else of the game: no hidden match is played to them, no fighters,
  no clock. Its board is started once and kept at the top of its main loop; a stage is built there as a round's first
  step builds it, and each frame only the stage's routines run. The picture and the music are the same as before.
- **Other games' stages in Street Fighter Alpha 2 and Zero 2 Alpha**: Darkstalkers' and Vampire Savior's stages, as
  those games show them (their own boards running beside, their music too), in training's, versus's and the stage
  viewer's lists after the game's own; and, with Display's **Other games' stages**, in arcade matches. Each needs that
  game's ROM set. Vampire Savior's stages can now be shown by any game that takes guests (`games/vampire_savior/guest.h`).
- **The picture drawn from the game's level by default** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): every game's
  picture is drawn from what its video code hands over (sprite lists, layers, palettes), not by the model of the
  board's video chip, which is kept as the reference (`--video board`). The picture is the same as before, frame for
  frame.
- **GPU picture (test) in the fighting modes**: endless battle, ring out, tag and team battles (and the colour editor)
  showed another machine's frame on the GPU, without the fighters or the HUD; frames those modes put together are now
  shown from the CPU's picture, until the GPU draws them itself.
- **GPU picture (test) reads only its own memory**: two reads past the end of the GPU's buffers are fixed.
- **The machine's picture drawn from the game's level** (`--video native`, [docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)):
  the picture screenshots, frame hashes and the window use can be drawn from what the game hands over instead of the
  board model, the same as the board's in every game. Nothing changes in play.
- **Other games' stages at the game's level** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): the boards of the games
  whose stages Vampire Savior Definitive shows (Darkstalkers, Alpha 2) now have their own records of what their code
  hands over, checked against their boards, and drawn on the GPU with the game's fighters over them.
  Nothing changes in play.
- **The CPS-1 games' picture from the game's level and on the GPU** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)):
  Cadillacs and Dinosaurs and The Punisher are drawn from what the game hands over, on the CPU and on the GPU, by the
  CPS-1's own rules (its layer order, its priority masks), the same as the board's. With them, every game of the
  collection's picture can be drawn on the GPU. Nothing changes in play.
- **Vampire Savior Definitive's picture from the game's level and on the GPU**
  ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): the sprites and tiles of the three characters taken from Vampire
  Savior 2 are drawn from that game's graphics in the picture made from the records and on the GPU too, the same as
  the board's. Nothing changes in play.
- **The GPU's picture in widescreen** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): what a game's widescreen sets on
  the picture (the wider picture, the stage's tiles beyond the board's columns, moved sprites, filled holes) is drawn on
  the GPU too, the same as the board's, pixel for pixel, in every game that has widescreen. Nothing changes in play.
- **The GPU's picture in the window, to try** (`--video gpu`, [docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): the window
  shows the picture SDL_GPU draws from what the game hands over, with the training mode's readouts over it; frames it
  cannot draw yet are the board model's. The game's side of the picture is kept in save states, so online play's
  rollback puts it back too. Nothing changes in play.
- **The picture at the game's level in the CPS-1 games too** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): Cadillacs
  and Dinosaurs' and The Punisher's palettes, sprite lists and layers' registers are known at the game's level and checked
  against the board's, so every game of the collection has them. Nothing changes in play.
- **The picture drawn on the GPU, checked** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): SDL_GPU draws a frame
  from what the game hands over (its sprite list as instanced tiles, its scroll layers and palettes in shaders), and
  every frame is the same as the board's, pixel for pixel, in every CPS-2 game compared (`--video gpu-check`). The game
  does not show it yet. Nothing changes in play.
- **The picture drawn a frame at a time, as the GPU will** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): drawn from
  what the game hands over, with its writes to its maps put in at the line they came before, every frame is the same as
  the board's in every CPS-2 game compared. Nothing changes in play.
- **The picture drawn from the game's level, with widescreen** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): the
  renderer that draws only from what the game hands over now follows what a game's sources set on the picture (the
  wider picture, its moved layers and objects, hidden and marked objects), and is the same as the board's, pixel for
  pixel, with widescreen on in every game that has it. The plan for drawing it on the GPU is written. Nothing changes in
  play.
- **The picture drawn from the game's level, checked** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): a renderer that
  draws only from what the game hands over (its palettes, its sprite lists, its layers' registers line by line) gives
  the same picture as the board's, pixel for pixel, on every line compared, in every CPS-2 game but Vampire Savior
  Definitive (which draws from a second set's graphics). It is laid out the way the GPU renderer to come will draw.
  Nothing changes in play.
- **The picture at the game's level in every CPS-2 game**: the palette's uploads, the object lists and the layers'
  registers, checked against the board's, now in all 21 CPS-2 games of the collection. Nothing changes in play.
- **The picture at the game's level: the layers' registers** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): where the
  game's scroll layers are, where each is scrolled to, the row scroll and the layers' order, as the game sets them,
  are checked against the board's on every line drawn, in the same eight games. Nothing changes in play.
- **The picture at the game's level: the object list** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): the list of
  sprites the game hands the board each frame is now known at the game's level and checked against the board's, every
  frame, in the same eight games. The toolkit's hooks gained a kind that only looks (a watch), which leaves the
  translated code's blocks, and so the game's timing, exactly as they were. Nothing changes in play.
- **The picture at the game's level, begun** ([docs/NATIVE_VIDEO.md](docs/NATIVE_VIDEO.md)): the inventory of how the
  games hand the board their pictures, the native interface they are to hand them to instead, and its check
  (`--video check`); the palette's upload is native in eight games, one or two of each family of Capcom's video code
  (Alpha 2, Vampire Savior, Darkstalkers, Marvel Super Heroes, Marvel Super Heroes vs. Street Fighter, Super Street
  Fighter II Turbo, Alien vs. Predator, Giga Wing), written once in the toolkit. Nothing changes in play.
- **Kinds of games in the launcher**: the sidebar groups the beat-'em-ups (Alien vs. Predator, Cadillacs and Dinosaurs,
  The Punisher) and the shoot-'em-ups (Giga Wing) as it groups a series.
- **Giga Wing's practice**: begun at the last stage's boss it now starts the Medallion's fight (it ran on to the end
  credits); the summary after a boss is no longer replaced by an empty one, and a stage's summary counts the whole
  stage; the cheats work in practice. Practice has a page of its own: [docs/PRACTICE.md](docs/PRACTICE.md).
- **Board and Cheats choices from a game's `game.cfg`** (#163): a game can name its board's DIP switches
  (`board_option_N`) and cheats that write to the work RAM (`cheat_N`, if wanted only while a value holds) in its
  `game.cfg`. They go on the same Board and Cheats pages, into the same settings and the launcher's list as the
  features a game's sources register; a name both give stops the game with a message. `tools/check_config_features.py`
  checks the reading of them without a game. A game that declares none runs as before.
- **The classic CPS-1 board** (#163): `board = cps1-classic` is the CPS-1 before QSound: the 68000 at 10 or 12 MHz
  (`cpu_clock`), its DIP switches (`dip`), the graphics mapper (`gfx_map`), program files of words high byte first
  (`/be`), graphics files joined in groups (`+`), and its sound, the Z80 with a YM2151 ([ymfm](third_party/), the
  second named exception of rule 4) and an OKI MSM6295, all of it in the save state (version 10). The CPS-1 games
  with QSound and the CPS-2 games play as before.
- **Street Fighter II: Champion Edition, Street Fighter II: Hyper Fighting and Ghouls'n Ghosts** (#163): the first
  classic CPS-1 games, with their music (and the Street Fighter IIs' voices), the Board page and cheats from their `game.cfg`, and input
  movies for the checks. Ghouls'n Ghosts is the collection's first platformer. Their picture is drawn from the native
  records and on the GPU too, the graphics mapper through a table (`GfxTable`), each checked the same as the board's.
- **Giga Wing** (`gigawing`, USA 990222; the Asia, Hispanic and Brazil sets of the same date play too), the
  collection's first shoot-'em-up, with a shooter's modes in a new part of the toolkit (`shmup/`): **practice** at any
  stage or straight at its boss, with the fighter, ships, bombs and power chosen, put back as it began with one button
  and the last attempt replayed; its aids (the ships' true hit boxes, the points of the enemies' shots and their
  bodies, a scoring readout, a summary at each boss and stage end); a **score attack**, a **caravan** of two, three or
  five minutes and a **boss rush**, each keeping its best score; a stage viewer and attract mode. Also free play, start
  at stage, the board's settings, cheats (infinite ships, infinite bombs, invincibility), the music's names and online
  play.
- **Street Fighter Alpha 3's Regulation on the Board page**: the board's blood setting, red (off, as in Japan) or
  white (on, the other regions' boards); found from notes the HSFA project shared.
- **Hyper Street Fighter II: The Anniversary Edition** (`hsf2`, USA 040202; the Asia and Japan sets of the same date
  play too): every character as they were in World Warrior, Champion Edition, Hyper Fighting, Super and Super Turbo,
  against each other, with everything the other fighting games have: training mode, the alternative modes (attract
  mode, the stage and model viewers, survival, endless battle, ring out, the tag team battle), widescreen, custom
  colours and the colour editor, Akuma without a code, the board's settings, cheats and online play. The program grew
  out of Super Turbo's, and the port carries what was found there over by lining the two programs up instruction by
  instruction.
- **`check-release` passes for every game** (#190): Street Fighter Alpha, Alpha 2 and Super Street Fighter II Turbo
  failed it, by design: the build with no translated code takes interrupts between instructions and translated code
  between blocks, and in those games that moves the random number and the ladder parts. It now compares that build,
  frame for frame, with the translated build run with `--cpu interp`, and the translated build with `--cpu blocks`;
  the games' `release_allowed` is gone.
- **Widescreen stays inside each stage's art** (#239, part of #116): in every fighting game the wide picture no
  longer shows past what the board shows of a stage, at either end. The camera stops a little sooner where a stage's
  own plane or floor would run out (by up to 36 pixels, measured stage by stage), and backgrounds that scroll slower
  than the camera are drawn a little slower still, so they reach their own ends just as the camera does; with
  invisible walls the view stays on the art. In the Marvel games (Marvel Super Heroes, X-Men vs. Street Fighter,
  Marvel Super Heroes vs. Street Fighter, Marvel vs. Capcom) the camera now stops short of the ends on every stage, so
  the fighters no longer walk out of the picture. `tools/stage_ends.sh` measures it, and each game's
  `check-widescreen` fails on any column shown past the art.

## 1.3.0

**Two more Darkstalkers games and The Punisher**: Darkstalkers: The Night Warriors and Night Warriors: Darkstalkers'
Revenge, with training mode, widescreen and the alternative modes, and The Punisher, the second CPS-1 beat-'em-up.
Vampire Savior Definitive's Donovan, Phobos and Pyron work again (they were broken in every download since 1.0.0), and
with the first Darkstalkers' or Street Fighter Alpha 2's set, Definitive fights on their stages too. Also VSync,
screenshots (F12), updating on Android from inside the app, and ROM sets in folders with accents on Windows.

- **Every game's songs, listed** (#234): [docs/SONGS.md](docs/SONGS.md) names each song a custom soundtrack's files
  can replace, game by game, without starting the game first (`--list-songs` prints one game's; `tools/songs.py`
  writes the page). Super Street Fighter II Turbo's second version of each stage's tune is now described as what it
  is: the faster one, once a fighter's health is down to a third (`ryu_later`).
- **Vampire Savior Definitive's Donovan, Phobos and Pyron work again** (#230): since 1.0.0 the downloads gave them
  another character's moves (Victor's, for Donovan) and the game started over a few moves into the fight. The build
  made its map of Vampire Savior 2's code once, on a fresh tree's first pass, before the game's code had been found, and
  never again; it is now made again whenever the game's entries grow, and the release build stops if it is old.
- **ROM sets in a folder named with an accent on Windows** (#223): a set in a folder such as `Jogos\Ação` is found and
  starts. So are the launcher beside it, and your saves, save states, screenshots and settings when your Windows user
  name has one (João, say). The ROM reader opens files by their wide names on Windows, and the launcher keeps every
  path as UTF-8 (recomp-common #53).
- **Updating on Android from inside the app** (#211): the update card's **Update** downloads the new version's APK,
  checks it against the release's `SHA256SUMS.txt`, and opens Android's installer, which asks you to confirm and
  installs it over the app: settings, saves and ROM sets stay. The first time, Android's Settings open for you to allow
  CPS-2 Recomp to install apps (`REQUEST_INSTALL_PACKAGES`); come back and the installer opens. **Install** opens the
  installer again if you said not now (recomp-common #52).
- **The first Darkstalkers' stages in Vampire Savior Definitive**: with Darkstalkers' set (`dstlk`) too, its twelve
  stages and their music, shown as that game shows them (its board runs unseen beside Definitive's, its camera where
  Definitive's is, the fighters drawn over it). An option puts each match on the opponent's Darkstalkers stage, where
  it has one; training and the stage viewer have them by name. **Street Fighter Alpha 2's eighteen** too, with its set
  (`sfa2u`), by name. The toolkit runs other games' boards beside a game's (`game.cfg`'s `guests`, `runtime/guest.h`,
  `--guest ID=PATH`), and shows their stages behind its fighters (`fight/guest_stages.h`): each other game is described
  once, by its port's facts (`games/<id>/guest.h`).
- **The Punisher**, set `punisheru` (USA 930422): the second CPS-1 game, a beat-'em-up for two players (the Punisher
  and Nick Fury), with what Cadillacs and Dinosaurs has: free play (the board's own), a stage to start at, attract
  mode, score attack, the stage and model viewers, the cheats, the Board page and the music's names. The toolkit's
  CPS-1 board now reads program files that come in pairs of bytes, and gives the ID the CPS-B chip has, which this
  game checks as it starts.
- **Darkstalkers: The Night Warriors** (#215), set `dstlk` (Europe 940705): the first Darkstalkers game, built from
  Night Warriors' sources (its program is the one Night Warriors was made from), with everything Night Warriors has:
  training mode, the alternative modes, the colour editor, widescreen, the zoom, Huitzil and Pyron at a switch, the
  Board page and the music's names.
- **Night Warriors: Darkstalkers' Revenge** (#215), set `nwarr` (Europe 950316): the second Darkstalkers game, with its
  own sources (its program is not Vampire Savior's). Training mode, attract mode, the stage and model viewers, the
  colour editor, survival, endless battle and ring out, widescreen with invisible walls, the camera zoom, Huitzil and
  Pyron at a switch, the Board page and the music's names.
- **VSync** (#185): a Display option (off unless chosen) that shows each picture at the screen's refresh, so it never
  tears. The game keeps the board's pace, so now and then a frame stays up one refresh longer.
- **Screenshots** (#31): F12 saves the picture as shown (readouts included, without the zoom) to `screenshots/` in the
  game's folder, and says so at the bottom of the screen.
- **More controllers** (#213): a controller SDL doesn't know as a gamepad, such as an arcade panel that isn't an
  XInput one, can be given its mapping in a `gamecontrollerdb.txt` (SDL_GameControllerDB's file) beside the programs
  or in the launcher's folder; the launcher and the games read it when they start (recomp-common #50).
- **X-Men: Children of the Atom starts on Windows** (#212): its folder for settings and saves was named after the game,
  and Windows takes no colon in a folder's name, so the game never started (error 267). On Windows the folder is now
  *X-Men - Children of the Atom*; elsewhere nothing changes (recomp-common #49).
- **Online play behind a proxy on Windows** (#194): the launcher and the games now use the proxy set in Windows' proxy
  settings (where Clash, v2rayN and the like put theirs) to reach the online service and the updates, unless
  HTTPS_PROXY or HTTP_PROXY is set already (recomp-common #49). The matches themselves still go straight between the
  two games.
- **Android says when a new version is out** (#209): the launcher checks the releases as on the other systems, and a
  newer one gets the update card (and the Games row's dot) with **Download**, which opens the release's APK: open
  the download and Android installs it over the app, your settings, saves and ROM sets kept (recomp-common #45).

## 1.2.0

**Online**: chat with the other player during a match, both players' names on the screen, and host a match from a
game's own menu while you go on playing it alone until someone joins. The launcher's Online page comes second and
shows what's worth a look (a match you can join, an invitation, players in the waiting room, a new version), and the
in-game menu is shorter. Online play from an Android phone works now. Both players need this version (online protocol
6).

![Chat and names in an online match of Street Fighter Alpha 3](https://raw.githubusercontent.com/tmcleroy/cps2recomp/pr-assets/pr-assets/online-chat/chat.png)

- **Chat in a match** (#196): press T, a gamepad's right stick click or the touch screen's Chat button, type, and press
  Enter, on a keyboard or the system's own on-screen keyboard (Steam Deck, Android). How to chat is on the screen as a
  match begins and while you type. Chat goes straight between the two games, never through the online service.
- **Names in a match**: each player's name, as set on the launcher's Online page, under their life bar (Hide names,
  on the Online page, hides them). The launcher gives the player's name to Join too (recomp-common #43).
- **Host from the game**: the in-game menu's Online page has **Host a match**. Your game stays your own while you
  wait (modes, training, cheats, the menu, save states), with HOSTING and the match's code at the bottom of the screen
  and the match in the lobby under your name. When someone joins, the game starts over for the match; afterwards it's
  your own again, still hosted. The row again (Stop hosting) stops it.
- **The launcher's Online page** is second, after Games (recomp-common #40), and goes open matches, waiting room,
  hosting a match, then the settings for a match. An invitation, matches you can join, the waiting room while someone
  is in it and a new version stand out; a new version also puts a dot on the Games row and a card at the top of the
  Online page (recomp-common #42).
- **A shorter in-game menu**: it starts with its Online, Display and Game pages, and Game has the speed, Mute (Off or
  On, rather than Sound: On or Muted) and the Board, Cheats and Sound pages (recomp-common #44).
- **No zoom online**: in an online match both players see the whole picture, as the board shows it.
- **Online from an Android phone**: joining or hosting a match said "Couldn't reach the online service": the game
  asked for the system's curl, which Android hasn't. It now asks through the app, as the launcher does.

## 1.1.0

**Android**: an app of the launcher and every game for 64-bit ARM phones and tablets, with touch controls drawn
beside the picture. **Another game**: X-Men: Children of the Atom, eighteen in all. **Online** works across a game's
regions, with a waiting room and invitations. And thirty-two more regions' ROM sets play.

- **The launcher is dark in Steam's Gaming Mode**, as Steam is: dark unless the system says light (recomp-common #39).
  It was always light on the Steam Deck and Steam Machine, which have no desktop there to say.
- **The touch controls step aside**: with no finger on the screen for five seconds they are no longer drawn, and the
  picture is whole again; a touch brings them back (and presses what is under it, as when they are shown).
- **Another game: X-Men: Children of the Atom** (`games/xmcota`, issue #135; ROM set `xmcota`, *X-Men: Children of
  the Atom*, Euro 950331, the parent set and the last revision, which Fightcade plays; `xmcotah` and `xmcotab`, the
  same release's Hispanic and Brazil sets, play too). Capcom's first Marvel fighting game, on the toolkit's Marvel
  engine (`fight/marvel.h`) as Marvel Super Heroes is, with everything the other fighting games have: training mode
  (with the X-Power gauge kept full), the alternative modes (attract mode, the stage and model viewers, survival,
  endless battle, ring out), widescreen and invisible walls, custom colours and the colour editor, the hidden
  characters with no code (Start held as a character is chosen: light punch Juggernaut, medium punch Magneto, hard
  punch Akuma), free play, straight to the title, the board's settings, cheats and a custom soundtrack with its music
  named ([its progress](games/xmcota/PROGRESS.md)).
- **The Marvel engine** (`fight/marvel.h`) takes the first game of the engine as it is: a frame of another layout
  (`frameTimeAt`, `framePictureAt`, `framePictureMask`), an attack's phase in other bits (`attackPhaseMask`), a camera
  that each stage's routine keeps between its ends itself (`keepCameraPlaces`, each with where the stage's code goes
  on), and a camera whose step down goes by a way of its own (`cameraWayDown`). The other Marvel games describe none of
  these and run as before.
- **Online across regions**: two players with different regions' sets of a game (`mvsc` and `mvscj`, say: the sets
  `other_set` lists) play each other, as the host's region. A game's `online_words` lists the words of the program
  where its sets differ as the game reads them (the region, the checksum, Super Turbo's revised tables, the bytes a
  ROM check adds up, data read past a table); the host sends its values there with its state and the joining side
  takes them for the match (protocol 5). The build hash, which the hello and the online service compare, is now the
  game's own set's (as built), not the player's. The `region_at` hook reads the program as it runs and is always
  there (a game's own set unchanged: the same `--hash-log`). `JOIN_ROM=<set> make check-online` checks it.
  Best effort: a word the list lacks stops the match as a desync does.
- **Android** (issue #104): `CPS2Recomp-android.apk`, the launcher and every game in one app for 64-bit ARM phones and
  tablets (Android 9 and later, Vulkan). The games show a stick, their buttons, Coin, Start and Menu on the screen,
  beside the picture (`port/touch.cpp`; a gamepad hides them), and Back opens the in-game menu. The launcher's
  **Add ROM sets…** copies the sets chosen with the system's picker into the app's folder, which a computer sees over
  USB. Each game is a library run in a process of its own (`android/`, `tools/release/android.sh`, `make android`),
  so the Multi game page hands from one game to the next as elsewhere; online play works with any other system.
  The Display page's shaders work there too, through OpenGL ES 3 (librashader built for Android by
  `tools/librashader.sh --android`; the presets unpacked by the app). The presenter draws an overlay over the picture
  (`Presenter::SetOverlay`, with or without a shader). recomp-common: the launcher on Android, and the sidebar's list
  scrolled with a finger.
- **Zoom from the menu**: a Zoom row on the in-game menu's Display page (Off, Player 1, Player 2, Both fighters), kept
  in step with the zoom's buttons, in every game that zooms; and on a touch screen a Zoom button, for both fighters.

- **Online asks the service less often**, to stay within its free daily allowance. The launcher's Online page checks
  every 10 seconds, or every 20 while the launcher isn't the window in front (it was every 5), and asks for the waiting
  room and the open matches in one request (`POST /v1/room` with `lobby: true`). A waiting host asks every 2 seconds,
  then every 5 after two minutes and every 10 after ten (it was every second and a half), and has its code again when
  it runs out after 30 minutes instead of asking about a dead one. The lists say "Updates every 10 seconds" and show a
  spinner while they're fetched. The service keeps the lobby in memory, told by each match at most every 10 seconds,
  and keeps a waiting room player or a listed match for 30 and 25 seconds after they're last heard from.
  recomp-common: `RoomCheckIn::lobby`, `Room::matches`.
- **Training mode: Gauge refills** in Street Fighter Alpha 2 and 3, Alpha 2 Gold and the Vampire Savior games (issue
  #174), as the other fighting games have it: both players' super combo gauge (in the Vampire Savior games, their
  special gauges) kept full in a session, for practising supers and combos into them. In Alpha 2 and 3 it waits for a
  Custom Combo to end before filling the gauge again. Alpha 2's Alpha counter dummy now points to it.
- **Play at the top** of each game's page in the launcher, right under its name and the lines about it.
- **Online: a waiting room, with invitations** (#155). The Online page lists the other players whose Online page is open
  and who have a name, and **Invite** hosts a match in the game chosen for one of them (`--net-invite TO:FROM`,
  `--net-invite-name NAME`; the match isn't listed). The invitation waits on their Online page with Accept (joining
  its code), Decline and Block; the host's wait says "Invited NAME", then "NAME declined" or "NAME couldn't be
  invited". "Let others invite me" takes a player out of the room; blocked players see nothing of each other. The
  service (`online/`) has a Room Durable Object, kept in memory, which launchers check in at every five seconds
  (`POST /v1/room`); a player's id is made from a secret only their launcher keeps (`launcher.ini` `[online] room`).
  recomp-common #34: `Collection::room`, `Online::invite_argument`.

- **The launcher keeps a series' games together**: the Street Fighter Alpha games, the Darkstalkers games and the
  Marvel games are each one row in the sidebar that opens to show them, with a page of their own to play any of them
  (recomp-common: `CollectionGame::series`). A game's series is `series` in its `game.cfg`; Super Street Fighter II
  Turbo is in Street Fighter II, a row of its own until another version comes.
- **Online: arcade while waiting** (#159). A switch under Host a match, on the Online page and a game's Online card
  (recomp-common #32, `--net-arcade`), lets the host play the game alone until someone joins. The match's code and
  "WAITING FOR A CHALLENGER" are said at the bottom of the screen. The one who joins is sent the game as it is then,
  rather than from the board's reset, and presses Start to challenge (protocol 4: the welcome says whether the host's
  player is in already). A player who comes and goes quiet before the match begins is let go after 5 seconds.
  `ARCADE=1 make check-online` checks it.
- **Other regions' ROM sets** (issue #161): 32 more sets play, the same release of a game sold in another region, whose
  program is the game's own code with another region in it. Each plays as the board does in its region (its warning
  screen, its names): Marvel vs. Capcom's `mvscu`, `mvscj`, `mvsca`, `mvsch`, `mvscb`; Marvel Super Heroes' `mshu`,
  `mshjr1`, `msha`, `mshbr1`; MSH vs. SF's `mshvsfu1`, `mshvsfj2`, `mshvsfh`, `mshvsfa`, `mshvsfb1`; X-Men vs. SF's
  `xmvsfur1`, `xmvsfjr2`, `xmvsfar1`, `xmvsfh`; Alien vs. Predator's `avsp`, `avspj`, `avspa`, `avsph`; Super Gem
  Fighter's `pfghtj`, `sgemfa`, `sgemfh`; Puzzle Fighter's `spf2ta`; Alpha's `sfzbr1`; Alpha 3's `sfa3`, `sfz3a`,
  `sfa3h`; and Super Turbo's `ssf2ta` and `ssf2xj` (a later Japanese revision whose code is the same). Every clone set
  in MAME's driver was compared with the game's own, deciphered, word by word; the rest are other revisions. A game's
  `game.cfg` lists them (`other_set`), and `region_at` where the region is in an instruction rather than the header
  (the port gives the variable the set's own value); the launcher finds them by name and says which it found.
  `docs/TOOLKIT.md` has how a set is found to belong.
- **CI is quicker**: SDL 3, librashader and the shader presets are built once and kept between runs (by the scripts
  that make them), the compiler's objects too (ccache); a pull request's Mac build is Apple silicon alone
  (`MAC_ARCHS`); a change of words only (the README, `docs/`) runs the audit and builds nothing; and a pull request's
  older run stops when a newer commit comes.

## 1.0.0

The first full release, no longer a beta. **Online play** for every game: rollback netcode, matches hosted with a code
or listed in a lobby, joined from the launcher's new Online page, with the ping and win streaks on screen and a
dropped player let back in. **Three more games**: Street Fighter Zero 2 Alpha, Marvel Super Heroes vs. Street Fighter
and Marvel vs. Capcom, seventeen in all. And a much shorter README, with a page for each big feature.

- **Online: both players on the same version.** The launcher shows its version at the top of the sidebar; an open
  match says its host's version, and one on another version is greyed and can't be joined (recomp-common #31); the
  service refuses a join from another version, and the games' handshake does too (protocol 3, the version in the
  hello: `RECOMP_VERSION`, from `VERSION`).
- **The README, much shorter**, with a page for each big feature: `docs/TRAINING.md`, `ONLINE.md`, `MODES.md`,
  `PICTURE.md`, `SOUNDTRACK.md`, `LAUNCHER.md`, with screenshots (the Alternative modes menu, survival, ring out, the tag
  team battle, the stage viewer, the launcher's Games, Features, Multi game and Online pages, taken anew). **The lobby
  follows your name** (recomp-common #30): with Your name set, a match you host is listed; without, it's joined only by
  its code. The Online card's separate switch is gone.
- **Another game: Marvel vs. Capcom: Clash of Super Heroes** (`games/mvsc`, issue #135; ROM set `mvsc`, *Marvel Vs.
  Capcom: Clash of Super Heroes*, Europe 980123, the parent set and the one competitive play uses), the last Marvel game
  on the board, made from Marvel Super Heroes vs. Street Fighter's program and on the same shared engine
  (`fight/marvel.h`), with nothing new needed in it. The game as the board plays it, translated whole (its 68000 program,
  and its sound program, Capcom's driver 1.30) and checked, with everything the other Marvel games have: a **training
  mode** (hit boxes, frame data, its meter and log, input display, combo readout, health, gauge and partner refills, a
  dummy that records, replays and guards, start over, any of the ten stages), the **alternative modes** (attract mode
  three ways, the stage viewer and its infinite stage, the model viewer, the colour editor, survival, endless battle,
  ring out), **tag-team co-op and 2 vs 2** for up to four people, **widescreen** and invisible walls, the **zoom**,
  **custom colours** (files, PalMod's mvc.06a, the editor), the **hidden characters** with no code (Start held as War
  Machine, Hulk, Venom, Chun-Li, Morrigan or Mega Man is chosen: Gold War Machine, Orange Hulk, Red Venom, Shadow Lady,
  Lilith, Roll), and the features every game has: free play (the game's own), straight to the title, the board's
  settings (the Board page, with its Mode select and Flickering), cheats, save states, run-ahead, arcade timing and a
  custom soundtrack (its music named) ([its progress](games/mvsc/PROGRESS.md)).
- **Another game: Marvel Super Heroes vs. Street Fighter** (`games/mshvsf`, issue #135; ROM set `mshvsf`, *Marvel
  Super Heroes Vs. Street Fighter*, Europe 970625, the parent set and the one competitive play uses), X-Men vs. Street
  Fighter's sequel, on the Marvel games' shared engine (`fight/marvel.h`). The game as the board plays it, translated
  whole (its 68000 program, and its sound program, Capcom's driver 1.31) and checked, with everything the other Marvel
  games have: a **training mode** (hit boxes, frame data, its meter and log, input display, combo readout, health and
  gauge refills, the partner refilled too, a dummy that records, replays and guards, start over, any of the twelve
  stages), the **alternative modes** (attract mode three ways, the stage viewer and its infinite stage, the model viewer,
  the colour editor, survival, endless battle, ring out), **tag-team co-op and 2 vs 2** for up to four people,
  **widescreen** and invisible walls, the **zoom**, **custom colours** (files, PalMod's mvs.06a, the editor), the
  **hidden characters** with no code (Start held as Captain America, Spider-Man, Blackheart, Zangief, Sakura, Dan or
  Akuma is chosen: U.S. Agent, Armored Spider-Man, Mephisto, Mech-Zangief, Dark Sakura, Shadow, Cyber-Akuma), and the
  features every game has: free play (the game's own), straight to the title, the board's settings (the Board page,
  with its Mode select), cheats, save states, run-ahead, arcade timing and a custom soundtrack (its music named)
  ([its progress](games/mshvsf/PROGRESS.md)).
- **The Marvel engine takes a game that keeps a tag team's characters in records of their own** (`fight/marvel.h`,
  with `playerAt` in `fight/session.h`, `fight/alternative.h` and `fight/battle.h`): Marvel Super Heroes vs. Street
  Fighter does not swap the records at a tag, as X-Men vs. Street Fighter does, but keeps which is on point; and a
  camera whose step works on a copy of its place (`cameraWorkX`/`Y`), kept between its ends in two pieces. The frame
  copy X-Men vs. Street Fighter and its sequel share is the toolkit's (`marvel::CopyFrameBoxSets`). Marvel Super
  Heroes and X-Men vs. Street Fighter run exactly as before (the same hash logs over their ladders and every mode).
- **Street Fighter Zero 2 Alpha** (`games/sfz2al`, the set `sfz2al`, Asia 960826, #135): Alpha 2's later revision,
  the one played online, with the EX forms of Ryu, Ken, Sagat, M. Bison, Zangief and Dhalsim, Evil Ryu and the
  classic Chun-Li. It builds Street Fighter Alpha 2's sources, as Vampire Savior 2 builds Vampire Savior's, so it has
  everything that port has: the training mode with every aid, attract mode, the stage and model viewers, the colour
  editor, survival, endless battle (and the Multi game page), ring out, the tag team battle with the CPU tagging and
  coached, the CPU's scripts as readable C++, widescreen and invisible walls, the zoom, the hidden characters at a
  switch, the board's settings, the music's names. Alpha 2's sources now name their places through `At()` and
  `AtA5()` (Alpha 2 itself plays the same, frame for frame); this game's `family.h` says where each is here and what
  differs: the characters with Super Street Fighter II's ways (a byte of the player's, not two numbers), a stun's
  length, the gauge for a knock-down, pushing apart, the hit test's attack box, M. Bison's and Chun-Li's other forms
  and the rest, each checked by the rewrites' check on this game's own code. How a place is looked up is one piece of
  the toolkit now (`runtime/places_in.h`), for Vampire Savior's family too.
- **Online: win streaks.** In the fighting games, "STREAK N" under a side's life bar once it has won two or more
  matches in a row against the other player (counted when both have pressed Start; a match is won with
  `battle::Description::roundsToWin` rounds, 2 unless a game says: X-Men vs. Street Fighter's tag match, 1). The round's
  result comes from the fighting toolkit (`battle::RoundResultNow`); each is counted once, a second's quiet before
  the next, so a frame rollback runs again is not counted twice. Both machines count alike.
- **Online: the cheats are off during a match**, on both sides (no damage for the host's player made it no match);
  the host's Game and Board features still carry over. **Join with a code** on the launcher's Online page: a code for
  a match in any of the games, Join; the service says which game it is for (`GET /v1/code/CODE`) and the launcher
  starts that one (a game whose ROM set isn't added is said, with Add…). The game sends its name and protocol to the
  service with every match now, not only a listed one.
- **What online play needs of every game, written down and checked**: `docs/TOOLKIT.md`'s "Online play: what every
  game must keep to" (everything a game's sources keep between frames in its save state; play-changing features in
  Game, Board or Cheats), pointed to from `CONTRIBUTING.md` and `docs/RELEASING.md`; a release's checks
  (`tools/release/checks.sh`) run `check-rollback` and `check-online` for every game.
- **Online: the ping and the input delay, each a switch** (each player's own), on the launcher's Online page under In
  a match and on the Features page (their category, Online): **Ping** (on in Enhanced) and **Input delay** ("DELAY 2",
  off unless chosen). The leave prompt: in a match, Esc (or the menu's button) asks **Leave the match?** over the game,
  which goes on; Confirm leaves, Back stays (drawn by the port, over the readout, which the fighting games' sources
  set every frame). The Online page shows Open matches first. **PRESS START TO JOIN**
  at the bottom until this side's player has pressed Start in the match. On the Online page, matches in a game whose
  ROM set isn't added are greyed, with **Add…** to choose it, and those of a game this launcher hasn't are greyed too.
- **The launcher's Online page**: after Multi game in the sidebar, every game's open matches in the lobby, each with
  its game and Join, and **Host in the lobby** in any of your games, under your name (recomp-common's
  `Collection::lobby`). The service keeps one lobby for every game now: `GET /v1/lobby?protocol=N` lists them all,
  each with its game; `GET /v1/lobby/GAME` still lists one game's.
- **Online: the wait said in short lines**, the match code on a line of its own in green and "Listed in the lobby"
  under it (a readout line can now have a colour: `HudLine`'s `r`, `g`, `b`). The one long line flickered: with its
  dots it grew wider than the picture, and a line wider than the picture is not drawn.
- **A lobby for online play** (opt-in): on the Online card, **List my matches in the lobby** and **Your name**; a
  listed host's match shows under **Open matches** on other players' cards for the same game (and the same protocol),
  to join with a press, until someone has joined it or its host stops waiting. The service keeps each game's list in a
  Durable Object of its own (`GET /v1/lobby/GAME`); the game lists itself with `--net-list` and `--net-name NAME`.
- **Only the games you have**: a switch on the launcher's Games page (once a game is set up; off unless you switch it
  on) leaves the games you have not set up out of the Games page, the Features page (their features, and their names
  in its notes) and the Controllers page, for a player who plays one or two of them. **Choose folder…** still finds
  the rest. (recomp-common: a collection's `[games] installed_only`.)
- **Online: the ping on screen, and coming back after a drop.** "PING 42 ms" at the bottom all through a match
  (the time there and back, the frame's wait to read a packet taken off), or "WAITING FOR THE OTHER PLAYER" when
  they have been silent a second. When the other side leaves or goes silent, a host's window stays open and waits
  for them again, with the same code (the service gives it back to the host that had it), and a joining side whose
  connection dropped joins again every few seconds until it is back; both then start over from the board's reset.
  Every match now begins with the host's game state sent whole to the joining side (compressed, in pieces, again
  until all have come), so the two begin exactly alike however they got there.
- **Online play with a code, anywhere**: Host gives a match code (`K7Q-M2X`) that the other player types into Join;
  nothing needs forwarding on either router. A small service (`online/`, a Cloudflare Worker) introduces the two:
  each game asks a STUN server what address the internet sees its socket at, the host registers with the service and
  is given the code, and the other player, giving the code, is told the host's addresses and the host theirs; then
  both send to each other's until one answers (UDP hole punching). Nothing of the match goes through the service.
  `--join` takes a code or an address; `--net-service URL` (or `off`). The game asks the service with the system's
  curl, as the launcher's updates do (no console window on Windows).
- **Online play from the launcher**: a game's page has an **Online** card under Play, with **Host** (and the
  addresses this machine can be joined at: the home network's, Tailscale's) and **Join** (the host's address, kept
  for next time). The game's window opens at once and says it is waiting for the other player, or joining the host,
  until the match begins (Esc gives up); a host that does not answer in 30 seconds is said so.
- **Online play, a first version** (#70): `--host [PORT]` and `--join ADDRESS[:PORT]` (after the launcher's
  `--play ID --`) play a match between two machines over UDP, with rollback: each side's own controls held back 2
  frames (`--net-delay`), the other's guessed up to 8 frames and the frames guessed wrong run again unseen and
  unheard (`port/netplay.h`). The two make sure they are the same game and build; the joining side takes the
  host's board settings and the features that change play, for the match only; each side keeps time with the
  other; and every 60 frames they compare a hash of the game, stopping on a desync. The menu, save states, speed,
  run-ahead and the other modes are off during a match. `make GAME=<id> check-online` (`tools/check_online.sh`)
  plays two copies against each other on one machine over a bad connection made up (`--net-fake`), and replays the
  host's record of both players' controls (`--record`) without the network to check the match is what they did
  (`--hash-no-sound`: the state hash without the sound side, as online play's); every game passes.
- **Getting ready for online play** (#70): `make GAME=<id> check-rollback` (`tools/check_rollback.sh`,
  `--rollback-test SEED`) runs made-up play as online play's rollback would, the other players' controls late and
  guessed and the frames guessed wrong put back and run again, and checks that it goes exactly as without. Every
  game passes, with every feature that changes play switched on. A frame run again need not be drawn
  (`Machine::drawing`), which makes a rollback a quarter of the work: on the Steam Deck a rollback of 9 frames
  takes under 12 ms. `--hash-no-picture`: the state hash without the picture.
- **Fixed: widescreen after loading a save state.** The camera's place a frame ago, which the wide picture is drawn
  from, is in the save state (save states are now version 8; older ones still load). Without it the first frame
  after a load was drawn from the camera before the load, and in Vampire Savior, the Marvel games and X-Men vs.
  Street Fighter the players could be kept in by the wrong edge for that frame.
- **Fixed: Puzzle Fighter's "Player 1 wins quickly" after loading a save state** could send its counter gems a
  pair late (or twice): the step it watches is in the save state.
- **Shader and Zoom on the Multi game page**: the Endless battle card has **Shader** (every game through the same
  shader, or each as its own Display page has it) and **Zoom** (**Both fighters**: every game's camera on the two
  fighters from the start, `--zoom 1:3`), for that run only. One shader for every game for good is the launcher's
  Features page's Shader, as before.

- **Zooming with a shader closes in on the monitor**: zoomed, the shader draws the whole picture and the camera
  closes in on what it drew, scanlines, mask and all, sharp, as a camera would on a monitor (it was given the zoomed
  picture, blended up to the board's size, which looked muddy). The readout's panels stay where they are, at their
  size, without the shader.

## 0.4.0-beta.8

Shaders: the Display page's Shader draws the picture through a RetroArch slang preset (CRT, CRT Lottes, CRT Royale,
CRT Guest, CRT Light, four kinds of scanlines, xBRZ, ScaleFX or your own), on macOS, Linux (the Steam Deck and Steam
Machine too) and Windows, with the launcher choosing which the in-game menu goes through. The speed's line at the
bottom goes after a few seconds.

- **Shaders on Linux** (the Steam Deck and Steam Machine too): the Linux releases carry `librashader.so` (built from
  source by `tools/librashader.sh`, now for Linux as well; the build image has Rust) and the presets beside the
  games, so the Display page's Shader is there as on macOS.
- **Shaders on Windows**: the Windows release carries `librashader.dll` (cross-compiled with MinGW-w64 by
  `tools/librashader.sh --windows`, its C++ and GCC runtimes linked in) and the presets beside the games. Every
  system now has the Display page's Shader.

- **More shaders, and only your favourites in the menu**: the Display page's Shader has CRT Light (zfast-crt) and four
  scanlines, light (scanline-fract), strong (sharp-bilinear-scanlines), OSSC (ossc) and dark
  (integer-scaling-scanlines, best with Whole pixels), in place of the one; xBRZ and ScaleFX come after them. On the
  launcher's Features page, under Shader, **In the game's menu** → **Choose** has a switch for each shader: the
  in-game menu's Left, Right and Enter go past those switched off (Off and the one chosen stay). Kept in each game's
  settings.ini, `[menu] display_shader = 1,7` (recomp-common's `kFeatureMenuChoices`, which any long choice can have).

- **Shaders** (macOS for now; #121): the Display page's **Shader** draws the picture through one of RetroArch's slang
  shader presets, by [librashader](https://github.com/SnowflakePowered/librashader) 0.12.1 with OpenGL: CRT
  (crt-geom-mini), CRT Lottes, CRT Royale, CRT Guest (advanced, fast), Scanlines, xBRZ (freescale) and ScaleFX, or Your own,
  the first `.slangp` in `shaders/` beside settings.ini. `--shader FILE.slangp` takes any preset. The picture keeps its
  shape and size; zoomed, the shader is given what the camera sees. The menu is shown without the shader. librashader
  needs the window's own OpenGL, which SDL's GPU API does not hand out, so with a shader the window is an OpenGL
  window; switching to or from Off makes the window again where it is. Without `librashader.dylib`, or with a preset
  it cannot make, the picture is drawn as before (and stderr says why). macOS's OpenGL stops at 4.1, so a preset whose
  shaders need more (crt-geom itself, crt-hyllian) cannot be made there: CRT is crt-geom-mini. The app carries librashader (built from
  source by `tools/librashader.sh`, which needs Rust) and the presets (copied by `tools/shaders.py` from a pinned
  slang-shaders commit, each file keeping its own licence).
- **The speed's line** ("SPEED x1.5", "SPEED 1/2") goes after two and a half seconds, as the zoom's does, and
  comes back each time the speed changes; it stayed at the bottom all the while the game was not at full speed.
  STOPPED and FAST FORWARD stay while they last.

## 0.4.0-beta.7

Two more games, Street Fighter Alpha 3 and Super Street Fighter II Turbo, with what the other fighting games have
(Super Turbo's tag team battle too): fourteen in all. A multi-game endless battle that hands off from one game to the
next. Zoom on one fighter or on both in every fighting game. The CPU now plays the tag style and the ring out itself
in the Vampire Savior games and Alpha 2 and 3, and every Alpha's and Vampire Savior's computer player is readable C++.
Speeds from 1/8 to 8x and Reset all options in the menu, your games in your own order on the launcher, a launcher that
fits a small window, portable mode, and a download for Linux ARM64.

- **Faster speeds, and finer ones**: the menu's Speed goes from 1/8 to 8x in 13 steps, each about 1.4 times the last
  (1/8, 1/6, 1/4, 1/3, 1/2, 3/4, Full, 1.5x, 2x, 3x, 4x, 6x, 8x; - and = step through them). Sped up, every frame's
  sound is played, faster by as much, as slowed it is played slower. `--stats` says the screen's ticks when they
  were not the game's frames.
- **Reset all options**, above Reset game (Reset renamed): every feature back to the launcher's default, the Enhanced
  preset, in settings.ini too, and the speed back to full. The game's own Test menu settings and the controls stay.
- **Street Fighter Alpha's computer player is readable C++** (`games/sfa/src/computer.cpp`), Alpha 2's interpreter
  with Alpha 1's own (one if, fewer waits and tests, one kind of jump, a think time by character), checked call by
  call against the game's code with nothing differing (about 910,000 calls). It plays the ring out as the game always
  has: Alpha 2's tactics for the modes made no difference here CPU against CPU, and the coach did worse.
  `tools/aiscripts.py sfa` prints Alpha 1's scripts (its tables found by `lea (pc)`, its skipping routines' `move.w
  (a0)+,d1` runs counted).
- **A stuck random number in the fighting modes** (survival, the endless battle, the ring out) of Alpha 1-3 and the
  Vampire Savior games: a match begun from the character choice was given a random number of the toolkit's, and 130
  of the 65,536 are ones the game's own routine keeps going round between two (or one), so every choice it made at
  random came out the same. In Alpha 1's ring out the computer then broke in on itself without end, and the game hung
  (1 test run in 36). Now the game's own number is stepped on so many times at random (`Description::randomNext`,
  `battle::CapcomRandomNext`).

- **Zoom** is gentler: the size eases more slowly and never faster than about 0.5x a second going in (1.2x coming
  out), and the camera keeping both fighters in the picture goes closer only when it could go 0.15x closer and eases
  its aim between them, so a fight's every step does not move it (it felt nauseating). A fighter can leave the picture
  for a moment on a quick jump away while it catches up.
- **Multi game**: the rest of the Display page every game has, for the whole run: **Invisible walls**, **Scaling**,
  **Picture shape** and **Window size**, each also "As each game is set" (the default), given after the game's own
  settings as Screen and Picture are, and kept nowhere. In a window, the next game opens where the one before was and
  as tall (the game ending for the next writes its window's place to a file in the temporary folder, which the next
  reads within the minute and removes); it opened where the system puts a new window, so a window moved stayed behind.
- **Zoom on both fighters** in every fighting game: the left stick's click held and the right stick's click (keyboard:
  Left Shift and W) keeps both in the picture, the camera as close as shows both whole (2x at most, the whole picture
  at least): tight when they are close, wide when they are apart, kept inside the stage. Again for the whole picture;
  a shoulder looks at one of them instead. How much room a fighter takes is the game's (`Game::focusLift`,
  `focusTall`; `modes::Focus(place, lift, tall)`): the Vampire Savior games 128 lines tall, Alpha 1-3 112, Super Turbo
  104, Super Gem Fighter 76, the Marvel engine 136. `--zoom 1:3` and `--keys TICK:z2` for tests.
- **Street Fighter Alpha 3's CPU plays the tag style and the ring out itself**, as Alpha 2's and the Vampire Savior
  games' do: its computer player is readable C++ now (`games/sfa3/src/computer.cpp`, Alpha 2's interpreter with Alpha
  3's own: the isms' super combos and custom combos, a throw instruction, cancels), checked call by call against the
  game's code with nothing differing (about 1.45 million calls), and it has the port's tactics for the modes. CPU
  against CPU it won 53% and 64% of ring outs against the game's own play (47% and 53% with nobody playing the mode;
  the coach 53% and 45%). In the tag style it tags only while the other is knocked down: in this game every tag
  costs the side that makes it (the coach's too), and that costs least. `tools/aiscripts.py sfa3` prints Alpha 3's
  scripts, its own instructions named, and `--check` says whether a script has what a skipping routine of its does not
  know inside an if.

- **Street Fighter Alpha 2's CPU plays the tag style and the ring out itself**, as the Vampire Savior games' does: its
  own scripts, run by its interpreter (`games/sfa2/src/computer.cpp`), have three tactics of the port's: out of a
  corner (a throw, a jump over you, a walk out), knocking you over your end (a throw or a sweep), and in the tag
  style backing off and tagging; its own guard on all the while, which the toolkit's coach (now Super Turbo's alone)
  cost it by taking its controls. CPU against CPU it won 64% and 59% of ring outs against the game's own play (53%
  and 47% with nobody playing the mode; the coach 56% and 59%). `ComputerModeOf` says no mode for a game whose
  computer does not play the modes itself. `tools/aiscripts.py` names Alpha 2's jumps' ways as its jump reads them
  (1 forward, 0 straight up, FF back), and the tests of the other's jump with them.

- **Zoom** in every fighting game: Street Fighter Alpha, Alpha 2, Alpha 3, Super Turbo, Super Gem Fighter, Marvel
  Super Heroes and X-Men vs. Street Fighter, as in the Vampire Savior games (the left stick's click and a shoulder;
  the d-pad to frame the fighter; Left Shift, Q, E and the arrows on the keyboard). The toolkit's `modes::Focus`
  (`fight/alternative.h`) gives a game its `Game::focus` from where its fighter stands: only while a round is fought
  and not in the model viewer, looking so many lines above the feet (Alpha 1-3 44, Super Turbo 40, Super Gem Fighter
  28, the Marvel engine 40, for the size of their fighters). Each game's place is its model viewer's with the wide
  picture's columns counted (`widescreen.cpp`); the Marvel engine's is in `fight/marvel.cpp`, from where it puts the
  training mode's boxes, a tag-team game's point characters being its first two records.
- **Zoom**: the camera keeps its fighter in the middle at every size, past the stage's ends too (black there); it
  was kept inside the picture, so near an end the fighter was off to the side, and it trailed a dash. It eases only
  when it changes fighter or size. With the left stick's click held, the d-pad or the stick moves it to frame the
  fighter as the player wants (kept until the zoom is off or looks at the other fighter; `Zoom::Pan`), and the keyboard has the zoom too: Left
  Shift held, Q and E for players 1 and 2, the arrows to move it. Vampire Savior's looks a little lower (44 lines
  up from the feet, not 56), so at 2x the feet and their shadow are in the picture.
- Street Fighter Alpha 2's computer player as readable C++ (`games/sfa2/src/computer.cpp`): the script interpreter
  (ComputerThinks) and the routines the fighters' code calls (Chance, BrokenOff, Reactions, AnswerNow), checked call
  by call against the game's code with nothing differing (about 1.9 million calls, every instruction and test the
  scripts have). The CPU plays as before.
- **Zoom** (Vampire Savior, Definitive, Vampire Savior 2, Vampire Hunter 2): a gamepad's left stick's click held
  and the left shoulder pressed zooms the camera in on player 1's fighter, the right shoulder on player 2's, a size up
  each press (1.25x, 1.5x, 1.75x, 2x, the model viewer's sizes), then back to the whole picture. The camera eases
  from size to size and follows the fighter; "ZOOM 1.5x  PLAYER 1" is said at the bottom for a few seconds, and
  outside a fight the picture goes back to its own size. It is the window's alone: the game, its save states,
  movies and screenshots are as they were. While the click is held the shoulders are not the game's (the right one
  is hard punch), and with a zoom to work the click alone opens the menu when it is let go, not as it goes down.
  The port draws part of the picture larger (the shader's `view`, `port/present.h` `Zoomed`) and the readout's
  panels over it at their own size; a game's sources say where to look with `Game::focus` (`runtime/game.h`;
  `port/zoom.h`). `--zoom SIZE:PLAYER` starts zoomed, for tests and `--present-test`.
- **Multi game**: the **Picture** of every game in a run (widescreen, 4:3, or as each game is set) and a **Window**
  beside Full screen, so a run looks the same from game to game. For that run only: each game's own switches are
  left as they were (`--features` and the games' new `--window` after the launcher's own).
- **Multi game** on macOS: the next game comes to the front. It opened behind the other windows, since macOS brings
  forward only a program started by the one in front; the game ending for the next one hands the front to the
  launcher first (`port/front_macos.mm`), and every game raises its window as it opens.
- `tools/aiscripts.py sfa2` prints Street Fighter Alpha 2's CPU scripts: the same interpreter as Vampire Savior's,
  its own instructions named from its code (a second if with else if, the super combo, the Alpha counter, answers
  picked by where the other's attack reaches), checked against the places the game's interpreter keeps in five runs
  (games/sfa2/PROGRESS.md, "The computer player: scripts").
- **Linux ARM64**: a download for 64-bit ARM Linux (aarch64: ARM handhelds, single-board computers, ARM
  Chromebooks' Linux), `CPS2Recomp-linux-arm64.tar.gz`, beside the x86_64 one, and its launcher updates itself from
  `update-linux-arm64.txt` (issue #99). CI builds and starts it on an ARM64 runner. (`tools/release/linux.sh` builds
  for the processor it runs on; `tools/release/all.sh` makes it in an ARM64 build image.)
- **The Vampire Savior games' CPU plays the tag style and the ring out itself** (Vampire Savior, Definitive, Vampire
  Savior 2, Vampire Hunter 2): its own scripts, run by its interpreter (`computer.cpp`), have three tactics of the
  port's, chosen in its own way as the fight calls for them: out of a corner (a throw that sends you behind, a jump over
  you, a walk out), knocking you over your end (a throw or a sweep), and in the tag style backing off and tagging. It
  keeps its own guard all the while, which the toolkit's coach (still Alpha 2's and Super Turbo's) cost it by taking
  its controls. CPU against CPU it won 64-66% of ring outs against the game's own play (the coach: no gain on the same
  runs). `battle::Description::computerPlaysModes` and `ComputerModeOf`, `ComputerBack`, `ComputerTagWanted`,
  `ComputerSkill`, `ComputerAsksTag` (`fight/battle.h`). `tools/aiscripts.py` reads a normal's button and strength as
  the game does (it had them a bit off: the throws are heavy and medium punches).
- Street Fighter Alpha 3's widescreen is on in the alternative modes' fights too (survival, the endless battle, the
  ring out, the tag team battle), as in Alpha and Alpha 2; only arcade, versus and training had it (issue #109).
  Alpha 2's README said its modes were 4:3; they were already wide.
- **Multi game**: in its endless battle, **N** (or a gamepad's left shoulder) fades out to the next game, and **F** (or
  the left trigger) held runs the game four times as fast, without sound ("FAST FORWARD x4" at the bottom); each only
  when the player has not given it to the game. The Multi game page lists them under While it plays, and in Now
  playing (recomp-common: `MultiButton`). (`port/frontend_sdl.cpp`, `Port::hurry`, `runtime/game.h` `AskNextGame`.)
- The ring out shows its score (Ring outs: N) at the top all the while it plays, as survival does, not only when it
  is over.
- **The Vampire Savior games' computer player is readable C++** (`games/vampire_savior/src/computer.cpp`): the
  interpreter of its scripts (choosing a plan, a tactic, a reaction; the instructions and the if's tests; each
  instruction looked at frame by frame until it is over) and fourteen routines the fighters' own code calls in it,
  about 1,900 instructions of the game's. Each is checked call by call against the game's own code, in Vampire
  Savior, Definitive, Vampire Savior 2 and Vampire Hunter 2 (the last two's code differs in four places, which their
  `family.h` names), over the computer's movies, the attract mode's fights and ladders at levels from lowest to
  highest. Nothing plays differently: it is the ground for a computer that plays the alternative modes itself.
- **Another game: Street Fighter Alpha 3** (`games/sfa3`; ROM set `sfa3u`, USA 980904, the last revision and the one
  tournaments and Fightcade play; issue #89). The game as the board plays it, translated whole (its 68000 program and
  its sound program, Capcom's driver 1.71) and checked, with everything Street Fighter Alpha 2's port has: a **training
  mode** (hit boxes and the throw range, frame data, its meter and log, input display, combo, stun and custom combo
  readouts, fixed damage, health refills, a dummy that records, replays, guards high or low as each attack needs, Alpha
  counters, techs throws, rises quickly, mashes out of stun or is played by the game's own computer player, start over,
  any of the 26 stages), the **alternative modes** (attract mode three ways, the stage viewer and its infinite stage,
  the model viewer, the colour editor, survival, endless battle, ring out, the **tag team battle** in the knock-out and
  the Marvel-style tag style, co-op and 2 vs 2), **widescreen** and invisible walls, **custom colours** (files, PalMod's
  sz3.09c, the editor, a set for each ism and button), the **hidden characters** with no code (Start held as you choose
  M. Bison, Cammy or Rose: Balrog, Juni, Juli), and the features every game has: free play (the game's own), straight
  to the title, the board's settings (the Board page: difficulty, damage, timer and game speed, the rounds for one and
  two players, event, join-in, continue, demo sound), cheats (no damage, full gauge and no stun for each player,
  one-hit knockouts, infinite time), save states, run-ahead, arcade timing and a custom soundtrack (its music named)
  ([its progress](games/sfa3/PROGRESS.md)).
- The custom soundtrack takes `musicBelow` for a sound program whose songs do not say which are music (driver 1.71's).
- Widescreen's holes (where no plane is painted) are filled from the stage alone, before the objects are drawn: a
  fighter or the panel beside one is no longer mirrored into it.
- **Multi game**: a new page of the launcher's, for modes that play several games one after another. Its first,
  **Multi-game endless battle**, goes through every stage of a fighting game with the game playing both fighters,
  then does the same in the next game, and round again: the player chooses which games (any of the eleven fighting
  games), their order (the sidebar's or shuffled), the stages' way (Shuffle: in turn at random, each fading into the
  next after 30 seconds to 5 minutes; Scroll: going by in order, slow, medium or fast) and full screen. A game is
  started with `--multi endless:...` and ends with exit code 3 when its last stage is done (`runtime/game.h`,
  `MultiGame`, `EndProgram`); quitting it stops the run. (recomp-common: `Collection::multi`.)
- **Another game: Super Street Fighter II Turbo** (`games/ssf2t`; ROM set `ssf2xjr1`, *Super Street Fighter II X:
  Grand Master Challenge*, Japan 940223, the revision tournaments and Fightcade play; issue #88). The game as the board
  plays it, translated whole (its 68000 program, the characters' code past the first megabyte too, and its sound
  program, Capcom's driver 1.04) and checked, with everything the other fighting games have: a **training mode** (hit
  boxes, frame data, its meter and log, input display, combo and stun readouts, health and gauge refills, a dummy that
  records, replays and guards, start over, any of the sixteen stages), the **alternative modes** (attract mode three
  ways, the stage viewer and its infinite stage, the model viewer, the colour editor, survival, endless battle, ring
  out), **widescreen** and invisible walls, **custom colours** (files, PalMod's sfxj.04a, the editor), the **hidden
  characters** with no code (the three punches at once as a character is chosen: Akuma; any two buttons: its old
  version), and the features every game has: free play (the game's own), straight to the title, the board's settings
  (the Board page: difficulty, game speed, continue, demo sound), cheats, save states, run-ahead, arcade timing and a
  custom soundtrack (its music named) ([its progress](games/ssf2t/PROGRESS.md)).
- **Super Street Fighter II Turbo: the tag team battle**, as Street Fighter Alpha 2 and Vampire Savior have it (the
  tag style and the knock-out style, teams of two or three, against the CPU, co-op or 2 vs 2), and the **CPU that
  plays the tag style and the ring out as a person would**: it tags its fighters in, and in a ring out walks its
  opponent to an end and knocks it over, keeping off its own. The input display's directions were mirrored (the
  game's facing byte was read the wrong way round); they are the player's own now.
- The fighting modes (`fight/battle.h`) take `handOver`, for a game whose computer and person work a move under way by
  bytes of their own (Super Street Fighter II Turbo: a fighter changes hands only standing or crouching), and
  `speedWords`, for speeds kept in words rather than longs.
- The fighting modes (`fight/battle.h`) take `ownMaster` for a game that keeps no one byte saying a player is its own
  master (Super Street Fighter II Turbo: several of its states, and guarding only before a hit lands).
- **Your games in your order**: drag a game's row in the launcher's sidebar up or down (or, with a gamepad or the
  keyboard, **Move up** and **Move down** on its page, under Play) to keep the ones you play most at the top. The
  Games page lists them in the same order; it is kept in `launcher.ini` (issue #91).
- **The launcher fits a small window** (issue #73): on a small screen, or with large text, it no longer opens
  bigger than the screen or leaves its rows' words under their buttons. A narrow window has a narrower sidebar
  (long names cut short with "…") and less room round the page, and a row's buttons go under its words when there
  is too little room beside them. The sidebar's list of games scrolls when it is longer than the window (twelve
  games already were at the usual size). The window can be made as small as 600×400.
- The launcher's Games page: the Updates card is at the top, above the games, and each game's **Play** is before its
  **Choose…**, so that a gamepad's ring coming into the row is on Play.
- **The CPU plays the tag style and the ring out as a person would** (Street Fighter Alpha 2 and the Vampire Savior
  games). The game's computer player knew nothing of either: it tagged only when its bar emptied, and fought a ring out
  for damage. Now a side the game plays is coached by the toolkit (`fight/battle.cpp`). In the tag style it tags when
  the one on is low and a partner has more (or has rested), best while the other fighter is down or far off, never just
  out of a hit and not straight after its last tag, and tags in the partner with the most health. In a ring out it
  walks the other towards an end and throws or sweeps it there (a throw held away sends the other on, towards its end),
  and keeps off its own end: it gets out from near it with a jump over the other or a throw that swaps sides, never into
  an attack coming (the game's own guard test; the game's play guards it), and the game's own walk does not take it back
  towards that end (a line in Alpha 2's Walking rewrite, a hook on Vampire Savior's walk). How soon it sees a chance and
  how often it takes one go by the difficulty. Additive in the toolkit (`battle::Description::canAct`, `difficultyNow`,
  `attackComing`; `RingOutMayWalkBack`); with neither mode on, every movie plays exactly as before. For tests:
  `CPS2RECOMP_BATTLE_CPU=1` (both sides the game's, the mode begun again when over), `CPS2RECOMP_COACH`,
  `CPS2RECOMP_COACH_PARTS` and `CPS2RECOMP_BATTLE_LOG`; the numbers are in each game's PROGRESS.
- **Portable mode** (issue #65): an empty `portable.txt` beside the launcher (on macOS, beside the app) keeps
  every game's settings, save states, board memory and logs in `user/` there instead of your user folder, so the
  collection can live on a drive you carry. The first time, the launcher offers to copy what your user folder
  has (copying only: nothing is moved or written over); taking `portable.txt` away goes back to your user folder
  as it was. Updates keep `portable.txt` and `user/`, and a folder that cannot be written to is said, not
  worked around. The Games page's new **Your files** card shows where everything is kept and opens the folder. A
  game's own program, opened by itself, finds the launcher's settings in the same place. (recomp-common
  `src/folders.h`.)
- The release's checks (`tools/release/checks.sh`) stop at once if a game's code has not been found yet (no
  `work/<id>/entries.txt`), where they ran every step before and failed `check` and `check-blocks` for that alone.
  `tools/seed_entries.sh <another tree>` gives a fresh tree the code another found, so that it needs no
  `make explore`.

## 0.4.0-beta.6

A twelfth game, Marvel Super Heroes, with everything the other fighting games have, on a part of the toolkit it shares
with X-Men vs. Street Fighter. A tag team battle for the Vampire Savior games and Street Fighter Alpha 2: teams of two
or three, tagged in Marvel-style or one knock-out at a time, against the computer, in co-op or 2 vs 2. And widescreen's
switch on the launcher's first page for every game that has widescreen.

- **Another game: Marvel Super Heroes** (`games/msh`; ROM set `msh`, *Marvel Super Heroes*, Europe 951024, the parent
  set and the one competitive play uses). The game as the board plays it, translated whole (its 68000 program, and its
  sound program, Capcom's driver 1.05) and checked, with everything the other fighting games have: a **training mode**
  (hit boxes, frame data, its meter and log, input display, combo readout, health and gauge refills, all six Infinity
  Gems at hand, a dummy that records, replays and guards, start over, any stage), the **alternative modes** (attract
  mode three ways, the stage viewer and its infinite stage, the model viewer, the colour editor, survival, endless
  battle, ring out), **widescreen** and invisible walls, **custom colours** (files, PalMod's msh.05, the editor), the
  **hidden characters** with no code (Start held as a character is chosen: a punch Dr. Doom, a kick Thanos), and the
  features every game has: free play (the game's own), straight to the title, the board's settings (the Board page:
  difficulty, damage, timer, rounds, mode, event, join-in, continue, demo sound), cheats, save states, run-ahead,
  arcade timing and a custom soundtrack (its music named) ([its progress](games/msh/PROGRESS.md)).
- **The Marvel games' engine** (`fight/marvel.h`): what X-Men vs. Street Fighter's and Marvel Super Heroes' sources
  would write alike (the training aids' view of the players and their boxes, the ring out's movements, widescreen and
  the walls, the model viewer) is now the toolkit's, from a description of each game. X-Men vs. Street Fighter runs on
  it exactly as before (the same hash logs over its ladder and every mode).
- The model viewer names a game's animation groups after Z as AA, AB... (Marvel Super Heroes has up to thirty).
- For tests: `CPS2RECOMP_BATTLE_SEED` gives survival, the endless battle and the ring out the same choices every run,
  and `CPS2RECOMP_WATCH_REPORTS` raises `--watch`'s limit of 2,000 reports; `battle::Description::resultNow` for a game
  that keeps a round's result its own way.
- **Tag team battle** (`fight/battle.h`; Vampire Savior, Vampire Savior 2, Vampire Hunter 2 and Vampire Savior
  Definitive): a mode on the Alternative modes page with two teams of two or three, chosen on its page. One fighter of
  each team at a time, all on one stage, each fighter on one health bar (a team of two has two between them, as one
  fighter has in a usual match; or as many as the board gives): the one knocked down is out and the next of that team
  comes on with a full bar, and the winner stays on with the health it has left (and a little back). Team 2 is the CPU
  (with a difficulty of its own on the page), or player 2. Fighters begin a match ready, with no entrances, and the same
  character twice or more in a match, on either team, is in a set of colours of its own.
  With "Tag team" on the same page each fighter is a person's own (co-op against the computer's team, or 2 vs 2 for
  four players): the tag-team router (`fight/tag.h`) follows whose fighter is on, and the Controllers page has four
  players. Off, every game is as it was.
- **The team battle's tag style** ("Style: Tag" on its page; the same four games): Marvel-style, each fighter with a
  bar of its own, tagged in with a gamepad's left trigger (next to HP and HK on the right) or Start whenever the
  fighter on can act: the one on calls the next one in (a voice of
  its own), jumps back and flies off the
  picture, and the next jumps in from that side with a jump attack that can hit (the game's own jump and attack); a
  bar emptied knocks its fighter down (the game's own knock-down, landing lying, the announcer's call as at a match's
  end), where it lies two seconds and cannot
  be hit (time for a setup), and the next jumps in; resting fighters get back the health that comes back by itself; the team's super gauges carry across a
  tag; the others' health listed under the bars; a time over decided by the teams' health in all. In co-op and 2 vs 2
  the partner tags in with their own left trigger. (Marvel vs. Capcom's HP+HK is a Dark Force here, as is every punch
  and kick of one strength; two punches or two kicks make the EX moves: the left trigger is free.) The game sets a fighter up anew itself (its own setting up of a player,
  mid-fight), after what the outgoing character made is given back; every pair of characters swapped back and forth
  under made-up play in Vampire Savior, Vampire Savior 2 and Vampire Hunter 2 (602 pairs, 3,010 swaps) with no fault.
- The team battle's **tag style is the default** in every game that has it (its page's Style row: Tag first, then
  Knock-out). A Style chosen before this reads the other way once.
- **Controls for each game** (issue #61; `port/bindings.h`, recomp-common's launcher): the collection's Controllers
  page has Layout for, every game or one of them, and Its own layout gives that game keys and buttons of its own,
  with its own names for its buttons (Attack, Jump, Shoot), starting as every game's are; switched off, it has every
  game's again. Every other game keeps the shared layout.
- **All three punches, all three kicks**: two more actions on the Controllers page for every fighting game (and the
  collection's shared layout), each pressing three buttons at once, for the moves and the supers that take them. No key
  or button has them until one is given (`ppp` and `kkk` in `settings.ini`).
- **Tag team battle in Street Fighter Alpha 2**, both styles, as the Vampire Savior games have it: teams of two or three
  on one stage, the knock-out style and the tag style (the left trigger or Start tags; the one on calls the next one in,
  where its character has a call of its own, jumps back and flies off, and the next jumps in with a jump attack; a bar
  emptied is the game's own knock-down, lying two seconds and not to be hit, with the announcer's call), co-op and 2 vs
  2, no entrances, a CPU difficulty of its own, every copy of a character in its own colours, the super combo gauge
  carried across a tag, one round deciding a tag match and a time over by the teams' health. "Hidden characters" holds
  for fighters tagged in. The game sets a fighter up anew itself (`games/sfa2/src/livetag.cpp`), after what the
  outgoing character made is given back and with its name under the bar put right; every pair of the eighteen
  characters (and to each hidden form) swapped back and forth under made-up play, 756 pairs and 5,292 swaps, with no
  fault.
- Fixed: **widescreen's switch on the launcher's first page** (under "Full screen") in Street Fighter Alpha, X-Men vs.
  Street Fighter, Super Gem Fighter Mini Mix and Marvel Super Heroes. Their widescreen was only on the in-game menu's
  Display page; every game with widescreen now has it in both places, as its page says
  ([#84](https://github.com/tmcleroy/cps2recomp/issues/84)).

## 0.4.0-beta.5

An eleventh game, X-Men vs. Street Fighter, the first tag-team game here, with everything the other fighting games
have: a full training mode, attract mode, the stage and model viewers, the colour editor, survival, endless battle,
ring out, widescreen, custom colours and the hidden character. It also has tag-team play for up to four people: co-op
against the computer, or 2 vs 2, each person playing a character of their own, from "Tag team" on the Alternative
modes page.

- **Another game: X-Men vs. Street Fighter** (`games/xmvsf`; ROM set `xmvsf`, *X-Men Vs. Street Fighter*, Europe
  961004, the parent set and the one competitive play uses), the first tag-team game here. The game as the board plays
  it, translated whole (its 68000 program, and its sound program, Capcom's driver 1.16b) and checked, with everything
  the other fighting games have: a **training mode** (hit boxes, frame data, its meter and log, input display, combo
  readout, health and gauge refills, a dummy that records, replays and guards, start over, any stage), the
  **alternative modes** (attract mode three ways, the stage viewer and its infinite stage, the model viewer, the colour
  editor, survival, endless battle, ring out), **widescreen** and invisible walls, **custom colours** (files, PalMod's
  xvs.05a, the editor), the **hidden character** with no code (Start held on Ryu: Akuma), and the features every game
  has: free play (the game's own), straight to the title, the board's settings (the Board page), cheats, save states,
  run-ahead, arcade timing and a custom soundtrack (its music named) ([its progress](games/xmvsf/PROGRESS.md)).
- **Tag-team co-op and 2 vs 2** (`fight/tag.h`, issue #69; X-Men vs. Street Fighter first): each character of a team
  played by a person of its own, from "Tag team" on the Alternative modes page. Co-op: players 1 and 2 against the
  computer; 2 vs 2: players 1 and 3 against 2 and 4. Each person chooses their own character, the controls follow the
  game's own point character (tags, knock-outs, team supers), the partner tags in with HP+HK, and a label under the
  bars says who is on point. No patched ROM. The game's Controllers page has four players. Off, the game is the same as
  before frame for frame.
- **The fighting modules for games built otherwise** (`fight/alternative.h`, `fight/session.h`, `fight/battle.h`): a
  game whose steps are not the Alpha games' four words says itself when a round is fought, the players choose and a
  game runs; a sound queue of another size; a camera whose words move with the stage, with ends that differ by stage;
  a camera word that is not the picture's left edge, and heights that grow downwards (the ring out); a computer byte
  that is 0 for the computer; a tag team's partner (MatchWanted::partners, and the partner told who plays it). All
  optional: the other games' scripted runs are the same as before.
- **Fix: run-ahead in a training session's character choice** (`fight/session.cpp`): run-ahead's frames no longer
  move on what player 1 held as it chose, so player 2's choice is the same with run-ahead as without.

## 0.4.0-beta.4

A tenth game, Super Gem Fighter Mini Mix (*Pocket Fighter* in Japan), with everything the other fighting games have:
a full training mode, attract mode, the stage and model viewers, survival, endless battle, ring out, widescreen, custom
colours and the hidden characters. Street Fighter Alpha gets all of that too. Alien vs. Predator and Cadillacs and Dinosaurs
gain the beat-'em-up modes: attract mode, score attack, and stage and character viewers. Both also get a custom
soundtrack of your own music, and Alien vs. Predator's "Straight to the title" now works with free play on.

- **Another game: Super Gem Fighter Mini Mix** (`games/pocket_fighter`; ROM set `sgemf`, *Super Gem Fighter: Mini
  Mix*, USA 970904, the parent set and the one competitive play uses; *Pocket Fighter* in Japan). The game as the
  board plays it, translated whole (its 68000 program, and its sound program, Capcom's driver 1.30) and checked,
  with everything the other fighting games have: a **training mode** (hit boxes, frame data, its meter and log, input
  display, combo and stun readouts, health and gauge refills, a dummy that records, replays and guards, start over, any
  stage), the **alternative modes** (attract mode, the stage viewer and its infinite stage, the model viewer, the colour
  editor, survival, endless battle, ring out), **widescreen** and invisible walls (the camera's place and keeping the
  players inside the picture rewritten as readable C++, checked call by call), **custom colours** (files, PalMod's
  pcf.07, the editor), the **hidden characters** with no code (Start held on Ryu: Akuma; on Ken: Dan), and the features
  every game has: free play (the game's own, one of the board's coin settings), straight to the title, the board's
  settings (the Board page), cheats, save states, run-ahead, arcade timing and a custom soundtrack (its music named)
  ([its progress](games/pocket_fighter/PROGRESS.md)).
- **Street Fighter Alpha: everything the other fighting games have** (`games/sfa`), on the toolkit's shared modules:
  a **training mode** (hit boxes, frame data, its meter and log, input display, combo and stun readouts, health and
  gauge refills, a dummy that records, replays and guards, start over, any stage), the **alternative modes** (attract
  mode three ways, the stage viewer and its infinite stage, the model viewer, the colour editor, survival, endless
  battle, ring out), **widescreen** and invisible walls (the camera's place and keeping the players inside the picture
  rewritten as readable C++, checked call by call), **custom colours** (files, PalMod's sfz.06, the editor), the
  **hidden characters** with no code (Start held on Ryu: Akuma; on Sagat: M. Bison; on Ken: Dan), and the music's
  names for the custom soundtrack ([its progress](games/sfa/PROGRESS.md)).
- **A panel that is a scroll screen** (`fight/battle.h`, `panelLayers`; `Video::markLayers`): the endless battle and
  the ring out lay a game's own bars and names over the stage another machine shows, where the panel is not objects
  (Street Fighter Alpha's). No other game's picture changes.
- **The Alternative modes page and the training session in the toolkit** (`fight/alternative.h`, `fight/session.h`):
  what every fighting game had as its own copy (the page, attract mode, the stage viewer, getting a machine to a
  round; the session, start over, the aids put together) is one module each that a game describes itself to. Vampire
  Savior (and the games built from its sources) and Street Fighter Alpha 2 are on them, every scripted run of their
  modes and training the same as before, picture for picture ([FIGHT.md](docs/FIGHT.md)).
- **Alien vs. Predator and Cadillacs and Dinosaurs: alternative modes**, at the head of the in-game menu as the
  fighting games have them:
  - **Attract mode**: the game's own show on a loop, with its sound on and no coin in: all of it, or only the story,
    only the demonstrations, or only the characters' files.
  - **Score attack**: one player and one credit from the first round, with no continue and none of the cheats, free
    play or "Start at round": the board's own game for the best score, which is kept (`score_attack.txt` beside
    `settings.ini`) and shown as it begins and ends.
  - **Stage viewer**: each stage with nobody on it (no players, enemies or panel), only the stage and its music,
    scrolled with the stick or by itself, slowly to fast, or every stage in turn. Alien vs. Predator's are its rounds'
    scenes; Cadillacs and Dinosaurs' are the parts of its episodes a game can be continued from, the camera going up
    and down where the episode does (the climb up the building, the shaft in the basement).
  - **Model viewer**: each of the four characters by itself, on a stage or on plain white or black, at a quarter
    of its size to 25 times, moved with player 1's controls or going through any of its animations (by the game's
    lists of them), in slow motion if you like, one or all of them in turn.
- **A custom soundtrack for both**: their song tables found (`games/avsp/src/music.cpp`, `games/dino/src/music.cpp`),
  and the songs heard in attract mode, each round or episode and a continue named in `songs.txt`.
- **The beat-'em-up modes in the toolkit** (`beat/beat.h`, `beat/modes.cpp`, `beat/model.cpp`): one copy for every
  beat-'em-up, which says how its game gets to a stage, where its camera and its characters' animations are, and
  which of its objects are a character's. The CPS-1 board's picture can now mark which pixels are objects'
  (`Video::markObjects`, as the CPS-2's could).
- **One model viewer for every game** (`model/model.h`): Street Fighter Alpha 2's, the Vampire Savior games' and the
  beat-'em-ups' model viewer were three copies of the same thing; now each game says only how it gets to a
  character alone and where its animations are. The fighting games' viewers are as they were, frame for frame.
- **The model viewer's "Play all" crashed the beat-'em-ups**: on Alien vs. Predator a list's last entries are not
  always animations (Kurosawa's crashed it), and on Cadillacs and Dinosaurs each list's end mark was taken for one, as
  was Jack's A29, which is not one; they are passed over now.
- **The beat-'em-ups' model viewer** (it was their "Character viewer": it has the fighting games' name now):
  - Starting it a second time, or choosing another character or background while it was on, began it again every
    frame, the game going round its start, title and choice of character until it was quit: beginning it ended the
    viewer it had just begun (`beat/model.cpp`).
  - The character is in the middle of the picture, as in the fighting games: it was where the game had put it, at
    the edge or out of the picture on many stages, and at the larger sizes, which are made about where it stands,
    off to one side or out of the picture altogether (that place was 64 pixels out on Alien vs. Predator and read
    from the wrong word on Cadillacs and Dinosaurs). It stays in the middle until moved with player 1's controls,
    and the camera stays where it was as the viewer began: on Cadillacs and Dinosaurs it went on following the
    character, scrolling the stage, and the character slid from side to side as it did.
  - Cadillacs and Dinosaurs: the episodes' walk in at their start no longer walks the character on the spot a while
    after the viewer has begun, and things the enemies throw, which can be in a character's colours, are no longer
    drawn as part of it unless they touch it.
  - It is unseen until the character is there and standing (on Alien vs. Predator, until the camera has stopped
    going up or down after it): the stages that bring the players in late, or with an
    entrance (thrown in, dropped from above), showed an empty stage or the character lying down for several seconds.
  - Cadillacs and Dinosaurs: the character is out of harm (unseen things falling knocked it down over and over on some
    stages); the second and third parts of Jack's Garage and the second of the Swamp Forest no longer leave it in the
    episode's entrance for good; the Swamp Forest's second part has the stage viewer's camera, the game's own showing
    its rows out of place.
  - Alien vs. Predator: the character's body no longer drops out of every fourth picture or so on the busier scenes
    (the game, slowed down, shows its objects a frame later).
- **Alien vs. Predator's "Straight to the title"** ran only the board's first second and a half unseen when free play
  was on: the show's step is at FF8000, not FF8002 (`games/avsp/src/avsp.h`, kMode).

## 0.4.0-beta.3

- **Another game: Street Fighter Alpha** (`games/sfa`; ROM set `sfa`, *Street Fighter Alpha: Warriors' Dreams*,
  Europe 950727). Its 68000 program and its sound program (driver 1.05A) translated whole, checked block by block
  over the ladder and versus movies; with free play, straight to the title, the board's settings (Board page), cheats
  (no damage for each player, one-hit knockouts, infinite time), save states, run-ahead, arcade timing and a custom
  soundtrack (its songs named by number for now). Its sources are its own: Alpha 2 is not made from its program (the
  routines Alpha 2's sources hook are mostly not in this game), so no training mode, alternative modes, widescreen or
  custom colours yet.
- **macOS: SDL 3.4.16 or later** for a build from source (CMake asks for it; docs/BUILDING.md). SDL 3.4.14 (Homebrew's
  until recently) leaves every game's window black while the game runs and sounds: its Metal GPU device takes a
  frame's fence still being worked on for one signalled, so the swapchain's pictures after the first few are all
  skipped (SDL 3.4.16: "Fixed the SDL_QueryGPUFence() return value on Apple platforms"). Release builds compile 3.4.16
  themselves and were not affected. Linux and Windows are unchanged.
- **A release has only its three downloads**, their checksums and three small update lists (it had a file for
  every file of every download too, 46 more). The launcher's **Update** now downloads the system's download
  itself, checks it, and puts in place what changed (recomp-common 91b4e51; `update-<system>.txt` names the
  archive, `tools/release/lib.sh`). **A launcher of 0.4.0-beta.2 can't update itself to this version** (it reads
  only the old lists and says the list of files could not be read): download it by hand once, and later versions
  come through Update again.
- **Each release's page says how to install it** on macOS, Windows, Linux and the Steam Deck and Steam Machine,
  above its changes (`tools/release/notes.sh`, used by the release workflow).

## 0.4.0-beta.2

- **Vampire Savior Definitive** no longer sometimes draws a screen of wrong tiles: the scroll screens looked up
  whether a tile was the extra set's at the graphics' offset instead of the map's place, reading past the end of
  that list (`video/video.cpp`, DrawScroll; the CPS-1 games' tile offset had taken the map base's name).

- **Ring out, in Street Fighter Alpha 2 and the Vampire Savior games**: a fighter knocked over the end of the stage
  is thrown back with the game's own knock-down animation (and in Street Fighter Alpha 2 its cry), and falls
  through the floor and out of the picture (before, its picture slid down); it is out as soon as it is past where
  the board would have stopped it, while still in sight. The winner jumps off, and at the top of its jump goes on
  in the next match as it was (place, picture, speeds): the camera follows it down past the old stage to the next
  one's floor, the winner in front of both, and it lands as from any jump. (Vampire Savior's way down faded
  through black; it is the same as Street Fighter Alpha 2's now.) The winner no longer stands about waiting for the
  next match: each match and stage after the first is begun from a machine kept at the character choice (about 500
  frames to its round, not 2,000 from switching on), and made ready twice as fast while the one out falls. In Street
  Fighter Alpha 2 the player's colours stay the ones chosen from match to match (they went back to the first set). Each
  match begun from the character choice is given a random number of its own, so the computer's choices do not repeat
  from one match to the next.
- **The fighting modes in the toolkit** (`fight/battle.h`): survival, the endless battle and the ring out, one
  copy for every fighting game, which describes its memory and makes the ring out's two movements at its players'
  step (`games/sfa2/src/player.cpp`, PlayerFighting; `games/vampire_savior/src/battle.cpp`, RingOutStep from the
  player step hook). The camera may be held beyond a stage's ends (`CameraWanted::beyondEnds`).

- **Updates in the launcher**: it checks this repository's releases when it opens and offers a newer version at the
  top of the Games page; **Update** downloads only the files that changed (a new game: its program and the
  launcher), checks each against the release's SHA-256, puts them all in place or none, and starts the new launcher
  (recomp-common 1ea2766, `launcher/src/update.h`). The release scripts write what it reads: each system's
  `update-<system>.txt` and every file gzipped under its SHA-256 (`tools/release/lib.sh`, `update_files`;
  docs/RELEASING.md). The first release with them is the first a launcher can update to: a copy older than this
  feature is updated by hand once.

- **Vampire Savior Definitive** (beta; `games/vsav_definitive`; ROM sets `vsavj` and `vsav2`): Vampire Savior with
  Donovan, Phobos and Pyron taken from Vampire Savior 2 (its code, pictures and sounds), all eighteen characters
  by Vampire Savior's rules. At the character choice the three have places of their own, a row under the grid
  with their faces (and the Definitive page of the in-game menu);
  the training mode, the modes and the model viewer have them; the arcade goes to its end with them. The launcher
  gives it the `vsav2` set chosen on Vampire Savior 2's page (recomp-common 568e39f, `Launch::file_of`; `--rom2`).
  How: an extra ROM set mapped from A00000 (`game.cfg`'s `extra_set`), objects and scroll tiles drawn from its
  graphics, a second sound side with its sound program and samples (`machine/sound_board.h`), and `tools/graft.py`
  with the game's `graft.cfg` (tables by character, `extend`, `mask`, `divert`, `ram`, `patch`). Not yet: Donovan's
  stage and Vampire Savior 2's music.
- Hooks are numbered in 16 bits (from the 256th on they went to the wrong hooks).
- **Two beat-'em-ups for three players: Alien vs. Predator and Cadillacs and Dinosaurs** (`games/avsp`, ROM set
  `avspu`, USA 940520, a CPS-2 game; `games/dino`, ROM set `dino`, World 930201, a CPS-1 game with QSound). Each has
  three players at once, free play, a round or stage to start at, the board's settings on the Board page (Alien vs.
  Predator's Players setting lets the third join: on in Enhanced), infinite health, lives and time, straight to the
  title, and everything the port gives every game. Both translated whole and checked (`make check`).
- **A CPS-1 board with QSound** ("CPS-1.5") in the toolkit: `board = cps1` and `cps_b` in a game.cfg; its memory map,
  inputs for three or four players, 12 MHz, the objects in video RAM placed among the scroll screens by the layer
  control (with the layer below them keeping its high pens in front), the settings memory as 128 bytes, no program
  cipher, and the sound CPU's Kabuki cipher deciphered with a key worked out from the player's own ROM in about a
  second (`machine/kabuki.*`; no key is in the repository). The Z80 reads opcodes through `Z80Bus::ReadOpcode`.
- **Up to four players**: game.cfg's `players`, the CPS-2's third and fourth players' wiring, movies with a column
  for each player who presses something, run-ahead and the spare machines keeping every player. recomp-common's
  bindings take up to four players; the Controllers page has a button for each.
- **A game's own names for its buttons** (game.cfg's `buttons`, "Attack | Jump | Shoot"): its launcher shows them and
  only them, laid out on a gamepad as a beat-'em-up's are; in the collection every game shares one table, a fighting
  game's six with the other games' names beside them.
- **Rapid fire** (`rapid_fire`, Game page, every game): a held button pressed for two frames and let go for two, for
  the first button or all of them; the first press is not held back.
- `--dump-ram` may be given more than once. The launcher's words fit a game with no key file or training mode.

- **Arcade timing** (the `arcade_timing` feature, Game page, off unless chosen): the 68000 runs as on the board,
  its acknowledge a clock late for every access outside 500000-7FFFFF and its bus taken by the CPS-A's DMA (the row
  scroll, the scroll layers' tile rows, the palette), so a game slows down where and as much as on the board
  (`docs/TIMING.md`). Measured with jtcps2 simulated as a reference: without it the port's 68000 did about 1.35 times
  the board's work in a frame; with it, Street Fighter Alpha 2's work RAM is the reference's at 5,639 of 5,671 frames
  through a whole fight (the rest are registers kept aside, caught at a different point at the frame's end). With
  it on, the game's own code runs in place of the readable rewrites, but where training mode, the sources' own
  modes, widescreen or a cheat need them (`Game::rewritesNeeded`). With it off nothing changes. Save states are
  version 7 (5 and 6 still load). `CPS2RECOMP_BUS_LOG` logs each frame's waits and DMA.

- **Two more games: Vampire Savior 2 and Vampire Hunter 2** (`games/vsav2`, `games/vhunt2`; ROM sets `vsav2`, Japan
  970913, and `vhunt2`, Japan 970929). Capcom made both from Vampire Savior's program: Vampire Savior 2 brings back
  Donovan, Phobos (Huitzil) and Pyron, Vampire Hunter 2 is Night Warriors' cast on Vampire Savior's engine, and
  both have a thirteenth stage (Donovan's). They build Vampire Savior's sources, so each has everything its port
  has: the training mode and the dummy, widescreen and invisible walls, survival, the endless battle, ring out, the
  stage and model viewers, attract mode, the hidden characters (each game's own: Oboro Bishamon as the board gives
  him, Shadow, Dark Gallon in Vampire Hunter 2), custom colours and the colour editor (PalMod's file in Vampire Savior
  2 only), a custom soundtrack with each game's music named, the board's settings, save states and run-ahead. Every
  rewrite is checked against each game's own code (`make GAME=<id> check-rewrites`), and widescreen as Vampire
  Savior's is (`check-widescreen`).
- **A game made from another's program builds that game's sources** ([docs/TOOLKIT.md](docs/TOOLKIT.md)): a
  `game.cfg`'s `sources`, places named `At()` and `AtA5()` and listed in the game's `family.h`, `tools/portmap.py`
  (where one program's code and variables are in another's) and `tools/places.py` (that list); a hook or rewrite at
  place 0 (`kNoPlace`) is not made. Vampire Savior is as it was, frame for frame.

- **A custom soundtrack's folder can be any folder of music**: with no file in it named for a song, its files play
  as a playlist in place of all the game's music, one after another in their names' order ("2 ..." before
  "10 ..."), from the first again after the last; the feature's new choice "On, shuffled" plays them in a random
  order, a new one each time round. Files named for songs work as before.

- **A custom soundtrack**, in every game: your own music files (Ogg Vorbis, FLAC, MP3 or WAV; an arranged soundtrack,
  say) in place of the board's music, song by song, with the board's sound effects and voices. The "Custom
  soundtrack" feature (Sound; on in Enhanced) and a folder on each game's page (recomp-common 6c526f4), or
  `--soundtrack DIR`. Files are named after the songs, which each game names in the `songs.txt` it writes there
  (Street Fighter Alpha 2's 59, Vampire Savior's 80, Super Puzzle Fighter II Turbo's 24); `soundtrack.ini` names
  other files, their loops and loudness. The music the game asks for is caught where it leaves its requests for the
  sound CPU (`machine/soundtrack.h`), which is then told to stop its music, and played in the game's time: save
  states (now version 6; version 5's still load), run-ahead and spare machines keep it where the game is. With the
  feature off, or no files, nothing changes. Decoders: stb_vorbis, dr_flac, dr_mp3, dr_wav (`third_party/`,
  public domain).
- `CPS2RECOMP_SOUNDTRACK_LOG` lists each piece of music the game asks for, with the frame; `--music-test FRAMES`
  plays each on the board in turn and says how long it lasts; `--soundtrack-dump FILE` writes what the soundtrack
  plays (headless).

- The games can run at once, each in its own window (one of each). A shared feature one game's menu changes while
  another runs is set in that one when it ends. (recomp-common 5e82073)

- `make collection-app` makes the collection's app bundle for your own machine (`build/collection/CPS-2 Recomp.app`:
  the launcher and every built game, with Homebrew's SDL 3 inside), as `make GAME=<id> app` does for one game.

## 0.4.0-beta.1

CPS-2 Recomp: the toolkit and its games in one repository, and one launcher for all of them.

- **The games are here**: Street Fighter Alpha 2 (`games/sfa2`), Super Puzzle Fighter II Turbo
  (`games/puzzle_fighter`) and Vampire Savior (`games/vampire_savior`), each with its README, docs, movies and
  checks. Each was its own repository with a copy of the toolkit; their histories until now are in their own
  changelogs (`games/<id>/CHANGELOG.md`). A toolkit change now reaches every game at once, and is checked with
  every game. `tools/sync-toolkit.sh` and the toolkit copies are gone.
- **One launcher for every game** (recomp-common's collection launcher; `make collection`): a Games page that
  finds each game's ROM set in a folder you choose (or one dropped on the window), a Features page with what the
  games share, set for all of them at once (a feature changed in one game's own menu is set for the others when
  it ends), the Controllers page for all of them, and a page for each game whose ROM set you have, with its
  Display switches, Play, and the features only it has. Each game keeps its own settings folder, as its own
  launcher did, and the ROM set chosen there is taken over.
- From a terminal: `cps2recomp-launcher --play ID` (straight into a game), `--play ID -- ARGS` (more arguments
  for the game, after the launcher's own), `--page ID`. A game's program still runs by itself, with all its
  arguments; `--features` may now be given more than once (later ones win). A game's program opened by itself
  starts the collection's launcher at its page when there is no launcher of its own beside it.
- The release is the collection: `CPS2Recomp-macOS.zip`, `CPS2Recomp-linux-x86_64.tar.gz`,
  `CPS2Recomp-windows-x64.zip`, each with the launcher and every game (`tools/release/`). CI builds and starts all
  of it, with no translated code, on all three systems.
- Build from the top: `make GAME=<id>` and its targets as before, `make games`, `make collection`,
  `make collection-app`; ROM sets in `rom/<id>/`.
- Settings: `kFeatureOwn` (`OwnFeatures`), a game's feature that the collection never sets for another game (the
  survival and ring out records, the animations' numbers).

## 0.3.0 (2026-10-15)

- recomp-common 0.5.0: in the in-game menu, Right on a page's row goes into that page; the
  launcher's Features page has a search box (Ctrl+F or Cmd+F; Esc empties it, a second Esc leaves it;
  a gamepad's A goes in and B leaves with what was typed kept).
- The in-game menu's first page has a "Test menu" row: it presses the board's test switch (as F2
  does), which opens the game's own operator menu, where its settings are (difficulty, rounds and the rest).
- Colour editor: random colours (the Random row: LK, left or right) only at a second press within a second and
  a half, and HK puts back the set from before them until the next change. The Line row goes to the
  animation that best shows the line when the game says which (`Description::animationForLine`).
  "Load colour files again" and "Write the game's colours" are on the editor's page, not Display.
- The game's program started with no arguments (a double click on it, not on the launcher) starts
  the launcher beside it instead: straight into the game (`--play`) once a ROM set has been chosen.
  A start that fails says why in a message box too, unless headless. On Windows the game is a
  windowed program (no console window beside it).
- recomp-common 394d613: the menu leaves room for a page's longest description (it ran over the hint),
  a value too long for its row is drawn small, and the panel is opaque.
- Display options for every game (the port's features, on the Display page of the launcher and the
  in-game menu): Scaling (Sharp, as before; Whole pixels; Smooth), Picture shape (4:3, as before;
  Square pixels; Fill) and Window size (3x, as before; 2x to 6x). A window takes the new shape or
  size at once. `FitPicture` and `Presenter::SetScaling` (present.h); `--scale` still goes before the
  setting, and `--present-size WxH` draws `--present-test`'s picture in a window that size.
- `SetSlowMotion`: a game's sources can ask for the game to run slowly (a frame in every so many
  pictures); the slower of that and the menu's speed is used.
- The check of a rewrite compares video RAM too for a rewrite that names `kChecksVideo` (a routine
  that writes a scroll screen's map or the row scroll table).
- The code for three lines of 0.2.0's list, which was released without it: `kFeatureFirstPage`,
  `Video::wide.rows` and `Video::objectsTaken`; and the board's own picture drawn by a form of the
  renderer that knows its width.
- `fight/`: what a fighting game's training mode has in common (frame data, its meter and a log of
  every move, the input display in numpad notation, the combo readout, a dummy that guards, records
  and replays, boxes on the picture); `docs/FIGHT.md`. `runtime/spare.*`: machines kept as save
  states and run beside the port's, for a game's modes. `SettingsPath()`.
- The dummy at random: what it does while guarding, the escape from a throw and the way up from a
  knock-down; "Answers now and then" (one time in two, with any slot that has a recording).
- Run-ahead for every game (the port's `run_ahead` feature: off, 1 or 2 frames): a press is seen a
  frame or two sooner and the game runs exactly as without it. Not while stopped, stepped or slowed,
  nor when the game says not (`Game::noRunAhead`); `RunningAhead()` for a game's sources. Listed in
  the launcher (`RegisterPortFeatures`). The 68000's wait is kept in a save state (state version 5).
- `Video::wide.fillHoles`, a game's choice: pixels of the added columns that nothing was drawn at
  take the line's own picture, mirrored at the nearest drawn pixel.
- A first-page switch changed in the in-game menu is changed in `launcher.ini` too; the window takes
  the widest picture's shape again when it changes.
- The launcher's Game page says how to open the in-game menu while playing.
- `tools/at-once.sh`: a game's checks run a few at a time, their outputs in order.
- Training aids work only in a training session: `kFeatureTraining` (a game's sources mark theirs with
  `TrainingAids`; the dummy's are marked by `RegisterDummy`) and `Game::inTraining`. Outside a session
  `FeatureValue` gives 0 for them, while the menu shows the player's setting (`FeatureSetting`) and
  `settings.ini` keeps it.
- Custom colours and a colour editor for a fighting game's characters (`fight/colours.h`): the
  `custom_colours` feature (text files a character and a PalMod-changed copy of the ROM file in
  `palettes/` beside settings.ini, written over the ROM image's colours), "Write the game's colours"
  and "Load colour files again", and the editor (Alternative modes → Colour editor) in the game's
  model viewer, with a library of saved sets. A game describes where its colours are and supplies its
  viewer's hooks (`colours::Description`). From Vampire Savior's, with the same files and folders.

## 0.2.0 (2026-10-13)

- A wider picture for a game's sources to ask for (`Video::wide`): up to 64 more columns on each side
  of the board's 384 (512 is the whole raster: 16:9), each scroll screen and each object drawn moved
  sideways as the sources say, and a scroll screen's tiles outside the board's own columns taken
  from the sources where the game only keeps its map up for its own picture. The window, the menu,
  the readout, screenshots and `--present-test` take the picture at the width it has; the window
  starts in the shape `Game::widestPicture` gives. With nothing asked for, the picture and the
  state hashes are what they were.
- A feature's switch can be on the launcher's first page, under "Full screen", instead of on its
  Features page: the feature has `kFeatureFirstPage`, and the game's `game.cfg` names it in
  `display` (name | title | what it says). The launcher says at every start whether it is on.
- `Video::wide.rows`: the scroll screen of 16-pixel tiles moved by its own amount on each row of the
  row scroll table.
- `Video::objectsTaken`: the sources may change the object list the picture is made from, when
  the board has taken it.
- `Machine::ObjectsToCome`: the object list the next picture will be made from.
- `CPS2RECOMP_WIDE=n`: n more columns on each side whatever the sources ask, to see what a game has
  beyond its picture's edges.
- recomp-common 0.4.0: the launcher works with a gamepad, or the arrow keys, alone, and has a
  "Muted" switch (the game is started with `--mute`).
- The in-game menu's buttons are the same whatever the game's are set to: the arrows, the d-pad and
  the left stick; Space, Enter and a gamepad's A choose; Backspace and B go back (leave a page,
  close the menu from the first). A "Sound" row switches the sound off and on; `--mute` starts with
  it off (the sound device is opened all the same, so that the row can switch it on).

## 0.1.0

The first public version: the toolkit as its first game, Vampire Savior Recomp, uses it.

- The translators of 68000 and Z80 code to C++ (`tools/recomp.py`, `tools/recompz80.py`), and
  finding a game's code by made-up play (`make explore`).
- The machine: the 68000 with an interpreter for code that has no translation, the bus, interrupts
  and timing, the settings memory, the ROM set and its cipher; the picture; the Z80 and the QSound
  chip; Capcom's sound driver (version 2.01b) as ordinary code, used in place of the Z80 where a
  game has that version.
- The picture on SDL's GPU API (Metal, Vulkan, Direct3D 12), with SDL's renderer where there is no
  device.
- Routines of a game replaced by C++, readable rewrites and their checker; features and settings;
  save states; the in-game menu and the launcher the recomp ports share (recomp-common).
- A game's repository takes a copy with `tools/sync-toolkit.sh`, checked by `make check-toolkit`;
  `make CR=../cps2recomp` builds a game against a clone.
- `make check` here, with no game: the audit, the stand-in game in `example/`, the sync script.
