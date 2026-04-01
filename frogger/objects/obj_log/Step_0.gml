// obj_log — Step  (AC-R1)
x += log_dir * log_speed;

// Wrap: re-enter from opposite side when fully off-screen
var _lw = log_size * TILE;
if (log_dir ==  1 && x > ROOM_W)    x = -_lw;
if (log_dir == -1 && x + _lw < 0)   x =  ROOM_W;
