xscroll++
var _show = is_boss(level) ? hats > 0 : highscore > 0
if (!pizza && _show && bbox_in_camera(view_camera[0], 0) && distance_to_object(obj_player) < 150) {
	pizza = true;
	if !is_boss(level) {
		with instance_create_depth(x, y - 540, depth - 1, obj_startgate_pizza) {
			y_to = other.y + (other.sprite_height * 0.5) - 125;
			highscore = [];
			highscorepos = 0;
			var s = string(other.highscore);
			for (var i = 1; i <= string_length(s); i++) {
				var c = string_char_at(s, i);
				array_push(highscore, [c, 0, 0]);
			}
			rank_index = string_pos(other.rank, "dcbasp") - 1
			var _sprs = [spr_pizzascore_pepper, spr_pizzascore_pepperoni, spr_pizzascore_olive, spr_pizzascore_shroom]
			if rank_index != -1 {
				sprites = []
				array_copy(sprites, 0, _sprs, 0, rank_index)
			}
		}
	} else {
		with instance_create_depth(x, y + (sprite_height * 0.5) - 125, depth - 1, obj_startgate_hats) {
			hats = other.hats
			extrahats = other.extrahats
			rank_index = string_pos(other.rank, "dcbasp") - 1
		}
	}
}