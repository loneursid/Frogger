// scr_draw.gml
// Reusable drawing helpers called from object Draw events.

/// @func draw_frog_sprite(fx, fy, fdir, hopping)
/// Draws a direction-aware pixel-art frog at tile pixel position (fx, fy).
/// fdir: 0=up  1=down  2=right  3=left
/// Uses 5 px "macro pixels" on a 9×9 virtual grid for a chunky arcade look.
function draw_frog_sprite(fx, fy, fdir, hopping) {
    var _body = make_colour_rgb(80, 220, 30);   // bright lime green body
    var _dark = make_colour_rgb(30, 140, 10);   // dark green for legs
    var _hop  = make_colour_rgb(180, 255, 100); // hop-flash highlight

    switch (fdir) {

    // ── FACING UP (head at top, back legs spread at bottom) ──
    case 0:
        draw_set_colour(_dark);
        draw_rectangle(fx+0,  fy+30, fx+9,  fy+44, false); // left back leg
        draw_rectangle(fx+35, fy+30, fx+44, fy+44, false); // right back leg
        draw_set_colour(_body);
        draw_rectangle(fx+5,  fy+15, fx+39, fy+38, false); // body
        draw_rectangle(fx+10, fy+20, fx+34, fy+44, false); // lower body overlap
        draw_rectangle(fx+10, fy+4,  fx+34, fy+22, false); // head
        draw_set_colour(_dark);
        draw_rectangle(fx+1,  fy+18, fx+9,  fy+27, false); // left front foot
        draw_rectangle(fx+35, fy+18, fx+43, fy+27, false); // right front foot
        draw_set_colour(c_white);
        draw_rectangle(fx+8,  fy+4,  fx+18, fy+14, false); // left eye white
        draw_rectangle(fx+26, fy+4,  fx+36, fy+14, false); // right eye white
        draw_set_colour(c_black);
        draw_rectangle(fx+9,  fy+5,  fx+13, fy+9,  false); // left pupil (top = looking up)
        draw_rectangle(fx+31, fy+5,  fx+35, fy+9,  false); // right pupil
        break;

    // ── FACING DOWN (head at bottom, back legs spread at top) ──
    case 1:
        draw_set_colour(_dark);
        draw_rectangle(fx+0,  fy+0,  fx+9,  fy+14, false); // left back leg
        draw_rectangle(fx+35, fy+0,  fx+44, fy+14, false); // right back leg
        draw_set_colour(_body);
        draw_rectangle(fx+5,  fy+6,  fx+39, fy+29, false); // body
        draw_rectangle(fx+10, fy+0,  fx+34, fy+24, false); // upper body overlap
        draw_rectangle(fx+10, fy+22, fx+34, fy+40, false); // head
        draw_set_colour(_dark);
        draw_rectangle(fx+1,  fy+17, fx+9,  fy+26, false); // left front foot
        draw_rectangle(fx+35, fy+17, fx+43, fy+26, false); // right front foot
        draw_set_colour(c_white);
        draw_rectangle(fx+8,  fy+29, fx+18, fy+39, false); // left eye white
        draw_rectangle(fx+26, fy+29, fx+36, fy+39, false); // right eye white
        draw_set_colour(c_black);
        draw_rectangle(fx+9,  fy+34, fx+13, fy+38, false); // left pupil (bottom = looking down)
        draw_rectangle(fx+31, fy+34, fx+35, fy+38, false); // right pupil
        break;

    // ── FACING RIGHT (head at right, back legs spread at left) ──
    case 2:
        draw_set_colour(_dark);
        draw_rectangle(fx+0,  fy+0,  fx+14, fy+9,  false); // top-left back leg
        draw_rectangle(fx+0,  fy+35, fx+14, fy+44, false); // bottom-left back leg
        draw_set_colour(_body);
        draw_rectangle(fx+6,  fy+5,  fx+30, fy+39, false); // body
        draw_rectangle(fx+0,  fy+10, fx+24, fy+34, false); // left body overlap
        draw_rectangle(fx+22, fy+10, fx+42, fy+34, false); // head
        draw_set_colour(_dark);
        draw_rectangle(fx+17, fy+1,  fx+26, fy+9,  false); // top front foot
        draw_rectangle(fx+17, fy+35, fx+26, fy+43, false); // bottom front foot
        draw_set_colour(c_white);
        draw_rectangle(fx+30, fy+8,  fx+40, fy+18, false); // top eye white
        draw_rectangle(fx+30, fy+26, fx+40, fy+36, false); // bottom eye white
        draw_set_colour(c_black);
        draw_rectangle(fx+35, fy+9,  fx+39, fy+13, false); // top pupil (right = looking right)
        draw_rectangle(fx+35, fy+27, fx+39, fy+31, false); // bottom pupil
        break;

    // ── FACING LEFT (head at left, back legs spread at right) ──
    case 3:
        draw_set_colour(_dark);
        draw_rectangle(fx+30, fy+0,  fx+44, fy+9,  false); // top-right back leg
        draw_rectangle(fx+30, fy+35, fx+44, fy+44, false); // bottom-right back leg
        draw_set_colour(_body);
        draw_rectangle(fx+14, fy+5,  fx+38, fy+39, false); // body
        draw_rectangle(fx+20, fy+10, fx+44, fy+34, false); // right body overlap
        draw_rectangle(fx+2,  fy+10, fx+22, fy+34, false); // head
        draw_set_colour(_dark);
        draw_rectangle(fx+18, fy+1,  fx+27, fy+9,  false); // top front foot
        draw_rectangle(fx+18, fy+35, fx+27, fy+43, false); // bottom front foot
        draw_set_colour(c_white);
        draw_rectangle(fx+4,  fy+8,  fx+14, fy+18, false); // top eye white
        draw_rectangle(fx+4,  fy+26, fx+14, fy+36, false); // bottom eye white
        draw_set_colour(c_black);
        draw_rectangle(fx+5,  fy+9,  fx+9,  fy+13, false); // top pupil (left = looking left)
        draw_rectangle(fx+5,  fy+27, fx+9,  fy+31, false); // bottom pupil
        break;
    }

    // Hop-flash: bright centre blip for one hop animation cycle
    if (hopping) {
        draw_set_colour(_hop);
        draw_rectangle(fx+15, fy+17, fx+29, fy+27, false);
    }
}

