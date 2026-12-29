var snap_to_bottom = function(_inst) {
	y = _inst.bbox_bottom
	var _bottom = bbox_bottom
	while _bottom != _inst.bbox_bottom {
		_bottom--
		y--
	}	
}

	
if instance_exists(targetDoor) || room == treasureroom || room_exists(global.roombeforetreasure) {
	var _meeting
	if room == treasureroom
		_meeting = obj_door
	else if room_exists(global.roombeforetreasure) {
		global.roombeforetreasure = noone
		_meeting = obj_geromedoor.id
	} else {
		with targetDoor
			_meeting = instance_place(x, y, [obj_exitgate, obj_door, obj_hallway, obj_verticalHallway])
	}
	
	if instance_exists(_meeting) {
		switch _meeting.object_index {
			case obj_geromedoor:
			case obj_door:
			case obj_exitgate:
			case obj_keydoor:
				snap_to_bottom(_meeting)
				x = _meeting.x
				states.set(animState)
				anim_set(spr.walkfront)
				break;
			case obj_hallway:
				snap_to_bottom(_meeting)
				x = _meeting.x + (hallwayDir * 100)	
				break;
			case obj_verticalHallway:
				x = _meeting.x + (_meeting.sprite_width * vertical_x);
				var bbox_size = abs(bbox_right - bbox_left);
				x = clamp(x, _meeting.x + bbox_size, _meeting.bbox_right - bbox_size);
				y = (vhallwaydirection > 0) ? _meeting.bbox_bottom + 32 : _meeting.bbox_top - 78
				if verticalstate == climbwallState
					states.set(climbwallState)
				if (states.state == climbwallState) {
					x = round(x);
					// is this meant to be a for loop?
					var i = 0;
					while !scr_solid(x + xscale, y) {
						x += xscale;
						i++;
						if i > room_width
							break;
					}
				}
				y += verticalhall_vsp;
				vsp = verticalhall_vsp;
				y += (vhallwaydirection * 20);
				y = floor(y);
				verticalstate = 0;
				break;
			default:
			
				break;
		}
	} else {
		snap_to_bottom(targetDoor)	
		x = targetDoor.x + round(targetDoor.sprite_width * 0.5)
	}
	targetDoor = noone
}
roomstartPos = {
	x : self.x,
	y : self.y
}
roomstartInfo = noone

with obj_pizzaface {
	image_alpha = 0
	savedx = x
	savedy = y
	savedcx = camera_get_view_x(view_camera[0])
	savedcy = camera_get_view_y(view_camera[0])
	x = obj_player.x
	y = obj_player.y
	treasure = instance_exists(obj_treasure);
	if (room == rank_room)
	    instance_destroy();	
}