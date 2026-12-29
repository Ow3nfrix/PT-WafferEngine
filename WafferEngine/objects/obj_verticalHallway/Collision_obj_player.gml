with obj_player
	if states.state == actorState
		exit;

var hall = id;
with (other)
{
	if (!other.savedposition)
	{
		other.savedposition = true;
		other.savedx = x;
		other.savedy = y;
	}
	x = other.savedx;
	y = other.savedy;
	if (!instance_exists(obj_roomTrans))
	{
		var _x = x - other.x;
		var _percentage = _x / other.sprite_width;
		vertical_x = _percentage;
		verticalhall_vsp = vsp;
		targetDoor = other.targetDoor;
		vhallwaydirection = sign(other.image_yscale);
		fmod_play_quick("event:/SFX/misc/door")
		with instance_create_depth(x, y, -999, obj_roomTrans) {
			targetRoom = hall.targetRoom
			offload_arr = hall.offload_arr;
			load_arr = hall.load_arr;
		}
	}
	if states.state == climbwallState {
		verticalbuffer = 10;
		verticalstate = climbwallState;
		var i = 0;
		x = floor(x);
		while !scr_solid(x + xscale, y) {
			x += xscale;
			i++;
			if i > room_width
				break;
		}
	}
}