while surface_get_target() > -1
	surface_reset_target()

gpu_push_state();
gpu_set_texfilter(global.texfilter)

shader_set(shd_gui_brighten)

if surface_exists(guiSurface)
	draw_surface(guiSurface, 0, 0)

shader_reset()

gpu_pop_state();

gameframe_draw()