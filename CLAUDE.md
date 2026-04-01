# Frogger — GameMaker Adaptation
### Game Design Document · Version 1.0 · March 2026

---

> **⚠ DOCUMENT MODIFICATION POLICY**
>
> This file is the authoritative specification for the project. Claude.code is **strictly prohibited** from modifying, amending, or reinterpreting its content on its own initiative. Any change to requirements, scope, acceptance conditions, or design decisions requires **explicit written approval from the human author** before implementation may proceed against the updated specification. If a conflict or ambiguity is discovered, Claude.code must flag it to the author and await resolution.

---

## 1. Overview

This document specifies the design and acceptance conditions for a GameMaker adaptation of the classic 1981 Konami arcade game Frogger. The goal is to faithfully recreate the core gameplay loop while targeting both PC and Android via GameMaker's cross-platform export pipeline. The portrait aspect ratio matches the original arcade cabinet orientation and maps naturally to a mobile screen held upright.

### 1.1 Game Concept

The player controls a frog that must cross a busy road filled with vehicles, then cross a river by hopping across floating logs and turtles, avoiding hazards at every step. Each frog that safely reaches a home bay scores points. The game ends when the player loses all lives.

### 1.2 Design Philosophy

- **Faithful to the original:** movement is grid-based and tile-by-tile, not analogue.
- **Portrait-first layout:** the play area stacks vertically — home bays at the top, river in the middle, road below, safe zones between.
- **Readable on small screens:** all sprites must be legible at the target room resolution.
- **No micro-transactions or advertisements:** this is a standalone hobby project.

---

## 2. Technical Specification

### 2.1 Project Configuration

| Parameter | Value |
|---|---|
| Room resolution | 405 × 720 pixels (9:16 portrait) |
| Display scaling | Keep aspect, centre with black bars if needed |
| Target frame rate | 60 fps |
| Language | GML (GameMaker Language) |
| PC export | Windows 64-bit runner; macOS if available |
| Android export | Min SDK 21 (Android 5.0 Lollipop) |
| Room count | At least 3: Main Menu, Game, Game Over |
| Font rendering | Sprite fonts or included TTF, not system fonts |

### 2.2 Play-Field Layout (Portrait)

The 405 × 720 room is divided into horizontal strips, each exactly one tile tall (45 px). Reading top-to-bottom:

| Row | Zone | Content |
|---|---|---|
| 0 | Home bays | 5 target alcoves where frogs must land |
| 1–5 | River zone | Logs and turtles move left/right; frog rides them |
| 6 | Safe median | No hazards |
| 7–11 | Road zone | Vehicles move left/right at varying speeds |
| 12 | Starting strip | Frog spawns here |

13 rows × 45 px = 585 px of play area. The remaining 135 px are split between a HUD strip at the top and a score strip at the bottom.

---

## 3. Game Objects & Behaviour

### 3.1 The Frog (Player Object)

The frog is the sole player-controlled entity. It moves one tile per button press in four cardinal directions. Each input advances exactly one tile — movement is not continuous.

#### AC-F1 Basic Movement

| | |
|---|---|
| **Given** | the frog is alive and on a solid tile or log/turtle surface |
| **When** | the player presses Up, Down, Left, or Right (keyboard or on-screen D-pad) |
| **Then** | the frog moves exactly one tile in that direction, plays a hop animation, and plays a hop sound effect |

#### AC-F2 Boundary Clamping

| | |
|---|---|
| **Given** | the frog is at the left, right, or bottom edge of the playfield |
| **When** | the player attempts to move in the direction of that edge |
| **Then** | the frog does not move and no hop animation or sound plays |

#### AC-F3 Vehicle Collision — Death

| | |
|---|---|
| **Given** | a vehicle sprite overlaps the frog's tile |
| **When** | the collision occurs at any point during the game loop |
| **Then** | a squash animation plays, a death sound plays, one life is deducted, and the frog respawns at the starting strip after a 1.5-second delay |

#### AC-F4 Water Death (no platform)

