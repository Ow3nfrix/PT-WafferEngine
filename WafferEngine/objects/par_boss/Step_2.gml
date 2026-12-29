var is_carrying = false
with obj_player {
	if carryID == other.id && states.state == carryState && anim_is(spr.finishingblow1, spr.finishingblow2, spr.finishingblow3, spr.finishingblow4, spr.finishingblow5)	
		is_carrying = true
}
if is_carrying {
	var _pos
	with obj_player {
		hsp = 0
		movespeed = 0
		_pos = carryEnemyPos()
		_pos.x *= xscale
		_pos.x += x
		_pos.y += y
		with other {
			xscale = -other.xscale
			if scr_solid(x, y) {
				x = other.x
				y = other.y
			}
			while scr_solid(x, y)
				y--
		}
	}
	x = _pos.x
	y = _pos.y
}