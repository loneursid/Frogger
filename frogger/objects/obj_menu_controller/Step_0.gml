// obj_menu_controller — Step

// Keyboard: Enter or Space to start (AC-UI2)
if (keyboard_check_pressed(vk_return) || keyboard_check_pressed(vk_space)) {
    room_goto(rm_game);
    exit;
}

// PC quit (AC-UI2)
if (os_type != os_android && keyboard_check_pressed(vk_escape)) {
    game_end();
    exit;
}

// Android back button = quit app (AC-AND2 menu variant)
if (os_type == os_android && keyboard_check_pressed(vk_backspace)) {
    game_end();
    exit;
}

// Mouse / touch button clicks
if (mouse_check_button_pressed(mb_left)) {
    // START GAME button hitbox
    var _sx = ROOM_W div 2 - 85;
    var _sy = ROOM_H div 2 + 20;
    if (mouse_x >= _sx && mouse_x <= _sx + 170 &&
        mouse_y >= _sy && mouse_y <= _sy + 44) {
        room_goto(rm_game);
        exit;
    }

    // QUIT button (PC only)
    if (os_type != os_android) {
        var _qx = ROOM_W div 2 - 50;
        var _qy = ROOM_H div 2 + 78;
        if (mouse_x >= _qx && mouse_x <= _qx + 100 &&
            mouse_y >= _qy && mouse_y <= _qy + 34) {
            game_end();
            exit;
        }
    }
}
