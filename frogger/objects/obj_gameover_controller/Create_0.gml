// obj_gameover_controller — Create
depth = 0;

// Ensure globals have sensible defaults if somehow arrived here cold
if (!variable_global_exists("score"))         global.score         = 0;
if (!variable_global_exists("hi_score"))      global.hi_score      = 0;
if (!variable_global_exists("new_hi_score"))  global.new_hi_score  = false;
