
for (var xx = bbox_left; xx < bbox_right; xx += 32) {
	for (var yy = bbox_top; yy < bbox_bottom; yy += 32) {
		var i = 0;
		repeat sprite_get_number(spr_plugdebris) {
			with create_debris(xx + 16, yy + 16, spr_plugdebris)
				image_index = i;
			i++;
		}
	}
}
fmod_play_multiple("event:/SFX/misc/destroyblock", x + (sprite_width * 0.5), y + (sprite_height * 0.5))
addToSaveroom()
