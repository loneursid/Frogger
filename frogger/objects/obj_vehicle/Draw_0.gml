// obj_vehicle — Draw (arcade pixel art)
var _vw = tile_width * TILE;
var _bc, _ac; // body colour, accent (windscreen) colour

switch (veh_type) {
    case VT_CAR:
        _bc = make_colour_rgb(160, 0, 220);   // purple — arcade faithful
        _ac = make_colour_rgb(220, 170, 255); // lavender windscreen
        break;
    case VT_TRUCK:
        _bc = make_colour_rgb(220, 160, 0);   // golden yellow
        _ac = make_colour_rgb(255, 220, 80);  // light yellow cab window
        break;
    case VT_RACECAR:
        _bc = make_colour_rgb(180, 240, 255); // light cyan
        _ac = make_colour_rgb(80,  160, 255); // blue tint windscreen
        break;
    default:
        _bc = c_white; _ac = c_silver;
}

// Wheel blocks (drawn first so body overlaps their inner edge)
draw_set_colour(make_colour_rgb(30, 30, 30));
draw_rectangle(x + 1,        y + 32, x + 11,       y + 44, false);
draw_rectangle(x + _vw - 12, y + 32, x + _vw - 2,  y + 44, false);
if (tile_width >= 2) {
    draw_rectangle(x + 1,        y + 0,  x + 11,       y + 12, false);
    draw_rectangle(x + _vw - 12, y + 0,  x + _vw - 2,  y + 12, false);
}

// Main body
draw_set_colour(_bc);
draw_rectangle(x + 2, y + 9, x + _vw - 3, y + 35, false);

// Windscreen / cab window on the leading end
draw_set_colour(_ac);
if (veh_type == VT_TRUCK) {
    var _cx = (veh_dir > 0) ? (x + _vw - 22) : (x + 3);
    draw_rectangle(_cx, y + 11, _cx + 18, y + 26, false);
} else {
    var _wx = (veh_dir > 0) ? (x + _vw - 19) : (x + 5);
    draw_rectangle(_wx, y + 11, _wx + 13, y + 25, false);
}

// Headlights — small bright rectangles on the front edge
draw_set_colour(make_colour_rgb(255, 255, 180));
if (veh_dir > 0) {
    draw_rectangle(x + _vw - 4, y + 13, x + _vw - 2, y + 18, false);
    draw_rectangle(x + _vw - 4, y + 26, x + _vw - 2, y + 31, false);
} else {
    draw_rectangle(x + 1, y + 13, x + 3, y + 18, false);
    draw_rectangle(x + 1, y + 26, x + 3, y + 31, false);
}

// Wheel hub highlight (grey square centred on each wheel block)
draw_set_colour(make_colour_rgb(80, 80, 80));
draw_rectangle(x + 3,        y + 34, x + 9,       y + 42, false);
draw_rectangle(x + _vw - 10, y + 34, x + _vw - 4, y + 42, false);
if (tile_width >= 2) {
    draw_rectangle(x + 3,        y + 2,  x + 9,       y + 10, false);
    draw_rectangle(x + _vw - 10, y + 2,  x + _vw - 4, y + 10, false);
}
