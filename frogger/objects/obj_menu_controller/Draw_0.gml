// obj_menu_controller — Draw  (AC-UI2)

draw_set_font(-1);

// ── Background ────────────────────────────────────────────────
draw_set_colour(c_black);
draw_rectangle(0, 0, ROOM_W - 1, ROOM_H - 1, false);

// Decorative river band
draw_set_colour(make_colour_rgb(20, 55, 160));
draw_rectangle(0, 200, ROOM_W - 1, 330, false);

// Decorative road band
draw_set_colour(make_colour_rgb(45, 45, 45));
draw_rectangle(0, 380, ROOM_W - 1, 510, false);

// Decorative grass
draw_set_colour(make_colour_rgb(34, 100, 34));
draw_rectangle(0, 140, ROOM_W - 1, 199, false);
draw_rectangle(0, 331, ROOM_W - 1, 379, false);
draw_rectangle(0, 511, ROOM_W - 1, ROOM_H - 1, false);

// ── Title ─────────────────────────────────────────────────────
draw_set_colour(c_yellow);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_text_transformed(ROOM_W div 2, 50, "FROGGER", 3.5, 3.5, 0);

// ── Hi-score ──────────────────────────────────────────────────
draw_set_colour(c_white);
draw_text_transformed(ROOM_W div 2, 125, "HI  " + string(global.hi_score), 1.4, 1.4, 0);

// ── START GAME button ─────────────────────────────────────────
var _sx = ROOM_W div 2 - 85;
var _sy = ROOM_H div 2 + 20;
draw_set_colour(make_colour_rgb(0, 170, 0));
draw_rectangle(_sx, _sy, _sx + 170, _sy + 44, false);
draw_set_colour(c_white);
draw_text_transformed(ROOM_W div 2, _sy + 10, "START GAME", 1.4, 1.4, 0);

// Press any key hint
draw_set_colour(make_colour_rgb(160, 160, 160));
draw_text_transformed(ROOM_W div 2, _sy + 54, "or ENTER / SPACE", 0.9, 0.9, 0);

// ── QUIT button (PC only) ─────────────────────────────────────
if (os_type != os_android) {
    var _qx = ROOM_W div 2 - 50;
    var _qy = ROOM_H div 2 + 78;
    draw_set_colour(make_colour_rgb(160, 40, 40));
    draw_rectangle(_qx, _qy, _qx + 100, _qy + 34, false);
    draw_set_colour(c_white);
    draw_text_transformed(ROOM_W div 2, _qy + 8, "QUIT", 1.2, 1.2, 0);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
