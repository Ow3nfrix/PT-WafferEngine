addToSaveroom()
repeat 8 * max(abs(image_xscale), abs(image_yscale)) {
	with create_debris(x + random_range(0, sprite_width), y + random_range(0, sprite_height), particlespr) {
		hsp = random_range(-5, 5);
		vsp = random_range(-10, 10);
		image_index = random_range(0, sprite_get_number(other.particlespr) - 1);
	}
}
fmod_play_multiple("event:/SFX/misc/destroyblock", x + 32, y + 32)
destroyTiles()