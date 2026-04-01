// scr_spawner.gml
// Level initialisation, entity spawning, and frog life-cycle helpers.

/// @func scr_level_init()
/// Destroys all level entities and builds a fresh layout for the current round.
function scr_level_init() {
    with (obj_home_bay) instance_destroy();
    with (obj_log)      instance_destroy();
    with (obj_turtle)   instance_destroy();
    with (obj_vehicle)  instance_destroy();

    // ── Home bays at even columns 0, 2, 4, 6, 8 ──────────────
    global.home_filled = array_create(HOME_COUNT, false);
    for (var _i = 0; _i < HOME_COUNT; _i++) {
        var _bay = instance_create_layer(col_left(_i * 2), row_top(ROW_HOME),
                                          "Instances", obj_home_bay);
        _bay.bay_index = _i;
    }

    // ── River platforms ───────────────────────────────────────
    // Row 1: 3-tile logs, right, 3 logs
    _spawn_river_row(ROW_RIVER0,     1, 1.5, "log",    3, 3);
    // Row 2: 2-turtle groups, left, 3 groups
    _spawn_river_row(ROW_RIVER0 + 1,-1, 2.0, "turtle", 2, 3);
    // Row 3: 4-tile logs, right, 2 logs
    _spawn_river_row(ROW_RIVER0 + 2, 1, 1.0, "log",    4, 2);
    // Row 4: 2-tile logs, left, 4 logs
    _spawn_river_row(ROW_RIVER0 + 3,-1, 2.5, "log",    2, 4);
    // Row 5: 3-turtle groups, right, 2 groups
    _spawn_river_row(ROW_RIVER0 + 4, 1, 1.5, "turtle", 3, 2);

    // ── Initial frog ──────────────────────────────────────────
    scr_spawn_frog();
}

/// @func _spawn_river_row(row, dir, base_spd, kind, size, count)
/// Internal helper — spawns `count` platforms of a given kind in one river row.
function _spawn_river_row(row, dir, base_spd, kind, size, count) {
    var _spd = base_spd * global.speed_mult;
    var _gap = ROOM_W / count;
    var _y   = row_top(row);
    for (var _i = 0; _i < count; _i++) {
        var _x = _i * _gap;
        if (kind == "log") {
            var _inst = instance_create_layer(_x, _y, "Instances", obj_log);
            _inst.log_dir   = dir;
            _inst.log_speed = _spd;
            _inst.log_size  = size;
            _inst.row_index = row;
        } else {
            var _inst = instance_create_layer(_x, _y, "Instances", obj_turtle);
            _inst.t_dir    = dir;
            _inst.t_speed  = _spd;
            _inst.t_count  = size;
            _inst.row_index = row;
            // Stagger dive timers so groups don't dive simultaneously
            _inst.t_timer  = TURTLE_SURFACE_BASE + irandom(120) - 60;
        }
    }
}

/// @func scr_spawn_frog()
/// Destroys any existing frog instance and creates a fresh one at the start strip.
function scr_spawn_frog() {
    if (global.frog_id != noone && instance_exists(global.frog_id)) {
        instance_destroy(global.frog_id);
    }
    global.frog_id    = instance_create_layer(col_left(FROG_START_COL),
                                               row_top(FROG_START_ROW),
                                               "Instances", obj_frog);
    global.frog_timer = TIMER_SECS * 60;
    global.game_state = GS_PLAYING;
}

/// @func scr_frog_die(death_type)
/// Triggers a frog death. death_type: "squash" | "splash"
function scr_frog_die(death_type) {
    if (global.game_state != GS_PLAYING) exit;

    global.lives      = max(0, global.lives - 1);
    global.hi_score   = max(global.score, global.hi_score);
    global.game_state = GS_DEATH;
    global.death_timer = DEATH_DELAY;

    if (death_type == "squash") {
        sfx_play(snd_death_squash);
    } else {
        sfx_play(snd_death_splash);
    }

    if (global.frog_id != noone && instance_exists(global.frog_id)) {
        global.frog_id.frog_state = FS_DEAD;
    }
}

/// @func scr_frog_home(bay_idx)
/// Called when the frog successfully lands on a home bay tile.
function scr_frog_home(bay_idx) {
    // Occupied bay → death (AC-H2)
    if (global.home_filled[bay_idx]) {
        scr_frog_die("squash");
        exit;
    }

    // Mark bay filled
    global.home_filled[bay_idx] = true;
    with (obj_home_bay) {
        if (bay_index == bay_idx) filled = true;
    }

    // Score: home points + timer bonus
    var _secs_left = ceil(global.frog_timer / 60);
    global.score  += PTS_HOME + _secs_left * PTS_TIMER;

    // Extra life every PTS_EXTRA_LIFE points
    var _prev = floor((global.score - PTS_HOME - _secs_left * PTS_TIMER) / PTS_EXTRA_LIFE);
    if (floor(global.score / PTS_EXTRA_LIFE) > _prev) {
        global.lives += 1;
    }

    global.hi_score = max(global.score, global.hi_score);
    sfx_play(snd_home);

    // Stop the frog
    if (global.frog_id != noone && instance_exists(global.frog_id)) {
        global.frog_id.frog_state = FS_DEAD;
    }

    // Check round complete (AC-H3)
    var _all = true;
    for (var _i = 0; _i < HOME_COUNT; _i++) {
        if (!global.home_filled[_i]) { _all = false; break; }
    }

    if (_all) {
        global.score      += PTS_ROUND;
        global.hi_score    = max(global.score, global.hi_score);
        global.game_state  = GS_ROUNDWIN;
        global.death_timer = ROUNDWIN_DELAY;
        sfx_play(snd_round_complete);
    } else {
        global.game_state  = GS_HOMED;
        global.death_timer = HOMED_DELAY;
    }
}
