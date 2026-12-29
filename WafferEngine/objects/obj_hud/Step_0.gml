var _p_spr = obj_player.spr
if !scr_visiblehud() {
	with tv {
		state = -1
		anim_set(_p_spr.tv_off)
		whitenoise_img = 0
		queuedExpression = noone
		expressionTime = 0
	}
	visible = false
} else {
	visible = true
	with tv {
		if state == -1
			state++
	}
}

with tv {
	var _img_number = sprite_get_number(sprite_index) - 1
	var _img_speed = 0.35
	switch state {
		case 0:
			if other.visible {
				sprite_index = _p_spr.tv_open
				state++
			}
			break;
		case 1:
			image_index = min(image_index + _img_speed, _img_number)
			if (image_index + _img_speed) > _img_number {
				state++
				sprite_index = _p_spr.tv_idle
			}
			break;
		case 2:
			image_index += _img_speed
			image_index %= _img_number + 1
			var _spr = _p_spr.tv_idle
			with obj_player {
				if global.escape.active 
					_spr = spr.tv_exprpanic
				if global.combo.time > 0 && global.combo.count > 0
					_spr = spr.tv_exprcombo
				var _state = states.state
				if _state == mach3State 
					_spr = movespeed >= 16 ? spr.tv_exprmach4 : spr.tv_exprmach3
			}
			if _spr != sprite_index {
				whitenoise_img = 0
				state++	
				stored_sprite_index = _spr
			}
			break;
		case 3:
			image_index += _img_speed
			image_index %= _img_number + 1
			whitenoise_img = min(whitenoise_img + _img_speed, sprite_get_number(_p_spr.tv_whitenoise) - 1)
			if (whitenoise_img + _img_speed) > sprite_get_number(_p_spr.tv_whitenoise) - 1 {
				if sprite_exists(queuedExpression) {
					state = 4
					image_index = 0
					sprite_index = queuedExpression
				} else {
					state = 2
					image_index = 0
					sprite_index = stored_sprite_index
				}
			}
			break;
		case 4:
			image_index += _img_speed
			image_index %= _img_number + 1
			expressionTime = max(expressionTime - 1, 0)
			if expressionTime == 0 {
				whitenoise_img = 0
				state = 3
				queuedExpression = noone
			}
			break;
	}
}
with combo {
	if global.combo.time > 0 && global.combo.count > 0 {
		text = string(global.combo.count)
	    switch state {
	        case 0:
	            y += vsp;
	            vsp += 0.5;
	            if (y > 20)
	                state++
	            break;
	        case 1:
	            y = lerp(y, 0, 0.05);
	            if (y < 1) {
	                y = 0;
	                vsp = 0;
	                state++;
	            }
	            break;
	        case 2:
	            if global.combo.time < 30 {
	                y += vsp;
	                if vsp < 20         
	                    vsp += 0.5;
	                if y > 0 {
	                    y = 0;
	                    vsp = -1;
	                    if global.combo.time < 15
	                        vsp = -2;
	                }
	            }
	            else {
	                y = approach(y, 0, 10);
	            }
	            break;
	    }
	} else {
	    y = approach(y, -500, 5);
	    vsp = 0;
	    state = 0;
	}	
}

hud_posY = approach(hud_posY, (obj_player.x < 250 && obj_player.y < 169) ? -300 : 0, 15);
tv_posY = approach(tv_posY, (obj_player.x > (room_width - 224) && obj_player.y < 187) ? -300 : 0, 15);

for (var i = 0; i < array_length(collects); i++) {
	with collects[i] {
        var _dir = point_direction(x, y, 110, 80);
        var _hsp = lengthdir_x(25, _dir);
        var _vsp = lengthdir_y(25, _dir);
        x += _hsp;
        y += _vsp;	
        image_index += 0.35;
		image_index %= sprite_get_number(sprite_index)
        var outofx = x < 140;
        var outofy = y < 120;
        if (outofx && outofy) {
            obj_hud.pizzascore.collect_shake = 10;
            array_delete(other.collects, i, 1);
            i--;
            continue;
        }
	}
}