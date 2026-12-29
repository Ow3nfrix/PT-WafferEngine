gameframe_update()
var ww = window_get_width()
var wh = window_get_height()
var mx = display_mouse_get_x()
var my = display_mouse_get_y()
if (windowWidth != ww || windowHeight != wh) && window_has_focus() {
	windowWidth = ww
	windowHeight = wh	
	switch scaleMode {
		case 0:
			screenWidth = 960
			screenHeight = 540
			guiWidth = 960
			guiHeight = 540
			display_set_gui_size(guiWidth, guiHeight)
			break
		case 1: // ultrawide
			screenWidth = ww
			screenHeight = wh
			guiWidth = ww
			guiHeight = wh
			display_set_gui_size(screenWidth, screenHeight)
			surface_resize(application_surface, screenWidth, screenHeight)
			break
	}
}

if (mouseX != mx || mouseY != my) {
	mouseX = mx
	mouseY = my
	inactive = 100
}

inactive = max(inactive - 1, 0)
gameframe_alpha = approach(gameframe_alpha, sign(inactive), 0.05)





