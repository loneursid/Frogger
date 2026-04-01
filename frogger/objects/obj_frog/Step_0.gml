// obj_frog — Step

if (global.game_state != GS_PLAYING) exit;
if (frog_state == FS_DEAD) exit;

// ── Platform riding + water/carry-off-screen death ────────────
// (river zone: rows 1–5)
if (frog_row >= ROW_RIVER0 && frog_row <= ROW_RIVER4) {
    frog_cx = x + (TILE div 2);

    var _found = false;
    var _carry = 0;

    // Check logs (AC-F5)
    with (obj_log) {
        if (row_index == other.frog_row) {
            if (other.frog_cx > x && other.frog_cx < x + log_size * TILE) {
                _found = true;
                _carry = log_dir * log_speed;
                break;
            }
        }
    }

    // Check turtles (AC-F6, AC-F7)
    if (!_found) {
        with (obj_turtle) {
            if (row_index == other.frog_row) {
                if (other.frog_cx > x && other.frog_cx < x + t_count * TILE) {
                    if (t_state == TS_SUBMERGED) {
                        // Fully submerged — frog sinks (AC-F7)
                        scr_frog_die("splash");
                        exit;
                    }
                    _found = true;
                    _carry = t_dir * t_speed;
                    break;
                }
            }
        }
    }

    if (!_found) {
        // Stepped onto open water (AC-F4)
        scr_frog_die("splash");
        exit;
    }

    // Apply platform carry (AC-F5, AC-F6)
    x      += _carry;
    frog_cx = x + (TILE div 2);

    // Carried off-screen (AC-F8)
    if (frog_cx < 0 || frog_cx > ROOM_W) {
        scr_frog_die("splash");
        exit;
    }
}

// ── Keyboard / touch input (AC-IN1) ──────────────────────────
// keyboard_check_pressed fires once per physical key press, satisfying AC-IN1.
if (keyboard_check_pressed(vk_up)    || keyboard_check_pressed(ord("W"))) {
    frog_move(0, -1);
}
if (global.game_state != GS_PLAYING) exit;

if (keyboard_check_pressed(vk_down)  || keyboard_check_pressed(ord("S"))) {
    frog_move(0,  1);
}
if (global.game_state != GS_PLAYING) exit;

if (keyboard_check_pressed(vk_left)  || keyboard_check_pressed(ord("A"))) {
    frog_move(-1, 0);
}
if (global.game_state != GS_PLAYING) exit;

if (keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"))) {
    frog_move(1,  0);
}
if (global.game_state != GS_PLAYING) exit;

// ── Vehicle collision (AC-F3) — checked every frame ──────────
if (frog_row >= ROW_ROAD0 && frog_row <= ROW_ROAD4) {
    var _fl = x + 3;
    var _fr = x + TILE - 3;
    with (obj_vehicle) {
        if (row_index == other.frog_row) {
            var _vr = x + tile_width * TILE;
            if (x < _fr && _vr > _fl) {
                scr_frog_die("squash");
                exit;
            }
        }
    }
}
