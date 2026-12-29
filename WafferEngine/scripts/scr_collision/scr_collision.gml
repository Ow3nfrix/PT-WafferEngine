global.collision = {
	list : ds_list_create(),
	profiles : {},
}
function ameliacollision_profile_create(_spr) {
	
	var w = sprite_get_width(_spr)
	, h = sprite_get_height(_spr)
	, surf = surface_create(w, h)
	, _name = sprite_get_name(_spr)
	if global.collision.profiles[$ _name] != undefined
		return global.collision.profiles[$ _name];
	
	surface_set_target(surf)
	draw_clear_alpha(c_black, 0);
	gpu_push_state()
	gpu_set_blendenable(false)
	draw_sprite(_spr, 0, sprite_get_xoffset(_spr), sprite_get_yoffset(_spr))
	gpu_pop_state()
	surface_reset_target()
	
	
	var buf = buffer_create(w * h * 4, buffer_fixed, 1);
	buffer_get_surface(buf, surf, 0);
	surface_free(surf);

	var _profile = []
	for (var xx = 0; xx < w; xx++) {
		for (var yy = 0; yy < h; yy++) {
			if buffer_peek(buf, ((yy * w) + xx) * 4 + 3, buffer_u8) > 0 {
				array_push(_profile, ((yy - h) * -1) / (sprite_get_bbox_bottom(_spr)))
				//show_debug_message("HEIGHT FROM PIXEL: " + string(xx) + ": " + string(array_last(_profile)))
				break;
			}
		}
	}
	
	
	global.collision.profiles[$ _name] = _profile
	return _profile;
}
function collision_is(_instance, _obj) {
	return _instance.object_index == _obj || object_is_ancestor(_instance.object_index, _obj)
}
function collision_check(_x, _y, ignore = noone, return_instance = false) {
	var _x_diff = _x - x
	var _y_diff = _y - y
	var _bottom = bbox_bottom + _y_diff
	var _top = bbox_top + _y_diff
	var _left = bbox_left + _x_diff
	var _right = bbox_right + _x_diff
	var _num = instance_place_list(_x, _y, par_collider, global.collision.list, false)
	var found = 0
	var hit = noone
	for (var i = 0; i < _num; i++) {
		var _inst = global.collision.list[| i]
		hit = noone
		if ignore == _inst
			continue;
		var _slope_map = remap(_right, _inst.bbox_left, _inst.bbox_right, _inst.bbox_bottom, _inst.bbox_top)
		if sign(_inst.image_xscale) == -1
			_slope_map = remap(_left, _inst.bbox_left, _inst.bbox_right, _inst.bbox_top, _inst.bbox_bottom)
		
		if collision_is(_inst, obj_solid)
			hit = _inst
		if collision_is(_inst, obj_slope) {
			if _bottom >= _slope_map
				hit = _inst
		}
		if collision_is(_inst, obj_slope_platform) {
			if _bottom >= _slope_map && (bbox_bottom - 1 < _slope_map) && vsp >= 0
				hit = _inst
		}
		if collision_is(_inst, obj_platform) {
			_slope_map = remap(_right, _inst.bbox_left, _inst.bbox_right, _inst.y, _inst.y + lengthdir_y(_inst.sprite_width, _inst.image_angle * sign(_inst.image_xscale)))
			if sign(_inst.image_xscale) < 0
				_slope_map = remap(_left, _inst.bbox_right, _inst.bbox_left, _inst.y, _inst.y - lengthdir_y(_inst.sprite_width, _inst.image_angle - 180))
			if _inst.image_angle % 90 != 0 {
				if _bottom >= _slope_map && (bbox_bottom - 1 < _slope_map) && vsp >= 0
					hit = _inst
			} else {
				if _bottom >= _inst.bbox_top && (bbox_bottom - 1 < _inst.bbox_top) && vsp >= 0
					hit = _inst
			}
		}
		if collision_is(_inst, obj_slope_concave) {
			var _map = remap(_right, _inst.bbox_left, _inst.bbox_right, 0, array_length(_inst.profile) - 1)
			if sign(_inst.image_xscale) < 0
				_map = remap(_left, _inst.bbox_right, _inst.bbox_left, 0, array_length(_inst.profile) - 1)
			_map = floor(_map)
			if _bottom >= _inst.bbox_bottom - (sprite_get_height(_inst.sprite_index) * _inst.profile[_map])
				hit = _inst
		}
		if hit != noone {
			found++
			if return_instance {
				ds_list_clear(global.collision.list)
				return hit;
			}
		}
		
	}
	ds_list_clear(global.collision.list)
	if return_instance {
		return noone;	
	}
	return found;
}
function scr_solid(_x, _y) {
	return collision_check(_x, _y)
}
function scr_slope_downhill() {
	var _ground = collision_check(x, y + 1, noone, true)

	if _ground == noone 
		return 0;
	
	if collision_is(_ground, obj_slope) ||collision_is(_ground, obj_slope_platform)
		return -sign(_ground.image_xscale);	

	if collision_is(_ground, obj_solid) && (_ground.image_angle % 90) == 0
		return 0;
	
	var probe = 8;
	if !collision_check(x + 1, y) && collision_check(x + 1, y + 4) && !collision_check(x + 1, y + 1)
		return 1;
	if !collision_check(x - 1, y) && collision_check(x - 1, y + 4) && !collision_check(x - 1, y + 1)
		return -1;
	
	return 0;
}
function get_slope_momentum(gentle = 0.1, steep = 0.2) {
	var _ground = collision_check(x, y + 1, noone, true);
	if _ground == 0
		return 0;
	if collision_is(_ground, obj_slope) || collision_is(_ground, obj_slope_platform) {
		show_debug_message("momentum")
		return (abs(_ground.image_yscale) < abs(_ground.image_xscale)) ? gentle : steep;
	}
	return 0;
}
function scr_wall(_x, _y) {
	var _coll = collision_check(_x, _y, noone, true)
	if _coll != noone
		return collision_is(collision_check(_x, _y, noone, true), obj_solid) || collision_is(collision_check(_x, _y, noone, true), obj_platform) || collision_is(collision_check(_x, _y, noone, true), obj_side_platform) 
	return false;
}
function collision_init() {
	hsp = 0;
	vsp = 0;
	grav = 0.5;
	vspCap = 20;

	grounded = false;
	groundedSlope = false;

	carry_x = 0;
	carry_y = 0;
	
	hsp_carry = 0
	vsp_carry = 0
	
	standing_on = noone;
	standing_x = 0;
	standing_y = 0;
	
	useCollision = true;
	
	hit_H = -4
	hit_V = -4
	step_H = -4
	step_V = -4
}


