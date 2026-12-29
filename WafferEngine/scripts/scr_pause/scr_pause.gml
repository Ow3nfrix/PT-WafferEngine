function scr_toggle_gameplay_objects(_toggle) {
	if _toggle {
		instance_activate_all()
		with obj_escapespawn {
			if baddieID != noone 
				instance_deactivate_object(baddieID)
		}	
		exit;
	}
	with all {
		if object_index != obj_save
		&& object_index != obj_screen
		&& object_index != InputControllerObj
		&& object_index != fmodObject
		&& object_index != obj_particles && id != other.id 
			instance_deactivate_object(id)
	}
}
function screenshot_gameplay() {
	return sprite_create_from_surface(application_surface, 0, 0, surface_get_width(application_surface), surface_get_height(application_surface), false, false, 0, 0)
}
function screenshot_gui() {
	return sprite_create_from_surface(obj_screen.guiSurface, 0, 0, surface_get_width(obj_screen.guiSurface), surface_get_height(obj_screen.guiSurface), false, false, 0, 0)
}
function textures_offload(_texgroups, _after_load = noone) {
	with instance_create_depth(0, 0, -601, obj_loadingscreen) {
		afterLoad = _after_load
		load_arr = _texgroups
		if global.offload_tex != noone {
			offload_arr = array_create(0)
			array_copy(offload_arr, 0, global.offload_tex, 0, array_length(global.offload_tex))
			global.offload_tex = noone
		}
		return id;
	}
}
