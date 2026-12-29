function scr_ghostcollectible(_pizzasona = false) {
	if !instance_exists(obj_ghostcollect)
		exit;
	var q = {
		x: self.xstart,
		y: self.ystart,
		sprite_index: self.sprite_index,
		image_speed: self.image_speed,
		image_number: self.image_number,
		image_alpha: 0.5,
		image_index: 0,
		pizzasona: _pizzasona
	};
	ds_list_add(obj_ghostcollect.collectiblelist, q)
}

function approach(value,target,amount){
	return (value < target) ? min(value + amount, target) : max(value - amount, target)
}
function pick() {
	return argument[argument0 + 1];
}
function shake_cam(_strength, _how_long) {
	obj_camera.shake_mag = _strength
	obj_camera.shake_mag_acc = _strength / (_how_long * 60)
}
function is() {
	if argument_count == 2 && is_array(argument1)
		return array_contains(argument1, argument0)	
	for (var i = 1; i < argument_count; i++) {
		if argument0 == argument[i]
			return true;
	}
	return false;
}
function remap(value, from, to, out_start, out_end) {
	var t = clamp((value - from) / (to - from), 0, 1);
    return out_start + t * (out_end - out_start);
}
function vec2(_x, _y) constructor {
	x = _x
	y = _y
}

function point_in_camera(arg0, arg1, arg2) {
    var cam_x = camera_get_view_x(arg2);
    var cam_y = camera_get_view_y(arg2);
    var cam_w = camera_get_view_width(arg2);
    var cam_h = camera_get_view_height(arg2);
    return point_in_rectangle(arg0, arg1, cam_x, cam_y, cam_x + cam_w, cam_y + cam_h);
}
function bbox_in_camera(_cam, _threshold = 0) {
	var cam_x = camera_get_view_x(_cam);
	var cam_y = camera_get_view_y(_cam);
	var cam_w = camera_get_view_width(_cam);
	var cam_h = camera_get_view_height(_cam);
	return bbox_left < (cam_x + cam_w + _threshold) && bbox_right > (cam_x - _threshold) && bbox_top < (cam_y + cam_h + _threshold) && bbox_bottom > (cam_y - _threshold);
}
function distance_to_pos(_x1, _y1, _x2, _y2, _max_x, _max_y)
{
	return abs(_x1 - _x2) <= _max_x && abs(_y1 - _y2) <= _max_y;
}

