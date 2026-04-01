// obj_turtle — Draw (arcade pixel art)
// Semi-transparent while diving/submerged to telegraph the hazard.

var _alpha = 1.0;
switch (t_state) {
    case TS_DIVING:    _alpha = max(0.15, t_timer / TURTLE_DIVE_DUR); break;
    case TS_SUBMERGED: _alpha = 0.15; break;
    case TS_RISING:    _alpha = min(1.0, 1.0 - (t_timer / TURTLE_RISE_DUR) + 0.1); break;
}

draw_set_alpha(_alpha);

for (var _i = 0; _i < t_count; _i++) {
    var _tx = x + _i * TILE;
    var _ty = y;

    // Shell base — bright arcade green
    draw_set_colour(make_colour_rgb(20, 180, 20));
    draw_rectangle(_tx + 8,  _ty + 5,  _tx + 36, _ty + 39, false); // tall rect
    draw_rectangle(_tx + 4,  _ty + 10, _tx + 40, _ty + 34, false); // wide rect (hex approx.)
    draw_rectangle(_tx + 12, _ty + 2,  _tx + 32, _ty + 42, false); // mid column

    // Shell centre pattern — darker hexagonal panel
    draw_set_colour(make_colour_rgb(10, 110, 10));
    draw_rectangle(_tx + 14, _ty + 9,  _tx + 30, _ty + 35, false);
    draw_rectangle(_tx + 10, _ty + 14, _tx + 34, _ty + 30, false);

    // Shell ridge lines (brighter green cross)
    draw_set_colour(make_colour_rgb(40, 200, 40));
    draw_rectangle(_tx + 13, _ty + 6,  _tx + 31, _ty + 8,  false); // top ridge
    draw_rectangle(_tx + 13, _ty + 36, _tx + 31, _ty + 38, false); // bottom ridge
    draw_rectangle(_tx + 6,  _ty + 14, _tx + 8,  _ty + 30, false); // left ridge
    draw_rectangle(_tx + 36, _ty + 14, _tx + 38, _ty + 30, false); // right ridge

    // Head — direction-aware, slightly lighter green
    draw_set_colour(make_colour_rgb(60, 210, 40));
    if (t_dir >= 0) { // group moves right, heads at right
        draw_rectangle(_tx + 36, _ty + 17, _tx + 44, _ty + 27, false);
    } else {           // group moves left, heads at left
        draw_rectangle(_tx + 0,  _ty + 17, _tx + 8,  _ty + 27, false);
    }

    // Eye on the head (tiny black dot)
    draw_set_colour(c_black);
    if (t_dir >= 0) {
        draw_rectangle(_tx + 41, _ty + 19, _tx + 43, _ty + 21, false);
    } else {
        draw_rectangle(_tx + 1,  _ty + 19, _tx + 3,  _ty + 21, false);
    }

    // Flippers — four stubby legs
    draw_set_colour(make_colour_rgb(30, 150, 20));
    draw_rectangle(_tx + 3,  _ty + 6,  _tx + 9,  _ty + 14, false); // top-left
    draw_rectangle(_tx + 35, _ty + 6,  _tx + 41, _ty + 14, false); // top-right
    draw_rectangle(_tx + 3,  _ty + 30, _tx + 9,  _ty + 38, false); // bottom-left
    draw_rectangle(_tx + 35, _ty + 30, _tx + 41, _ty + 38, false); // bottom-right
}

draw_set_alpha(1.0);
