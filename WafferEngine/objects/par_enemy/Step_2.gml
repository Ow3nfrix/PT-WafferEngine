var is_carrying = false
with obj_player {
	if carryID == other.id && states.state == carryState
		is_carrying = true
}
if is_carrying {
	var _pos
	with obj_player {
		_pos = carryEnemyPos()
		_pos.x *= xscale
		_pos.x += x
		_pos.y += y
	}
	x = _pos.x
	y = _pos.y
	depth = obj_player.carryEnemyIsInFront() ? obj_player.depth - 1 : og_depth
} else {
	depth = og_depth
}

if sprite_index == spr.move && !animationEnd()
	steppy = false
if (sprite_index == spr.move && hsp != 0 && sign(hsp) == xscale && grounded && animationEnd() && !steppy) {
	steppy = true
	create_particle(x - (xscale * 20), bbox_bottom, PARTICLE.CLOUDEFFECT)
}
if can.destroy_oob {
    if y > (room_height + 100)
        instance_destroy();
    if states.state == blownState && (x > (room_width + 100) || x < -100 || y < -100)
        instance_destroy();
    if states.state != blownState && (x > (room_width + 400) || x < -400 || y > (room_height + 400) || y < -400)
        instance_destroy(id, false);
}
with instance_nearest(x, y, obj_player) {
	if (states.state == tauntState && other.can.provoked && !other.provoked) {
		with other {
			stunned = 0;
			scared = 0;
			if !states.check(attackState) && !provoked && attackCooldown > 0 {
				attackCooldown = 0;
				provoked = true;
			}
		}
	} else if !other.states.check(other.attackState) {
		other.provoked = false;
	}
}