// obj_frog — Draw

// Death flash: blink every 4 frames while dead
if (frog_state == FS_DEAD) {
    if ((global.death_timer div 4) mod 2 == 0) exit;
}

if (hop_anim > 0) hop_anim -= 1;

draw_frog_sprite(x, y, frog_dir, hop_anim > 0);
