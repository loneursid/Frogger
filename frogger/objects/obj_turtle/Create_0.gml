// obj_turtle — Create
// Default values; overwritten by scr_spawner immediately after creation.
depth = 55;

t_dir          = 1;
t_speed        = 1.5;
t_count        = 2;      // number of turtles in the group
row_index      = ROW_RIVER0;
t_state        = TS_SURFACE;
t_timer        = TURTLE_SURFACE_BASE;
t_sub_duration = TURTLE_SUB_BASE;   // updated by obj_game_manager on new rounds (AC-D2)
