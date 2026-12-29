if !supertaunted
	obj_player.superchargecount++
instance_create_depth(x, y, -999, obj_flyingEnemy).sprite_index = spr.dead
if sprite_get_number(spr.dead) > 1 {
	for (var i = 1; i < sprite_get_number(spr.dead); i++) {
		with instance_create_depth(x, y, -999, obj_flyingEnemy) {
			sprite_index = other.spr.dead
			image_index = i
		}
	}
}
create_particle(x, y, PARTICLE.BANG)
create_particle_front(x, y, PARTICLE.POOFEFFECT)
repeat 3 {
	with create_debris(x, y, spr_slapstar) {
		hsp = random_range(-5, 5);
		vsp = random_range(-2, -10);
		image_angle = random_range(0, 360);
	}              
}	
if global.prankstart && !global.prankstarted {
	global.prankstart = false
	global.prankstarted = true
}
var combototal = (10 + floor(global.combo.count * 0.5));
global.points += combototal;
global.combo.score += combototal;
global.enemykills++
global.combo.count++
global.combo.time = global.combo.timeMax
addToBaddieroom()
if escape
	addToEscaperoom()
else
	addToSaveroom()