function getInputIcon(_inp) {
	var _spr = noone
	var _ix = 0
	var _txt = noone
	if inputGetType(_inp) == inputType.gamepad_button || inputGetType(_inp) == inputType.gamepad_stick {
		_spr = spr_gamepadbuttons_style1
		switch _inp {
			// A, B, X, Y
			case gp_face1: _ix = 0 break;
			case gp_face2: _ix = 1 break;
			case gp_face3: _ix = 2 break;
			case gp_face4: _ix = 3 break;
			
			case gp_shoulderlb: _ix = 4 break;
			case gp_shoulderrb: _ix = 5 break;
			case gp_shoulderr: _ix = 6 break;
			case gp_shoulderl: _ix = 7 break;
			
			case gp_stickl: _ix = 8 break;
			case gp_stickr: _ix = 9 break;
			
			case gp_padu: _ix = 10 break;
			case gp_padr: _ix = 11 break;
			case gp_padd: _ix = 12 break;
			case gp_padl: _ix = 13 break;
			
			case gp_start: _ix = 14 break;
			case gp_select: _ix = 15 break;
			
			// Left joystick
			case -gp_axislh: _ix = 16 break;
			case gp_axislh: _ix = 17 break;
			case -gp_axislv: _ix = 18 break;
			case gp_axislv: _ix = 19 break;
			
			// Right joystick
			case -gp_axisrh: _ix = 20 break;
			case gp_axisrh: _ix = 21 break;
			case -gp_axisrv: _ix = 22 break;
			case gp_axisrv: _ix = 23 break;	
		}
	} else if inputGetType(_inp) == inputType.key {
		_spr = spr_tutorialkeyspecial
		switch _inp {
			case vk_shift: _ix = 0 break;
			case vk_control: _ix = 1 break;
			case vk_space: _ix = 2 break;		
			case vk_up: _ix = 3 break;		
			case vk_down: _ix = 4 break;		
			case vk_left: _ix = 6 break;		
			case vk_right: _ix = 5 break;
			case vk_escape: _ix = 7 break;
			default:
				_spr = spr_tutorialkey
				if _inp >= 48 && _inp <= 90 {
					_txt = chr(_inp)
				} else if (_inp >= 112 && _inp <= 123) {
					_txt = "F" + string(_inp - 111)
				}
				break;
		}
	}
	return {
		sprite : _spr,
		image_index : _ix,
		text : _txt
	}
}
enum input_profile {
	auto = -1,
	keyboard = 0,
	controller = 1,
}
function drawInputVerb(_verb, _x, _y, _xsc = 1, _ysc = 1, _angle = 0, _color = c_white, _alpha = 1, _profile = input_profile.auto, _index = 0) {
	var _input
	if _profile == input_profile.auto
		_profile = InputControllerObj.lastInput
	with inputGetVerb(_verb)
		_input = _profile == input_profile.controller ?  gamepad[array_length(gamepad) - 1 - _index] : keyboard[array_length(keyboard) - 1 - _index]
	var _info = getInputIcon(_input)
	if !sprite_exists(_info.sprite)
		throw "tried to draw an input without an sprite from: " + inputGetVerb(_verb).name
	draw_sprite_ext(_info.sprite, _info.image_index, _x, _y, _xsc, _ysc, 0, _color, _alpha)
	var _prev_props = draw_get_props()
	draw_set_props(0, 0, global.tutorialfont, c_black, _alpha)
	if is_string(_info.text)
		draw_text_transformed(_x + 8, _y - 8, _info.text, 1, 1, 0)
	draw_set_props_ext(_prev_props)
	
}
function scr_draw_granny_texture(_x, _y, _width, _height, _tile_x, _tile_y, _tilespr = spr_pizzagrannytexture, _bubblespr = spr_tutorialbubble) {
	var w = sprite_get_width(_bubblespr) * _width;
	var h = sprite_get_height(_bubblespr) * _height;
	draw_set_mask_begin()
	draw_sprite_ext(_bubblespr, 1, _x, _y, _width, _height, 0, c_white, 1);
	draw_set_mask_end(false)
	draw_sprite_tiled(_tilespr, 0, _x + _tile_x, _y + _tile_y);
	draw_reset_mask()
}

function scr_is_separation(_seperator, _seperation)
{
	for (var i = 0; i < array_length(_seperation); i++)
	{
		if (_seperator == _seperation[i])
		 	return true;
	}
	return false;
}

function scr_separate_text(_str, _font = noone, _targetwidth = 0)
{
	if _font != noone
		draw_set_font(_font);
	
	// get separation characters
	var separation_string = " "//lang_get_value("separation_map");
	var separation = string_split(separation_string, ",");
	
	var _max_width = _targetwidth - string_width("a");
	
	// if width is 0 or less, just return the original string to avoid infinite loops
	if (_max_width <= 0)
		return _str;
	
	var _start_pos = 1;
	var _len = string_length(_str);
	
	while true {
		var _remaining_str = string_copy(_str, _start_pos, _len - _start_pos + 1);
		if string_width(_remaining_str) <= _max_width
			break;
		
		var _pos = _start_pos;
		
		var _prev_sep_pos = _start_pos; 
		var _found_break = false;
		
		while _pos <= _len {
			var _current_line_width = string_width(string_copy(_str, _start_pos, _pos - _start_pos + 1));
			
			if _current_line_width > _max_width {
				_found_break = true;
				break;
			}
			
			var _char = string_char_at(_str, _pos);
			if scr_is_separation(_char, separation)
				_prev_sep_pos = _pos;
			
			if _pos == _len {
				_found_break = true;
				break;
			}
			
			_pos++;
		}
		
		if !_found_break
			break; 

		var _break_pos = 0;
		if _prev_sep_pos > _start_pos {
			_break_pos = _prev_sep_pos;
		} else {
			_break_pos = _pos - 1;
			_break_pos = max(_break_pos, _start_pos); 
		}
		
		// newline insertion
		if string_char_at(_str, _break_pos) == " " {
			// replace space with a newline
			_str = string_delete(_str, _break_pos, 1);
			_str = string_insert("#", _str, _break_pos);
			_start_pos = _break_pos + 1;
		} else {
			_str = string_insert("#", _str, _break_pos + 1);
			_start_pos = _break_pos + 2;
		}
		
		_len = string_length(_str);
	}
	
	return _str;
}
function scr_create_uparrowhitbox() {
	with (instance_create_depth(x, y, depth, obj_uparrowhitbox)) {
		ID = other.id;
		return id;
	}
}
