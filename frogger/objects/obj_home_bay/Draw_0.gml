// obj_home_bay — Draw (arcade pixel art)

if (filled) {
    // ── Filled bay: mini pixel-art frog icon ──
    // Body
    draw_set_colour(make_colour_rgb(80, 220, 30));
    draw_rectangle(x + 12, y + 14, x + 32, y + 34, false);
    draw_rectangle(x + 16, y + 8,  x + 28, y + 20, false); // head lump
    // Back legs
    draw_set_colour(make_colour_rgb(30, 140, 10));
    draw_rectangle(x + 4,  y + 26, x + 13, y + 38, false);
    draw_rectangle(x + 31, y + 26, x + 40, y + 38, false);
    // Eyes
    draw_set_colour(c_white);
    draw_rectangle(x + 13, y + 8,  x + 19, y + 14, false);
    draw_rectangle(x + 25, y + 8,  x + 31, y + 14, false);
    draw_set_colour(c_black);
    draw_rectangle(x + 14, y + 9,  x + 17, y + 12, false);
    draw_rectangle(x + 27, y + 9,  x + 30, y + 12, false);
} else {
    // ── Empty bay: lily-pad style target ──
    // Outer ring (brighter green outline)
    draw_set_colour(make_colour_rgb(0, 180, 0));
    draw_rectangle(x + 6,  y + 3,  x + 38, y + 5,  false); // top bar
    draw_rectangle(x + 6,  y + 40, x + 38, y + 42, false); // bottom bar
    draw_rectangle(x + 3,  y + 6,  x + 5,  y + 39, false); // left bar
    draw_rectangle(x + 39, y + 6,  x + 41, y + 39, false); // right bar
    // Inner fill (dark green)
    draw_set_colour(make_colour_rgb(0, 50, 0));
    draw_rectangle(x + 6, y + 6, x + 38, y + 39, false);
    // Centre dot (target marker)
    draw_set_colour(make_colour_rgb(0, 120, 0));
    draw_rectangle(x + 18, y + 17, x + 26, y + 27, false);
}
