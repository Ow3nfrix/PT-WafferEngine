if state == 0 {
	fade = min(fade + 0.1, 1.2)
	if fade == 1.2 {
		if is_array(offload_arr) || is_array(load_arr) {
			with instance_create_depth(0, 0, -601, obj_loadingscreen) {
				load_arr = other.load_arr;
				offload_arr = other.offload_arr
			}	
			offload_arr = noone
			load_arr = noone
		} else {
			room = targetRoom
			state++
		}
	}
} else if state == 1 {
	fade = max(fade - 0.1, 0)
	if fade == 0
		instance_destroy()
}