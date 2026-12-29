image_speed = 0.35;
collision_init()
if place_meeting(x, y, obj_solid) {
	y = 16;
	create_particle_front(x, y, PARTICLE.POOFEFFECT);
}
if place_meeting(x, y, obj_solid)
	x = clamp(x, 96, room_width - 96);
collect = function() {
	with obj_bosscontroller {
		fmod_play_quick("event:/SFX/boss/hppickup")
		if (global.hp < global.maxhp) {
			global.hp++
			array_push(playerhp.pickupQueue, { hp : playerhp.hp + 1, x : other.x, y : other.y })
			exit;
		}
		with other {
			global.extrahp++;
			with instance_create_depth(x, y, -100, obj_smallnumber)	
				number = "+1";
		}
	}
}