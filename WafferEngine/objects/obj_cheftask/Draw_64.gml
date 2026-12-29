if sprite_index != spr_player_newclothes {
	draw_sprite(sprite_index, image_index, x, y);
	draw_sprite(achievement_spr, achievement_index, x, y - 80);
} else {
	draw_self()
}
