// obj_log — Draw (arcade pixel art)
var _lw = log_size * TILE;

// Main log body — rich warm brown
draw_set_colour(make_colour_rgb(160, 82, 45));
draw_rectangle(x + 1, y + 7, x + _lw - 2, y + 37, false);

// End-cap shading (darker brown caps, like cut wood)
draw_set_colour(make_colour_rgb(90, 44, 18));
draw_rectangle(x + 1,        y + 7, x + 9,        y + 37, false);
draw_rectangle(x + _lw - 10, y + 7, x + _lw - 2,  y + 37, false);

// Annual ring on left cap
draw_set_colour(make_colour_rgb(120, 60, 25));
draw_rectangle(x + 3, y + 16, x + 7, y + 28, false);
draw_rectangle(x + 4, y + 12, x + 6, y + 32, false);

// Horizontal wood-grain lines across the body
draw_set_colour(make_colour_rgb(120, 60, 22));
draw_rectangle(x + 10, y + 12, x + _lw - 11, y + 15, false);
draw_rectangle(x + 10, y + 21, x + _lw - 11, y + 24, false);
draw_rectangle(x + 10, y + 30, x + _lw - 11, y + 33, false);

// Top-edge highlight (lighter strip — simulates ambient lighting)
draw_set_colour(make_colour_rgb(210, 130, 75));
draw_rectangle(x + 10, y + 8, x + _lw - 11, y + 11, false);

// Vertical section dividers between tiles (darker bark lines)
draw_set_colour(make_colour_rgb(90, 44, 18));
for (var _i = 1; _i < log_size; _i++) {
    draw_rectangle(x + _i * TILE - 1, y + 8, x + _i * TILE + 1, y + 36, false);
}
