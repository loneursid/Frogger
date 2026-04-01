// obj_vehicle — Step
x += veh_dir * veh_speed;

// Despawn when fully off the opposite edge (AC-V2)
var _vw = tile_width * TILE;
if (veh_dir ==  1 && x > ROOM_W)   { instance_destroy(); exit; }
if (veh_dir == -1 && x + _vw < 0)  { instance_destroy(); exit; }
