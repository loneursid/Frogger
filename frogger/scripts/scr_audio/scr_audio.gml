// scr_audio.gml
// All sound playback routes through sfx_play() to honour the global mute flag.

/// @func sfx_play(snd)
/// Plays a sound unless the game is muted.
function sfx_play(snd) {
    if (!global.audio_muted) {
        audio_play_sound(snd, 0, false);
    }
}

/// @func sfx_toggle_mute()
/// Toggles mute on/off and stops all audio when muting.
function sfx_toggle_mute() {
    global.audio_muted = !global.audio_muted;
    if (global.audio_muted) {
        audio_stop_all();
    }
}
