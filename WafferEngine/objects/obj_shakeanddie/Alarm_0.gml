with instance_create_depth(x, y, -999, obj_flyingEnemy) {
	fmod_play_quick3D("event:/SFX/enemy/kill", x, y);
	sprite_index = other.sprite_index;
	image_xscale = other.image_xscale;
}
instance_destroy();
