var v = id;
with (other) {
	if states.state == actorState
		exit;
	x = other.x;
	if other.image_yscale == 1
		create_particle(x, y - 20, PARTICLE.BANG);
	
	if (other.image_yscale == 1) {
		anim_set(spr.superspring);
		states.set(superjumpState)
	} else {
		vsp = 10
		anim_set(spr.rockethitwall)
		states.set(groundpoundState)
	}
	if (other.image_yscale == -1) {
		if ((other.sprite_index == spr_bottle_idle || other.sprite_index == spr_bottle_activate) && !other.bottlepop) {
			other.bottlepop = true;
		}
	}
	with instance_create_depth(x, y, obj_player.depth - 1, obj_speedlinesup)
		image_yscale = v.image_yscale;
	other.image_index = 0;
	other.sprite_index = other.activatespr;
}
