// scr_constants.gml
// Project-wide constants and helper functions.

// ── Layout ────────────────────────────────────────────────────
#macro TILE       45       // tile size in pixels
#macro GRID_COLS  9        // playfield tile columns
#macro GRID_ROWS  13       // playfield tile rows
#macro HUD_H      45       // HUD strip height (px)
#macro ROOM_W     405      // room width  (9 × 45)
#macro ROOM_H     720      // room height

// ── Row indices (0–12, top to bottom) ────────────────────────
#macro ROW_HOME    0
#macro ROW_RIVER0  1
#macro ROW_RIVER4  5
#macro ROW_SAFE    6
#macro ROW_ROAD0   7
#macro ROW_ROAD4   11
#macro ROW_START   12

// ── Frog start ────────────────────────────────────────────────
#macro FROG_START_COL  4
#macro FROG_START_ROW  ROW_START

// ── Game config ───────────────────────────────────────────────
#macro LIVES_START     3
#macro TIMER_SECS      30      // per-frog countdown (seconds)
#macro HOME_COUNT      5
#macro DEATH_DELAY     90      // frames (1.5 s at 60 fps)
#macro HOMED_DELAY     60      // frames before frog respawns after homing
#macro ROUNDWIN_DELAY  180     // frames to show round-complete screen
#macro SPEED_MULT_INC  1.1
#macro SPEED_MULT_CAP  2.5

// ── Scoring ───────────────────────────────────────────────────
#macro PTS_HOME         50
#macro PTS_TIMER        10     // per remaining second
#macro PTS_ROUND        1000
#macro PTS_EXTRA_LIFE   10000

// ── Turtle timing (frames) ────────────────────────────────────
#macro TURTLE_SURFACE_BASE  240
#macro TURTLE_DIVE_DUR       60
#macro TURTLE_SUB_BASE      120
#macro TURTLE_RISE_DUR       60

// ── Game states ───────────────────────────────────────────────
#macro GS_PLAYING   0
#macro GS_DEATH     1   // life lost, waiting to respawn
#macro GS_HOMED     2   // bay reached, no life lost, waiting to respawn
#macro GS_ROUNDWIN  3   // all bays filled
#macro GS_GAMEOVER  4
#macro GS_PAUSED    5

// ── Frog states ───────────────────────────────────────────────
#macro FS_ALIVE  0
#macro FS_DEAD   1

// ── Turtle sub-states ─────────────────────────────────────────
#macro TS_SURFACE   0
#macro TS_DIVING    1
#macro TS_SUBMERGED 2
#macro TS_RISING    3

// ── Vehicle types ─────────────────────────────────────────────
#macro VT_CAR      0
#macro VT_TRUCK    1
#macro VT_RACECAR  2

// ── Helper functions ──────────────────────────────────────────

/// @func row_top(row)
/// Returns the y pixel coordinate of the top edge of a play row.
function row_top(row) {
    return HUD_H + row * TILE;
}

/// @func row_mid(row)
/// Returns the y pixel coordinate of the vertical centre of a play row.
function row_mid(row) {
    return HUD_H + row * TILE + (TILE div 2);
}

/// @func col_left(col)
/// Returns the x pixel coordinate of the left edge of a tile column.
function col_left(col) {
    return col * TILE;
}

/// @func col_mid(col)
/// Returns the x pixel coordinate of the horizontal centre of a tile column.
function col_mid(col) {
    return col * TILE + (TILE div 2);
}
