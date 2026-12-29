var t = id;
with other {
	if states.state == actorState || other.buffer > 0
		exit;
	var changecoord = !place_meeting(x, y, obj_superspring)
	if (changecoord)
	{
		y = other.bbox_bottom
		var _bottom = bbox_bottom
		while _bottom != other.bbox_bottom {
			y--
			_bottom--
		}
	}
	vsp = 0;
	create_particle(x, bbox_bottom, PARTICLE.JUMPDUST);	
	fmod_instance_play(sounds.dashpad)
	if states.state != mach3State
		states.set(mach3State)
	anim_set(spr.dashpad);
	xscale = sign(other.image_xscale);
	dir = xscale;
	movespeed = max(movespeed + 0.5, 14);
	hsp = xscale * movespeed

	other.buffer = 30;
}
