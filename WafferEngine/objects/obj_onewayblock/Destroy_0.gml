addToSaveroom()
fmod_play_quick3D("event:/SFX/enemy/killingblow")
with instance_create_depth(x, y, -999, obj_flyingEnemy) {
	sprite_index = other.sprite_index
	image_index = other.image_index	
}