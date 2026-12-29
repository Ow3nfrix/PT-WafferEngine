

enum texteffect {
	noone,
	shake,
	circular,
	updown
}
#macro MAX_KEY_LENGTH 3
global.dynamicTextColors = {
	"c_red" : #e03000,
	"c_purple" : #9850f8,
	"c_blue" : #30a8f8,
	"c_green" : #58c000,
	"c_noise" : #f8e080,
	"c_orange" : #f87018	
}
function dynamicText() {
	static systm = -4
	if systm == -4 {
		systm = {}
		with systm {
			maxKeyLength = 2
			cache_map = ds_map_create()
			cache_add = function (str, buff) { ds_map_set(dynamicText().cache_map, str, buff) }
			cache_get = function (str) {
				return ds_map_find_value(dynamicText().cache_map, str) ?? undefined}
			clean = function() {
				ds_map_destroy(emoji_map)
				ds_map_destroy(cache_map)
			}
		}
	}
	
	return systm;
}

enum charType {
	character,
	effect,
	emoji,
	emoji_from_global,
	emoji_from_var,
	color,
	input,
	newline,
}
function build_text(str) { // new way to build text
	var cache = dynamicText().cache_get(str)
	if !is_undefined(cache)
		return cache;
	var buff = buffer_create(1, buffer_grow, 1)
	var w = 0
	for (var i = 1; i <= string_length(str); ++i) {
		var inp = -1
		, spr = -1
		, col = -1
		, eff = -1
		, img = 0
		, spr_speed = 0
		if string_char_at(str, i) == "[" { // get command
			var j = i + 1
			var get = ""
			while true {
				if string_char_at(str, j) == "]" {
					i = j
					break;
				}
				get += string_char_at(str, j)
				j++
			}
			if get != "" {
				switch get {
					// effect
					case "shake": eff = texteffect.shake break;
					case "updown": eff = 3 break;
					case "/e":  eff = 0 break;
					
					// inputs
					case "U": inp = inputVerb.UP break;
					case "D": inp = inputVerb.DOWN break;
					case "L": inp = inputVerb.LEFT break;
					case "R": inp = inputVerb.RIGHT break;
					case "J": inp = inputVerb.JUMP break;
					case "G": inp = inputVerb.GRAB break;
					case "M": inp = inputVerb.MACH break;
					case "T": inp = inputVerb.TAUNT break;
					case "MA": inp = inputVerb.MENU_ACCEPT break;
					case "MB": inp = inputVerb.MENU_QUIT break;
					case "MU": inp = inputVerb.MENU_UP break;
					case "MD": inp = inputVerb.MENU_DOWN break;
					case "ML": inp = inputVerb.MENU_LEFT break;
					case "MR": inp = inputVerb.MENU_RIGHT break;
					case "MQ": inp = inputVerb.MENU_QUIT break;
					case "MC": inp = inputVerb.MENU_CLEAR break;		
					case "MRE": inp = inputVerb.MENU_RESET break;
					case "P": inp = inputVerb.PAUSE break;

					// sprites
					default:
						if string_starts_with(get, "spr_") {
							var has_sep = string_pos(",", get)
							if string_pos(",", get) {
								var sep = string_split(get, ",", true)
								spr = asset_get_index(sep[0])
								img = sep[1]
							} else {
								spr = asset_get_index(get)
							}
						} else if string_starts_with(get, "#") {
						    get = string_replace_all(get, "#", "")
						    col = make_color_rgb(real("0x" + string_copy(get, 1, 2)), real("0x" + string_copy(get, 3, 2)), real("0x" + string_copy(get, 5, 2)));
						} else if string_starts_with(get, "c_") {
							col = struct_get(global.dynamicTextColors, get) ?? -1
						}
						break;
				}
			}
		}
		if eff != -1 {
			buffer_write(buff, buffer_u8, charType.effect)	
			buffer_write(buff, buffer_u8, eff)
		} else if inp != -1 {
			buffer_write(buff, buffer_u8, charType.input)
			buffer_write(buff, buffer_u8, inp)
		} else if sprite_exists(spr) {
			buffer_write(buff, buffer_u8, charType.emoji)
			buffer_write(buff, buffer_u16, spr)
			buffer_write(buff, buffer_u8, img)
		} else if col != -1 {
			buffer_write(buff, buffer_u8, charType.color)
			buffer_write(buff, buffer_f32, col)
		} else {
			if string_char_at(str, i) == "#" {
				buffer_write(buff, buffer_u8, charType.newline)
			} else {
				buffer_write(buff, buffer_u8, charType.character)
				buffer_write(buff, buffer_u8, string_ord_at(str, i))
			}
		}
	}
	if is_undefined(cache)
		dynamicText().cache_add(str, buff)
	return buff;
	
}
function dynamicTextElement(str, fnt = global.bigfont) constructor {
	owner = other.id
	text = str
	buffer = build_text(str)
	halign = 0
	valign = 0
	xscale = 1
	yscale = 1
	xorigin = 0
	xorigin = 0
	rotation = 0
	alpha = 1
	color = c_white
	lines = []
	words = []
	font = fnt
	static scale = function(xsc, ysc = xsc) {
		xscale = xsc
		yscale = ysc
	}
	static align = function(h, v = h) { halign = h valign = v }
	static calculate = function() {
		var old_font = draw_get_font()
		draw_set_font(font)
		verticalShift = string_height("A\nA") - string_height("A")
		height = verticalShift
		widest = 0
		lines = []
		var w = 0	
		var _word_width = 0
		buffer_seek(buffer, buffer_seek_start, 0)
		while buffer_tell(buffer) < buffer_get_used_size(buffer) { 
			switch buffer_read(buffer, buffer_u8) {
				case charType.character:
					
					var str = chr(buffer_read(buffer, buffer_u8))
					if str == " " && w > 0 {
						array_push(words, _word_width)
						_word_width = 0	
					}
					_word_width += w
					w += string_width(str)
					break;
				case charType.newline:
					array_push(lines, w)
					widest = max(widest, w)
					height += verticalShift
					w = 0
					_word_width = 0
					break;
				case charType.input:
					with inputGetVerb(buffer_read(buffer, buffer_u8)) {
						var _profile = InputControllerObj.lastInput
						var _input_array = _profile == input_profile.controller ?  gamepad : keyboard
						if array_length(_input_array) > 0 {
							w += sprite_get_width(getInputIcon(_input_array[array_length(_input_array) - 1]).sprite)
							_word_width += sprite_get_width(getInputIcon(_input_array[array_length(_input_array) - 1]).sprite)
						}
					}
					break;
				case charType.effect: buffer_read(buffer, buffer_u8) break;
				case charType.color: buffer_read(buffer, buffer_f32) break;
				case charType.emoji:
					var _spr = buffer_read(buffer, buffer_u16)
					_word_width += sprite_get_width(_spr)
					w += sprite_get_width(_spr)
					buffer_read(buffer, buffer_u8)	
					break;
			}
			if buffer_tell(buffer) == buffer_get_used_size(buffer)  {
				array_push(lines, w)
				if _word_width > 0
					array_push(words, _word_width)
				widest = max(widest, w)
				
			}
		}
		draw_set_font(old_font)
		return self;
	}
	calculate()
	static draw = function(X, Y) {
		if alpha == 0
			exit;
		X = floor(X)
		Y = floor(Y)
		var old_font = draw_get_font(),
		old_halign = draw_get_halign(),
		old_valign = draw_get_valign(),
		old_alpha = draw_get_alpha()
		draw_set_font(font)
		draw_set_halign(0)
		draw_set_valign(0)
		draw_set_alpha(alpha)
		draw_set_colour(color)
		
		var _prevmatrix = matrix_get(matrix_world);
		var mat = matrix_build(X, Y, 0, 0, 0, rotation, xscale, yscale, 1)
		matrix_set(matrix_world, matrix_multiply(_prevmatrix, mat))
		var textX = 0
		var textY = 0
		var charCount = 1
		var lineIx = 0
		var col = color
		var eff = 0
		buffer_seek(buffer, buffer_seek_start, 0)
		while buffer_tell(buffer) < buffer_get_used_size(buffer) {
			var type = buffer_read(buffer, buffer_u8)
			var xoff = 0, yoff = 0
			switch eff {
				case texteffect.shake:
					xoff += irandom_range(-2, 2)
					yoff += irandom_range(-2, 2)		
					break;
				case texteffect.updown:
					motionLength = 2
					yoff += floor(wave(-motionLength, motionLength, 0.1, charCount % 2 == 0 ? 0.5 : 0))
					break;
			}
			switch halign {
				case 1: xoff -= lines[lineIx] / 2 break;
				case 2:
					xoff -= widest 
					xoff += widest - lines[lineIx]
					break;
			}
			switch valign {
				case 1: yoff -= height / 2 break;
				case 2: yoff -= height break;
			}
			xoff = floor(xoff) // prevent sprites to be slightly cut when drawing
			yoff = floor(yoff)
		
			switch type {
				case charType.newline:
					textY += verticalShift
					textX = 0
					lineIx++			
					break;
				case charType.character:
					var val = chr(buffer_read(buffer, buffer_u8))
					var drawColor = col
					draw_text_colour(textX + xoff, textY + yoff, val, drawColor, drawColor, drawColor, drawColor, alpha)
					textX += string_width(val)
					charCount++
					break;
				case charType.effect: eff = buffer_read(buffer, buffer_u8) break;
				case charType.color: col = buffer_read(buffer, buffer_f32) break;
				case charType.input: 
					with inputGetVerb(buffer_read(buffer, buffer_u8)) {
						var _profile = InputControllerObj.lastInput
						var _input_array = _profile == input_profile.controller ?  gamepad : keyboard
						if array_length(_input_array) > 0  {
							var _sprite_yoff = 0
							drawInputVerb(verb, textX + xoff, textY + yoff + _sprite_yoff, 1, 1, 0, c_white, other.alpha)
							textX += sprite_get_width(getInputIcon(_input_array[array_length(_input_array) - 1]).sprite)	
						}
					}
					charCount++
					break;
				case charType.emoji:
					var spr = buffer_read(buffer, buffer_u16)
					var img = buffer_read(buffer, buffer_u8)
					draw_sprite_ext(spr, img, textX + xoff, textY + yoff, 1, 1, 0, c_white, alpha)
					textX += sprite_get_width(spr)	
					charCount++
					break;
			}
		}
		matrix_set(matrix_world, _prevmatrix)		
		draw_set_font(old_font)
		draw_set_alpha(old_alpha)
		draw_set_halign(old_halign)
		draw_set_valign(old_valign)
	}
	return self;
}
