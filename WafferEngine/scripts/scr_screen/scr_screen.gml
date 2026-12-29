function screen_apply_size_delayed() {
	obj_save.alarm[1] = 2;
}

function screen_apply_size() {
	if gameframe_get_fullscreen() == 0
		gameframe_restore();
	window_set_size(global.windowResolutions[global.windowRes][0], global.windowResolutions[global.windowRes][1]);
	obj_save.alarm[0] = 2;
}

function screen_apply_vsync() {
	if room == loadingroom
		exit;
	display_reset(0, global.options.vsync);
}
function screen_apply_fullscreen(_fullscreen) {
	gameframe_set_fullscreen(_fullscreen);
	if _fullscreen == 0
		obj_save.alarm[0] = 1
}
