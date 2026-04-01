// obj_menu_controller — Create

depth = 0;

// Load hi-score on first ever launch
if (!variable_global_exists("hi_score")) {
    ini_open("frogger.ini");
    global.hi_score = ini_read_real("game", "hi_score", 0);
    ini_close();
}
if (!variable_global_exists("audio_muted")) {
    global.audio_muted = false;
}