| | |
|---|---|
| **Given** | the frog moves onto a water tile that is not occupied by a log or turtle |
| **When** | the tile is evaluated at the end of the movement step |
| **Then** | a splash animation and sound play, one life is deducted, and the frog respawns at the starting strip |

#### AC-F5 Riding a Log

| | |
|---|---|
| **Given** | the frog is standing on a log object |
| **When** | the game loop advances |
| **Then** | the frog's X position is updated by the same delta as the log each frame, carrying the frog horizontally |

#### AC-F6 Riding Turtles

| | |
|---|---|
| **Given** | the frog is standing on a turtle group that is in its surfaced state |
| **When** | the game loop advances |
| **Then** | the frog rides the turtles exactly as it rides a log |

#### AC-F7 Diving Turtles — Death

| | |
|---|---|
| **Given** | the frog is standing on a turtle group |
| **When** | those turtles complete their dive animation and become fully submerged |
| **Then** | the frog sinks, a splash plays, one life is deducted, and the frog respawns |

#### AC-F8 Carried off Screen — Death

| | |
|---|---|
| **Given** | the frog is riding a log or turtle |
| **When** | the platform carries the frog beyond the left or right room boundary |
| **Then** | the frog dies as if it fell in water (splash animation, life deducted, respawn) |

---

### 3.2 Home Bays

#### AC-H1 Successful Home

| | |
|---|---|
| **Given** | there are one or more unclaimed home bays at the top of the playfield |
| **When** | the frog moves into an unoccupied home bay tile |
| **Then** | a success animation and fanfare sound play, the home bay is marked as filled (a frog icon appears), the score increases by 50 pts, and the frog respawns at the starting strip |

#### AC-H2 Occupied Bay

| | |
|---|---|
| **Given** | a home bay is already filled by a previous frog |
| **When** | the player attempts to land in that bay |
| **Then** | the frog dies as if it hit a vehicle — the bay cannot be reused in the same round |

#### AC-H3 Round Complete

| | |
|---|---|
| **Given** | all five home bays are filled |
| **When** | the last bay is filled |
| **Then** | a level-complete jingle plays, the speed of all hazards increases (see AC-D1), all home bays reset, and a new round begins |

---

### 3.3 Vehicles (Road Zone)

Vehicles occupy rows 7–11. Each lane has a fixed direction and a fixed speed tier. Vehicles spawn off-screen and despawn off the opposite edge. Multiple vehicle types exist (car, truck, race car) differing in width.

#### AC-V1 Vehicle Spawning

| | |
|---|---|
| **Given** | a lane is configured with a vehicle type, direction, and spawn interval |
| **When** | the spawn timer elapses |
| **Then** | a new vehicle of the configured type appears at the off-screen spawn point and moves at the configured speed |

#### AC-V2 Vehicle Wrapping

| | |
|---|---|
| **Given** | a vehicle reaches the opposite edge of the room |
| **When** | the vehicle's bounding box is fully off-screen |
| **Then** | the vehicle is destroyed; the spawn timer will create a new one at the original edge |

---

### 3.4 River Platforms

#### AC-R1 Log Movement

| | |
|---|---|
| **Given** | a log object exists in the river zone |
| **When** | the game loop advances |
| **Then** | the log moves at its configured speed in its configured direction each frame, looping back when fully off-screen |

#### AC-R2 Turtle Dive Cycle

| | |
|---|---|
| **Given** | a turtle group is in its surfaced state |
| **When** | the dive timer elapses |
| **Then** | the turtle group plays its dive animation over a fixed duration, becomes fully submerged for a fixed duration, then resurfaces — this cycle repeats indefinitely |

---

## 4. Scoring & Progression

### 4.1 Scoring Rules

| Event | Points |
|---|---|
| Frog reaches a home bay | 50 pts |
| Bonus per remaining second on timer | 10 pts per second |
| Round complete (all 5 bays filled) | 1,000 pts |
| Extra life granted | Every 10,000 pts |

### 4.2 Timer

#### AC-T1 Per-Frog Timer

