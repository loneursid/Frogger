// obj_turtle — Step  (AC-R2 dive cycle)
x += t_dir * t_speed;

// Wrap
var _tw = t_count * TILE;
if (t_dir ==  1 && x > ROOM_W)   x = -_tw;
if (t_dir == -1 && x + _tw < 0)  x =  ROOM_W;

// Dive state machine
t_timer -= 1;
switch (t_state) {
    case TS_SURFACE:
        if (t_timer <= 0) {
            t_state = TS_DIVING;
            t_timer = TURTLE_DIVE_DUR;
        }
        break;
    case TS_DIVING:
        if (t_timer <= 0) {
            t_state = TS_SUBMERGED;
            t_timer = t_sub_duration;
        }
        break;
    case TS_SUBMERGED:
        if (t_timer <= 0) {
            t_state = TS_RISING;
            t_timer = TURTLE_RISE_DUR;
        }
        break;
    case TS_RISING:
        if (t_timer <= 0) {
            t_state = TS_SURFACE;
            t_timer = TURTLE_SURFACE_BASE + irandom(60);
        }
        break;
}
