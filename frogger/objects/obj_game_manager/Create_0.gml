// obj_game_manager — Create
// Initialises a fresh game session and spawns the level.

depth = 99;     // just in front of the room Background layer (depth 100)

// ── Global state ──────────────────────────────────────────────
global.score       = 0;
global.lives       = LIVES_START;
global.round       = 1;
global.speed_mult  = 1.0;
global.home_filled = array_create(HOME_COUNT, false);
global.game_state  = GS_PLAYING;
global.death_timer = 0;
global.frog_timer  = TIMER_SECS * 60;
global.frog_id     = noone;
global.new_hi_score = false;

// Preserve mute setting if already set from a previous session; default false
if (!variable_global_exists("audio_muted")) {
    global.audio_muted = false;
}

// Load persistent hi-score
ini_open("frogger.ini");
global.hi_score = ini_read_real("game", "hi_score", 0);
ini_close();

// ── Vehicle lane config ───────────────────────────────────────
// Each entry: [row, dir, base_speed, veh_type, tile_width, spawn_interval]
vlanes = [
    [ROW_ROAD0 + 0,  1, 2.0, VT_CAR,     1, 120],
    [ROW_ROAD0 + 1, -1, 1.5, VT_TRUCK,   2, 155],
    [ROW_ROAD0 + 2,  1, 3.0, VT_RACECAR, 1,  78],
    [ROW_ROAD0 + 3, -1, 2.0, VT_CAR,     1, 115],
    [ROW_ROAD0 + 4,  1, 1.5, VT_TRUCK,   2, 162],
];
// Stagger initial spawn so vehicles don't all appear at once
vtimers = [60, 100, 40, 80, 130];

// ── Spawn level ───────────────────────────────────────────────
scr_level_init();
