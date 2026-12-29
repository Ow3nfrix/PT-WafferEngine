tex_arr = []
for (var i = 0; i < array_length(load_arr); i++) {
	
	var _tex_array = texturegroup_get_textures(load_arr[i]);
	
	for (var j = 0; j < array_length(_tex_array); j++)
		array_push(tex_arr, _tex_array[j]);
	
}
if is_array(offload_arr) {
	for (var i = 0; i < array_length(offload_arr); i++) {
		texture_flush(offload_arr[i]);
		show_debug_message("Flushing texture: " +  string(offload_arr[i]));
	}
}
global.offload_tex = []
array_copy(global.offload_tex, 0, tex_arr, 0, array_length(tex_arr));
alarm[1] = 1;
