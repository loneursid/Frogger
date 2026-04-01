// obj_game_manager — Draw GUI  (HUD always on top, AC-UI1)
draw_hud();

// ── Pause overlay ─────────────────────────────────────────────
if (global.game_state == GS_PAUSED) {
    draw_set_alpha(0.55);
    draw_set_colour(c_black);
    draw_rectangle(0, 0, ROOM_W - 1, ROOM_H - 1, false);
    draw_set_alpha(1.0);

    draw_set_colour(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_font(-1);
    draw_text_transformed(ROOM_W div 2, ROOM_H div 2 - 40, "PAUSED", 2.5, 2.5, 0);
    draw_text_transformed(ROOM_W div 2, ROOM_H div 2 + 10, "P / ESC  to resume", 1.1, 1.1, 0);

    // Mute toggle button
    var _mx = ROOM_W div 2 - 50;
    var _my = ROOM_H div 2 + 50;
    draw_set_colour(make_colour_rgb(80, 80, 80));
    draw_rectangle(_mx, _my, _mx + 100, _my + 30, false);
    draw_set_colour(c_white);
    draw_text_transformed(ROOM_W div 2, _my + 7,
                          global.audio_muted ? "SOUND: OFF" : "SOUND: ON", 1.0, 1.0, 0);

    // Resume / Menu buttons
    var _ry = ROOM_H div 2 + 95;
    draw_set_colour(make_colour_rgb(0, 120, 0));
    draw_rectangle(ROOM_W div 2 - 60, _ry, ROOM_W div 2 + 60, _ry + 30, false);
    draw_set_colour(c_white);
    draw_text_transformed(ROOM_W div 2, _ry + 7, "RESUME", 1.0, 1.0, 0);

    var _qty = _ry + 40;
    draw_set_colour(make_colour_rgb(120, 0, 0));
    draw_rectangle(ROOM_W div 2 - 60, _qty, ROOM_W div 2 + 60, _qty + 30, false);
    draw_set_colour(c_white);
    draw_text_transformed(ROOM_W div 2, _qty + 7, "MAIN MENU", 1.0, 1.0, 0);

    // Handle button clicks
    if (mouse_check_button_pressed(mb_left)) {
        // Mute toggle
        if (mouse_x >= _mx && mouse_x <= _mx + 100 &&
            mouse_y >= _my && mouse_y <= _my + 30) {
            sfx_toggle_mute();
        }
        // Resume
        if (mouse_x >= ROOM_W div 2 - 60 && mouse_x <= ROOM_W div 2 + 60 &&
            mouse_y >= _ry && mouse_y <= _ry + 30) {
            global.game_state = GS_PLAYING;
        }
        // Main menu
        if (mouse_x >= ROOM_W div 2 - 60 && mouse_x <= ROOM_W div 2 + 60 &&
            mouse_y >= _qty && mouse_y <= _qty + 30) {
            room_goto(rm_menu);
        }
    }

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

// ── Round-complete banner ─────────────────────────────────────
if (global.game_state == GS_ROUNDWIN) {
    draw_set_alpha(0.4);
    draw_set_colour(c_black);
    draw_rectangle(0, ROOM_H div 2 - 40, ROOM_W - 1, ROOM_H div 2 + 40, false);
    draw_set_alpha(1.0);
    draw_set_colour(c_yellow);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_font(-1);
    draw_text_transformed(ROOM_W div 2, ROOM_H div 2, "ROUND COMPLETE!", 2.0, 2.0, 0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
