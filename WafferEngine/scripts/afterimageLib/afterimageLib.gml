enum AFTERIMAGE {
	MACH,
	BLUR,
	SOLID,
}
global.afterimages = ds_list_create()
global.afterimage_order = AFTERIMAGE_ORDER.RANDOM
enum AFTERIMAGE_ORDER {
	RANDOM,
	CYCLE,
}
function createAfterimage(_type) constructor {
	owner = other.id
	image_index = clamp(owner.image_index - 1, 0, owner.image_number - 1)
	x = owner.x
	y = owner.y
	image_alpha = 1
	image_xscale = 1
	image_yscale = 1
	image_angle = 0
	sprite_index = owner.sprite_index
	image_blend = c_white
	type = _type
	switch _type {
		case AFTERIMAGE.MACH:
			blink = 3
			lifeTime = 15
			colors = [
				// i changed these i felt like they looked ugly
				make_colour_hsv(color_get_hue(c_red), colour_get_saturation(c_red), color_get_value(c_red) + 50),
				make_colour_hsv(color_get_hue(c_green), colour_get_saturation(c_green), color_get_value(c_green) + 50)
			]
			color_index = global.afterimage_order == AFTERIMAGE_ORDER.RANDOM ? irandom(array_length(colors) - 1) : 0
			image_blend = colors[color_index]
			storedAlpha = image_alpha
			break;
		case AFTERIMAGE.BLUR:
			image_alpha = 0.8
			break;
	}
	static update = function() {
		switch type {
			case AFTERIMAGE.MACH:
				if blink > 0 
					blink--
				else {
					image_alpha = image_alpha == 0 ? storedAlpha : 0
					if image_alpha == storedAlpha {
						if global.afterimage_order == AFTERIMAGE_ORDER.RANDOM {
							color_index = irandom(array_length(colors) - 1)
						} else {
							color_index = (color_index + 1) % array_length(colors)
						}
						image_blend = colors[color_index]
					}
						
					blink = 3
				}
				if lifeTime > 0 
					lifeTime--
				else {
					return true;	
				}
				return false;
			
			case AFTERIMAGE.BLUR:
				image_alpha = max(image_alpha - 0.1, 0)
				return image_alpha == 0;			
			case AFTERIMAGE.SOLID:
				image_alpha = max(image_alpha - 0.05, 0)
				return image_alpha == 0;
			default:
				return false;
		}
	}
	static draw = function() {
		var c = image_blend
		if type == AFTERIMAGE.SOLID {
			gpu_set_fog(true, image_blend, 0, 1)
			c = c_white
		} else if type == AFTERIMAGE.MACH {
			color_swap(c_black, image_blend)
			c = c_white
		} else if type == AFTERIMAGE.BLUR {
			
			if instance_exists(owner) {
				if owner.object_index == obj_player {
					player_draw_pattern(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c, image_alpha)
					set_playerpalette()
				}
			}
		}
		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c, image_alpha)
		shader_reset()
		gpu_set_fog(false, c_white, 0, 1)
	}
	ds_list_add(global.afterimages, self)
}