function collision_update() {
	static shift_pos = function(_hsp, _vsp, _ignore) {
		var _speed = _hsp
		_speed = _speed <= 0 ? ceil(_speed) : floor(_speed)
		var _dir = sign(_speed)
		repeat abs(_speed) {
			if collision_check(x + _dir, y)
				break;
			x += _dir
		}
		_speed = _vsp
		_speed = _speed <= 0 ? ceil(_speed) : floor(_speed)
		_dir = sign(_speed)
		repeat abs(_speed) {
			if collision_check(x, y + _dir, _ignore, false)
				break;
			y += _dir
		}
				
	}
	if !useCollision {
		grounded = false
		groundedSlope = false
		exit;
	}
	if instance_exists(standing_on) {
		var plat_hsp = standing_on.x - standing_x
		var plat_vsp = standing_on.y - standing_y
		shift_pos(plat_hsp, plat_vsp, standing_on)
	}
	if !collision_check(x, y + 1) && grounded
		grounded = false
	var _speed = vsp + vsp_carry
	vsp_carry = 0
	_speed = _speed <= 0 ? ceil(_speed) : floor(_speed)
	var _dir = sign(_speed)
	repeat abs(_speed) {
		grounded = false
		if is_callable(step_V)
			step_V()
		if collision_check(x, y + _dir) {
			var _prev_vsp = vsp
			if is_callable(hit_V)
				hit_V()
			if vsp == 0
				break;
			if sign(_prev_vsp) == -sign(vsp)
				break;
			if _dir == 1
				grounded = true
			vsp = 0	
			break;
		}
		y += _dir
	}	
	if place_meeting(x, y, obj_platform) {
		var _plat = instance_place(x, y, obj_platform)
		var _plat_vsp = (_plat.y - _plat.yprevious)
		if ((_plat_vsp < vsp && !grounded) || (grounded && _plat.bbox_top < bbox_bottom)) && _plat_vsp < 0 {
			while place_meeting(x, y, _plat)
				y--
			vsp = 1
			standing_on = _plat.id
			if is_callable(hit_V)
				hit_V()
			vsp = 0
			grounded = true
		}
	}
	
	_speed = hsp + hsp_carry
	_dir = sign(_speed)
	hsp_carry = 0
	_speed = _speed <= 0 ? ceil(_speed) : floor(_speed)
	
	repeat abs(_speed) {
		if is_callable(step_H)
			step_H()
		for (var i = 1; i < 4; i++) {
			if collision_check(x + _dir, y) && !collision_check(x + _dir, y - i) {
				y -= i
				break;	
			}
		}
		for (var i = 4; i > 0; i--) {
			if !collision_check(x + _dir, y) && collision_check(x + _dir, y + i + 1) && !collision_check(x + _dir, y + i) {
				y += i
				break;	
			}
		}		
		if collision_check(x + _dir, y) {
			var _prev_hsp = hsp
			if is_callable(hit_H)
				hit_H()
			if hsp == 0
				break;
			if sign(_prev_hsp) == -sign(hsp)
				break;
			hsp = 0
			break;
		}
		x += _dir
	}
	
	var _ground = collision_check(x, y + 1, noone, true)
	if instance_exists(_ground) && !instance_exists(standing_on) && grounded
		standing_on = _ground
	if (!instance_exists(_ground) && instance_exists(standing_on)) || !grounded
		standing_on = noone
	if instance_exists(standing_on) {
		standing_y = standing_on.y
		standing_x = standing_on.x
	}
	groundedSlope = _ground != noone && (collision_is(_ground, obj_slope) || collision_is(_ground, obj_slope_platform))
	if vsp < 20 && !grounded
		vsp += grav
	
	
}