| | |
|---|---|
| **Given** | a new frog has just spawned at the starting strip |
| **When** | the game loop runs |
| **Then** | a countdown timer starts from 30 seconds and counts down visibly in the HUD; if it reaches zero before the frog reaches a home bay, the frog dies and one life is deducted |

### 4.3 Difficulty Progression

#### AC-D1 Speed Increase per Round

| | |
|---|---|
| **Given** | a round has just completed (all five bays filled) |
| **When** | the next round begins |
| **Then** | every vehicle lane and river platform has its speed multiplied by 1.1 relative to the previous round, capped at a maximum multiplier of 2.5× |

#### AC-D2 Turtle Dive Frequency

| | |
|---|---|
| **Given** | a new round begins beyond round 3 |
| **When** | the turtle dive timers are initialised |
| **Then** | the submerged duration of diving turtles increases by 10% per round beyond round 3, making safe crossing windows shorter |

---

## 5. Lives & Game Over

#### AC-L1 Starting Lives

| | |
|---|---|
| **Given** | a new game session is started from the Main Menu |
| **When** | the Game room loads |
| **Then** | the player begins with exactly 3 lives, displayed as frog icons in the HUD |

#### AC-L2 Life Lost

| | |
|---|---|
| **Given** | the player has more than 0 lives remaining |
| **When** | a death event occurs (vehicle, water, dive, timeout, or carried off-screen) |
| **Then** | one life icon is removed from the HUD, a death animation plays, and the frog respawns after a 1.5-second delay |

#### AC-L3 Game Over

| | |
|---|---|
| **Given** | the player has exactly 0 lives remaining |
| **When** | a death event occurs |
| **Then** | a final death animation plays, the Game Over screen appears showing the final score and the all-time high score, and the player is offered Return to Menu and Play Again options |

#### AC-L4 High Score Persistence

| | |
|---|---|
| **Given** | a game session ends and the player's score exceeds the stored high score |
| **When** | the Game Over screen is displayed |
| **Then** | the new high score is saved to local persistent storage and displayed with a "New High Score!" banner |

---

## 6. User Interface

### 6.1 HUD (In-Game)

The HUD occupies a 45 px strip at the very top of the room, above the home bays. It must display the following at all times:

- **Score** — right-aligned numeric display.
- **High score** — centred, prefixed "HI".
- **Lives remaining** — small frog icons, left-aligned.
- **Round number** — numeric label, e.g. "ROUND 3".
- **Countdown timer** — prominent numeric display; turns red below 10 seconds.

#### AC-UI1 HUD Visibility

| | |
|---|---|
| **Given** | the Game room is active |
| **When** | any frame of gameplay is rendered |
| **Then** | all five HUD elements (score, high score, lives, round, timer) are simultaneously visible within the 45 px HUD strip without overlapping the play area |

### 6.2 Main Menu

#### AC-UI2 Main Menu Content

| | |
|---|---|
| **Given** | the application is launched |
| **When** | the Main Menu room is loaded |
| **Then** | the screen displays the game title "FROGGER", a "START GAME" button, the all-time high score, and — on PC only — a "QUIT" button |

### 6.3 Input — PC

#### AC-IN1 Keyboard Input

| | |
|---|---|
| **Given** | the game is running on PC |
| **When** | the player presses the Arrow Keys or WASD |
| **Then** | the frog moves one tile in the corresponding direction per key press; key-repeat is ignored (each press yields exactly one move) |

### 6.4 Input — Android

#### AC-IN2 On-Screen D-Pad

| | |
|---|---|
| **Given** | the game is running on Android |
| **When** | the on-screen D-pad is rendered in the lower portion of the screen |
| **Then** | tapping any of the four directional buttons moves the frog exactly one tile in that direction, with the same behaviour as a keyboard key press on PC |

#### AC-IN3 D-Pad Does Not Obscure Play Area

| | |
|---|---|
| **Given** | the Android D-pad is rendered |
| **When** | the layout is inspected |
| **Then** | the D-pad buttons are entirely within the bottom safe strip (row 12) and do not overlap the road, river, or home bay zones |

---

## 7. Audio

### 7.1 Required Sound Effects