/// @func draw_background()
/// Paints the full room background. Called from obj_game_manager Draw event.
function draw_background() {
    // HUD strip
    draw_set_colour(c_black);
    draw_rectangle(0, 0, ROOM_W - 1, HUD_H - 1, false);

    // Home row — deep green base
    draw_set_colour(make_colour_rgb(0, 100, 0));
    draw_rectangle(0, row_top(ROW_HOME), ROOM_W - 1, row_top(ROW_HOME) + TILE - 1, false);

    // Home bay alcoves (near-black openings at even columns 0,2,4,6,8)
    for (var _i = 0; _i < HOME_COUNT; _i++) {
        var _bx = _i * 2 * TILE;
        draw_set_colour(make_colour_rgb(0, 18, 0));
        draw_rectangle(_bx + 3, row_top(ROW_HOME) + 2, _bx + TILE - 4, row_top(ROW_HOME) + TILE - 1, false);
    }

    // River rows — bright cobalt blue (arcade-faithful)
    draw_set_colour(make_colour_rgb(0, 36, 188));
    draw_rectangle(0, row_top(ROW_RIVER0), ROOM_W - 1, row_top(ROW_RIVER4) + TILE - 1, false);

    // River shimmer lines — lighter blue horizontals across each river row
    draw_set_colour(make_colour_rgb(30, 90, 220));
    for (var _r = ROW_RIVER0; _r <= ROW_RIVER4; _r++) {
        draw_rectangle(0, row_top(_r) + 7,  ROOM_W - 1, row_top(_r) + 9,  false);
        draw_rectangle(0, row_top(_r) + 27, ROOM_W - 1, row_top(_r) + 29, false);
    }

    // Safe median — bright green
    draw_set_colour(make_colour_rgb(0, 160, 0));
    draw_rectangle(0, row_top(ROW_SAFE), ROOM_W - 1, row_top(ROW_SAFE) + TILE - 1, false);

    // Road rows — near-black asphalt
    draw_set_colour(make_colour_rgb(18, 18, 18));
    draw_rectangle(0, row_top(ROW_ROAD0), ROOM_W - 1, row_top(ROW_ROAD4) + TILE - 1, false);

    // Lane dividers — yellow dashes between each road row
    draw_set_colour(make_colour_rgb(220, 200, 0));
    for (var _r = ROW_ROAD0 + 1; _r <= ROW_ROAD4; _r++) {
        var _ly = row_top(_r);
        for (var _dx = 0; _dx < ROOM_W; _dx += 30) {
            draw_rectangle(_dx, _ly, _dx + 14, _ly + 2, false);
        }
    }

    // Starting strip — bright green
    draw_set_colour(make_colour_rgb(0, 160, 0));
    draw_rectangle(0, row_top(ROW_START), ROOM_W - 1, row_top(ROW_START) + TILE - 1, false);

    // Bottom strip (below play area)
    draw_set_colour(c_black);
    draw_rectangle(0, row_top(ROW_START) + TILE, ROOM_W - 1, ROOM_H - 1, false);
}

/// @func draw_hud()
/// Draws the HUD strip. Called from obj_game_manager Draw GUI event.
function draw_hud() {
    // Background
    draw_set_colour(c_black);
    draw_rectangle(0, 0, ROOM_W - 1, HUD_H - 1, false);

    var _secs = ceil(global.frog_timer / 60);

    // Lives — small frog squares, left-aligned
    draw_set_colour(make_colour_rgb(0, 200, 0));
    for (var _i = 0; _i < global.lives; _i++) {
        draw_rectangle(4 + _i * 13, 16, 12 + _i * 13, 28, false);
    }

    // Countdown timer — turns red below 10 s
    draw_set_colour((_secs <= 10) ? c_red : c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_font(-1);
    draw_text(4 + global.lives * 13 + 6, HUD_H div 2, string(_secs));

    // Hi-score — centred
    draw_set_colour(c_white);
    draw_set_halign(fa_center);
    draw_text(ROOM_W div 2, HUD_H div 2, "HI " + string(global.hi_score));

    // Score — right-aligned
    draw_set_halign(fa_right);
    draw_text(ROOM_W - 4, HUD_H div 2, string(global.score));

    // Round — below hi-score (small)
    draw_set_halign(fa_center);
    draw_set_colour(make_colour_rgb(200, 200, 100));
    draw_text_transformed(ROOM_W div 2, HUD_H - 9, "RND " + string(global.round), 0.8, 0.8, 0);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
