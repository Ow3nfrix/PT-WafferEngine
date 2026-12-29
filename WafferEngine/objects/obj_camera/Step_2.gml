
if !lock {
	var _charge_accel = 6
	var _charge_spd = 0
	var cam_x
	var cam_y
	var _w = camera_get_view_width(view_camera[0])
	var _h = camera_get_view_height(view_camera[0])

	with target {
		cam_x = (((x - (_w * 0.5))))
		cam_y = ((y - (_h * 0.5)) - other.extra_y)
		if states.state == actorState || place_meeting(x, y, obj_secretportal) { 
			_charge_accel = 10
			_charge_spd = 0
		} else if states.check(machState, mach3State) {
			_charge_spd = xscale * ((movespeed / 4) * 50);
			_charge_accel = 0.3;
			if abs(hsp) >= 16 {
				_charge_spd = xscale * ((abs(hsp) / 4) * 50);
				_charge_accel = 2;
				if sign(_charge_spd) == -sign(other.charge)
					_charge_accel = 8
			}
		} else if states.state == machslideState {
			_charge_accel = 10
		}
	}
	charge = approach(charge, _charge_spd, _charge_accel);
	cam_x += charge
	
	cam_x += x_offset
	cam_y += y_offset
	
	cam_x = clamp(cam_x, 0, room_width - _w)
	cam_y = clamp(cam_y, 0, room_height - _h)	
	
	if global.options.camshake {
		cam_y += irandom_range(-shake_mag, shake_mag)
		cam_x += irandom_range(-shake_mag, shake_mag)
	}
	
	cam_x = floor(cam_x)
	cam_y = floor(cam_y)	
		
	camera_set_view_pos(view_camera[0],cam_x,cam_y)
} 
camera_set_view_size(view_camera[0], screen_width * zoom, screen_height * zoom)
zoom = lerp(zoom, targetzoom, 0.2)