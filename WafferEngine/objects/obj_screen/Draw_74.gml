if !surface_exists(guiSurface)
	guiSurface = surface_create(display_get_gui_width(), display_get_gui_height());	

surface_set_target(guiSurface);

draw_clear_alpha(c_black, 0)

gpu_set_blendmode_ext_sepalpha(bm_src_alpha, bm_inv_src_alpha, bm_src_alpha, bm_dest_alpha)
gpu_set_blendequation_sepalpha(bm_eq_add, bm_eq_max)
