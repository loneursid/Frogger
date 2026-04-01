// obj_frog — Create

depth = 10;   // drawn on top of platforms and vehicles

frog_col   = FROG_START_COL;
frog_row   = FROG_START_ROW;
x          = col_left(frog_col);
y          = row_top(frog_row);
frog_cx    = x + (TILE div 2);   // instance var — readable as other.frog_cx in with blocks

frog_state = FS_ALIVE;
hop_anim   = 0;    // counts down from 8 after each hop for a brief visual blip
frog_dir   = 0;   // 0=up 1=down 2=right 3=left  (for directional sprite)

// ── frog_move(dcol, drow) ─────────────────────────────────────
// Attempts to move the frog one tile. Handles boundary clamping,
// hop sound, and immediate post-landing checks (home bay, water).
frog_move = function(dcol, drow) {
    var _nc = frog_col + dcol;
    var _nr = frog_row + drow;

    // Boundary clamping (AC-F2)
    if (_nc < 0 || _nc >= GRID_COLS)  exit;
    if (_nr < ROW_HOME)               exit;
    if (_nr > ROW_START)              exit;

    // Update facing direction
    if      (drow < 0) frog_dir = 0;  // up
    else if (drow > 0) frog_dir = 1;  // down
    else if (dcol > 0) frog_dir = 2;  // right
    else               frog_dir = 3;  // left

    frog_col = _nc;
    frog_row = _nr;
    x        = col_left(frog_col);
    y        = row_top(frog_row);
    frog_cx  = x + (TILE div 2);
    hop_anim = 8;

    sfx_play(snd_hop);

    // ── Home row landing (AC-H1, AC-H2) ──────────────────────
    if (frog_row == ROW_HOME) {
        if (frog_col mod 2 == 0) {
            // Even column = bay opening
            scr_frog_home(frog_col div 2);
        } else {
            // Odd column = wall between bays
            scr_frog_die("squash");
        }
        exit;
    }

    // ── Immediate water check after hopping into river row ────
    if (frog_row >= ROW_RIVER0 && frog_row <= ROW_RIVER4) {
        var _on = false;
        with (obj_log) {
            if (row_index == other.frog_row) {
                if (other.frog_cx > x && other.frog_cx < x + log_size * TILE) {
                    _on = true;
                    break;
                }
            }
        }
        if (!_on) {
            with (obj_turtle) {
                if (row_index == other.frog_row && t_state != TS_SUBMERGED) {
                    if (other.frog_cx > x && other.frog_cx < x + t_count * TILE) {
                        _on = true;
                        break;
                    }
                }
            }
        }
        if (!_on) scr_frog_die("splash");
    }
};
