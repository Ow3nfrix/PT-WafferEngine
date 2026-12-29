function scr_frameEvent() constructor {
	owner = other.id
	sprites = {}
	spriteCheck = method(owner, function () { return sprite_index; })
	frameCheck = method(owner, function () { return image_index; })
	shot = noone
	static set_event = function(_spr, _frame, _func) {
		if is_array(_spr) {
			for (var i = 0; i < array_length(_spr); i++)
				set_event(_spr[i], _frame, _func)
			exit;
		}
		if is_array(_frame) {
			for (var i = 0; i < array_length(_frame); i++)
				set_event(_spr, _frame[i], _func)
			exit;
		}
		sprites[$ sprite_get_name(_spr) + "_" + string(_frame)] = method(owner, _func)
	}
	static update = function() {
		var _entry = sprite_get_name(spriteCheck()) + "_" + string(floor(frameCheck()))
		if struct_exists(sprites, _entry) {
			if shot != floor(frameCheck()) {
				sprites[$ _entry]()
				shot = floor(frameCheck())	
			}
		} else {
			shot = noone	
		}
	}
}