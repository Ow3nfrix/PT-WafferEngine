var len = array_length(tex_list);
if len > 0 {
	var tex = array_pop(tex_list);
	show_debug_message("Loading texture: " + string(tex));
	texture_prefetch(tex);
	alarm[0] = 1;
	exit;
}
with obj_save
	options.ensureLoad()
room_goto(rm_initobjects);
screen_apply_vsync();