| Event | Sound |
|---|---|
| Frog hop | Short pluck / boing |
| Frog death | Distinctive squash or splash (contextual) |
| Home bay reached | Short ascending jingle |
| Round complete | Longer fanfare |
| Game over | Descending game-over melody |
| Time warning | Rapid ticking below 10 s |

#### AC-AU1 Sound Toggle

| | |
|---|---|
| **Given** | the game is running on any platform |
| **When** | the player activates the mute toggle (a button in the HUD or pause menu) |
| **Then** | all sound effects and music are silenced; toggling again restores them; the mute state persists across rooms within a session |

---

## 8. Visual Style

### 8.1 Art Direction

The visual style should evoke the original arcade aesthetic while remaining clean and legible at the target resolution. All visuals are 2-D pixel art aligned to the 45 × 45 px tile grid. No 3-D rendering.

- **Background:** dark road surface with white lane markings; blue water with animated ripples; green grass for safe zones and home bays.
- **Frog:** bright green, top-down view, four directional frames (up/down/left/right) plus a mid-hop frame.
- **Vehicles:** clearly differentiated by colour and shape — yellow cars, grey trucks, red race cars.
- **Logs:** brown, varying widths (2-tile, 3-tile, 4-tile).
- **Turtles:** green groups of 2–3; semi-transparent when submerged.

#### AC-VIS1 Tile Alignment

| | |
|---|---|
| **Given** | the game room is rendering |
| **When** | any sprite (frog, vehicle, log, turtle) is drawn |
| **Then** | every sprite is snapped to the 45 × 45 px tile grid during idle state; mid-hop interpolation is permitted within the animation frame only |

---

## 9. Platform-Specific Requirements

### 9.1 PC

- The window must default to a portrait aspect ratio; resizing letterboxes or pillarboxes appropriately.
- The game must be fully playable with keyboard only; no mouse interaction required during gameplay.
- A pause function (Escape or P key) must be implemented, suspending all game logic and showing a "PAUSED" overlay.

#### AC-PC1 Window Resize

| | |
|---|---|
| **Given** | the game is running on PC |
| **When** | the user resizes the application window to a non-9:16 shape |
| **Then** | the play area scales uniformly to the largest 9:16 rectangle that fits within the window, centred, with black fill outside |

### 9.2 Android

- Orientation must be locked to portrait; the game must not rotate when the device is tilted.
- The application must handle the Android back button: during gameplay it pauses; on the Main Menu it exits.
- The game must not request unnecessary permissions (no internet, camera, or contacts access).

#### AC-AND1 Orientation Lock

| | |
|---|---|
| **Given** | the Android application is installed and launched |
| **When** | the device is rotated to landscape |
| **Then** | the game remains in portrait orientation and does not re-layout |

#### AC-AND2 Back Button — Gameplay

| | |
|---|---|
| **Given** | the game is actively running on Android (not on a menu screen) |
| **When** | the player presses the Android system back button |
| **Then** | the game pauses and a pause menu appears offering Resume and Main Menu options |

---

## 10. Out of Scope

The following items are explicitly excluded from this implementation:

- Networked or online multiplayer
- Two-player simultaneous local play
- Animated cutscenes or story content
- Level editor or custom level support
- Achievements or cloud save synchronisation
- Controller / gamepad input (nice-to-have, not required)

---

## 11. Acceptance Summary

The implementation is considered complete when all of the following hold simultaneously:

- All acceptance conditions in Sections 3 through 9 pass without regression.
- The game runs at a stable 60 fps on a mid-range Android device (2022 hardware or newer).
- The game runs on PC (Windows) without a crash over at least 10 consecutive rounds.
- High score is correctly saved and restored between application launches on both platforms.
- No placeholder art or debug overlays are visible in a release build.
- All required sound effects listed in Section 7 are present and audible.

---

## 12. Revision History

| Version | Date | Author | Summary |
|---|---|---|---|
| 1.0 | March 2026 | Human Author | Initial approved version |

*Future revisions must be authored by the human document owner and communicated to Claude.code as an updated version of this file. Claude.code must not self-modify any section of this document.*
