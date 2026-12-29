if array_length(tex_arr) > 0 {
	var tex = array_pop(tex_arr);
	texture_prefetch(tex);
	show_debug_message("Loading texture: " + string(tex));
	alarm[1] = 1;
	exit;
}
instance_destroy();
