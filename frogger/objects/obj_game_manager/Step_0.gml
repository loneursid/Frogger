// obj_game_manager — Step

switch (global.game_state) {

    // ── Normal play ───────────────────────────────────────────
    case GS_PLAYING:
        // Per-frog countdown (AC-T1)
        if (global.frog_id != noone && instance_exists(global.frog_id)) {
            global.frog_timer -= 1;
            if (global.frog_timer <= 0) {
                scr_frog_die("splash");
                break;
            }
            // Time-warning tick below 10 s (AC-AU1 context, Section 7)
            if (global.frog_timer > 0 && global.frog_timer <= 10 * 60
                    && (global.frog_timer mod 60) == 0) {
                sfx_play(snd_time_warning);
            }
        }

        // Vehicle spawning (AC-V1)
        var _n = array_length(vlanes);
        for (var _i = 0; _i < _n; _i++) {
            vtimers[_i] -= 1;
            if (vtimers[_i] <= 0) {
                var _lane  = vlanes[_i];
                var _row   = _lane[0];
                var _dir   = _lane[1];
                var _bspd  = _lane[2];
                var _vtype = _lane[3];
                var _tw    = _lane[4];
                var _ival  = _lane[5];

                // Entry position: off-screen on the entry side
                var _vx = (_dir == 1) ? (-_tw * TILE) : ROOM_W;
                var _vy = row_top(_row);

                var _v        = instance_create_layer(_vx, _vy, "Instances", obj_vehicle);
                _v.row_index  = _row;
                _v.veh_dir    = _dir;
                _v.veh_speed  = _bspd * global.speed_mult;
                _v.veh_type   = _vtype;
                _v.tile_width = _tw;

                // Reset timer with mild jitter (AC-V1)
                vtimers[_i] = _ival + irandom(24) - 12;
            }
        }

        // Pause (AC-PC1, AC-AND2)
        if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("P"))) {
            global.game_state = GS_PAUSED;
        }
        if (os_type == os_android && keyboard_check_pressed(vk_backspace)) {
            global.game_state = GS_PAUSED;
        }
        break;

    // ── Life lost or bay reached — waiting to respawn ─────────
    case GS_DEATH:
    case GS_HOMED:
        global.death_timer -= 1;
        if (global.death_timer <= 0) {
            if (global.game_state == GS_DEATH && global.lives <= 0) {
                // Game over (AC-L3)
                global.new_hi_score = (global.score > 0 && global.score >= global.hi_score);
                ini_open("frogger.ini");
                ini_write_real("game", "hi_score", global.hi_score);
                ini_close();
                room_goto(rm_gameover);
            } else {
                scr_spawn_frog();
            }
        }
        break;

    // ── All bays filled — show round-complete then start next round ──
    case GS_ROUNDWIN:
        global.death_timer -= 1;
        if (global.death_timer <= 0) {
            // Advance round (AC-D1)
            global.round      += 1;
            global.speed_mult  = min(global.speed_mult * SPEED_MULT_INC, SPEED_MULT_CAP);

            // Update turtle submerge durations for rounds beyond 3 (AC-D2)
            with (obj_turtle) {
                t_sub_duration = floor(TURTLE_SUB_BASE
                                       * power(1.1, max(0, global.round - 4)));
            }

            // Rebuild river platforms at updated speed
            with (obj_log)    instance_destroy();
            with (obj_turtle) instance_destroy();
            _spawn_river_row(ROW_RIVER0,     1, 1.5, "log",    3, 3);
            _spawn_river_row(ROW_RIVER0 + 1,-1, 2.0, "turtle", 2, 3);
            _spawn_river_row(ROW_RIVER0 + 2, 1, 1.0, "log",    4, 2);
            _spawn_river_row(ROW_RIVER0 + 3,-1, 2.5, "log",    2, 4);
            _spawn_river_row(ROW_RIVER0 + 4, 1, 1.5, "turtle", 3, 2);

            // Reset home bays
            with (obj_home_bay) filled = false;
            global.home_filled = array_create(HOME_COUNT, false);

            // Reset vehicle timers
            vtimers = [60, 100, 40, 80, 130];

            scr_spawn_frog();
        }
        break;

    // ── Paused ────────────────────────────────────────────────
    case GS_PAUSED:
        if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("P"))) {
            global.game_state = GS_PLAYING;
        }
        // Android back while paused → show options (here: resume or menu)
        // Tapping Resume handled in Draw GUI button check
        break;
}
