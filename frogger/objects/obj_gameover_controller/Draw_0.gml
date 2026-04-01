// obj_gameover_controller — Draw  (AC-L3, AC-L4)

draw_set_font(-1);

// ── Background ────────────────────────────────────────────────
draw_set_colour(c_black);
draw_rectangle(0, 0, ROOM_W - 1, ROOM_H - 1, false);

// Subtle red vignette band
draw_set_colour(make_colour_rgb(60, 0, 0));
draw_rectangle(0, 160, ROOM_W - 1, 220, false);

draw_set_halign(fa_center);
draw_set_valign(fa_top);

// ── GAME OVER title ───────────────────────────────────────────
draw_set_colour(c_red);
draw_text_transformed(ROOM_W div 2, 170, "GAME OVER", 2.5, 2.5, 0);

// ── Score / hi-score ──────────────────────────────────────────
draw_set_colour(c_white);
draw_text_transformed(ROOM_W div 2, 290, "SCORE", 1.2, 1.2, 0);
draw_text_transformed(ROOM_W div 2, 316, string(global.score), 2.0, 2.0, 0);

draw_text_transformed(ROOM_W div 2, 370, "BEST", 1.0, 1.0, 0);
draw_text_transformed(ROOM_W div 2, 390, string(global.hi_score), 1.6, 1.6, 0);

// New hi-score banner (AC-L4)
if (global.new_hi_score) {
    draw_set_colour(c_yellow);
    draw_text_transformed(ROOM_W div 2, 430, "NEW HIGH SCORE!", 1.6, 1.6, 0);
}

// ── PLAY AGAIN button ─────────────────────────────────────────
var _py = ROOM_H div 2 + 30;
draw_set_colour(make_colour_rgb(0, 150, 0));
draw_rectangle(ROOM_W div 2 - 90, _py, ROOM_W div 2 + 90, _py + 44, false);
draw_set_colour(c_white);
draw_text_transformed(ROOM_W div 2, _py + 10, "PLAY AGAIN", 1.4, 1.4, 0);

// ── MENU button ───────────────────────────────────────────────
var _my = _py + 55;
draw_set_colour(make_colour_rgb(60, 60, 180));
draw_rectangle(ROOM_W div 2 - 65, _my, ROOM_W div 2 + 65, _my + 34, false);
draw_set_colour(c_white);
draw_text_transformed(ROOM_W div 2, _my + 8, "MAIN MENU", 1.1, 1.1, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
