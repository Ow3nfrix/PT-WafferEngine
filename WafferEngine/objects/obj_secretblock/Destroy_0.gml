addToSaveroom()
repeat 2 {
	with create_debris(x + random_range(0, sprite_width), y + random_range(0, sprite_height), particlespr) {
		hsp = random_range(-5, 5);
		vsp = random_range(-10, 10);
		image_speed = 0.35;
	}
}
destroyTiles()
fmod_play_multiple("event:/SFX/misc/destroyblock", x + 16, y + 16)
ds_list_add(global.saveroom, id);
