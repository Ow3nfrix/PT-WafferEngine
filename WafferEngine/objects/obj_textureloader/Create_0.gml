tex_list = noone;
tex_list = []
tex_pos = 0;
array_foreach(["tg_player", "tg_gameplay", "tg_effects", "tg_enemy", "tg_hud"], function(_value, _index) {
	var _tex_array = texturegroup_get_textures(_value)
	for (var i = 0; i < array_length(_tex_array); i++)
		array_push(tex_list, _tex_array[i])
})
tex_max = array_length(tex_list);
alarm[0] = 70;
