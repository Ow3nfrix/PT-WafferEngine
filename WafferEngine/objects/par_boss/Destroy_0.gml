instance_create_depth(x, y, -999, obj_flyingEnemy)
create_particle(x, y, PARTICLE.BANG)
create_particle_front(x, y, PARTICLE.POOFEFFECT)
repeat 3 {
	with create_debris(x, y, spr_slapstar) {
		hsp = random_range(-5, 5);
		vsp = random_range(-2, -10);
		image_angle = random_range(0, 360);
	}
	with create_debris(x, y, spr_baddiegibs) {
		vsp = random_range(-10, 10);
		hsp = random_range(-10, 10);
		grav = 0.4;
		image_angle = random_range(1, 270);	
	}	               
}	