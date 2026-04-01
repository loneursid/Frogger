// obj_gameover_controller — Step  (AC-L3)

// Keyboard shortcuts
if (keyboard_check_pressed(vk_return) || keyboard_check_pressed(vk_space)) {
    room_goto(rm_game);
    exit;
}
if (keyboard_check_pressed(vk_escape)) {
    room_goto(rm_menu);
    exit;
}

// Android back = menu
if (os_type == os_android && keyboard_check_pressed(vk_backspace)) {
    room_goto(rm_menu);
    exit;
}

// Mouse / touch
if (mouse_check_button_pressed(mb_left)) {
    // PLAY AGAIN button
    if (mouse_x >= ROOM_W div 2 - 90 && mouse_x <= ROOM_W div 2 + 90 &&
        mouse_y >= ROOM_H div 2 + 30 && mouse_y <= ROOM_H div 2 + 74) {
        room_goto(rm_game);
        exit;
    }
    // MENU button
    if (mouse_x >= ROOM_W div 2 - 65 && mouse_x <= ROOM_W div 2 + 65 &&
        mouse_y >= ROOM_H div 2 + 85 && mouse_y <= ROOM_H div 2 + 119) {
        room_goto(rm_menu);
        exit;
    }
}
