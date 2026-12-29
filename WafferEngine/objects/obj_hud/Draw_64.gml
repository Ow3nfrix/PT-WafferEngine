
var _tv_yoffset = tv_posY
with combo {
	var _cx = other.tv.x + motion;
	var _cy = other.tv.y + 117 + y + _tv_yoffset;
	var _perc = global.combo.time / global.combo.timeMax;
	var _minX = _cx - 56;
	var _maxX = _cx + 59;
	fill = lerp(fill, _minX + ((_maxX - _minX) * _perc), 0.5);
	
	pal_swap_set(spr_tv_combofillpalette, (!global.combo.dropped && global.prankstarted) ? 2 : 1, false);
	draw_sprite(spr_tv_combobubblefill, 0, fill, _cy);
	pal_swap_reset()

	draw_sprite(spr_tv_combobubble, 0, _cx, _cy);
	draw_set_props(0, 0, global.combofont)
	var _tx = _cx - 64;
	var _ty = _cy - 12;
	var _str = string(text);
	var num = string_length(_str);
	for (var i = num; i > 0; i--) {
	    var char = string_char_at(_str, i);
	    draw_text(_tx, _ty, char);
	    _tx -= 22;
	    _ty -= 8;
	}	
	draw_reset_props()
}
with tv {
	player_draw_pattern(sprite_index, image_index, x, y + _tv_yoffset, 1, 1, 0, c_white, 1)
	set_playerpalette()
	draw_sprite(sprite_index, image_index, x, y + _tv_yoffset)
	pal_swap_reset()
	if state == 3
		draw_sprite(obj_player.spr.tv_whitenoise, whitenoise_img, x, y + _tv_yoffset)
}
for (var i = 0; i < array_length(collects); i++) {
	with collects[i]
		draw_sprite(sprite_index, image_index, x, y)
}
with pizzascore {
	var hud_xx = 121 + irandom_range(-collect_shake, collect_shake);
    var hud_yy = 90 + irandom_range(-collect_shake, collect_shake) + other.hud_posY;
	
    var _score = global.points;
    with (obj_comboend)
        _score -= comboscore;
	//for (var i = 0; i < array_length(other.collects); i++)
	//	_score -= other.collects[i].value;
		
	
	draw_sprite_ext(spr_pizzascore, image_index, hud_xx, hud_yy, 1, 1, 0, c_white, alpha);
    if _score >= global.crank
        draw_sprite_ext(spr_pizzascore_pepper, image_index, hud_xx, hud_yy, 1, 1, 0, c_white, alpha);
    if _score >= global.brank
        draw_sprite_ext(spr_pizzascore_pepperoni, image_index, hud_xx, hud_yy, 1, 1, 0, c_white, alpha);
    if _score >= global.arank
        draw_sprite_ext(spr_pizzascore_olive, image_index, hud_xx, hud_yy, 1, 1, 0, c_white, alpha);
    if _score >= global.srank
        draw_sprite_ext(spr_pizzascore_shroom, image_index, hud_xx, hud_yy, 1, 1, 0, c_white, alpha);

    var rx = hud_xx + 142;
    var ry = hud_yy - 22;
    var rank_ix = string_pos(get_rank(), "dcbasp") - 1;
    if (previousrank != rank_ix) {
        var _snd = global.snd_rankup;
        previousrank = rank_ix;
        if rank_ix < previousrank
            _snd = global.snd_rankdown;
        fmod_instance_play(_snd);
        fmod_instance_set_parameter(_snd, "state", rank_ix - 1, true);
        rank_scale = 3;
    }
    rank_scale = approach(rank_scale, 1, 0.2);
    draw_sprite_ext(spr_ranks_hud, rank_ix, rx, ry, rank_scale, rank_scale, 0, c_white, 1);

	var _bbox_top = sprite_get_bbox_top(spr_ranks_hudfill)
	var _bbox_bottom = sprite_get_bbox_bottom(spr_ranks_hudfill)
	var _bbox_height = (_bbox_bottom - _bbox_top)
	
    var perc = 1;
	with global {
	    switch rank_ix {
	        case 3: perc = remap(_score, arank, srank, 0, _bbox_height); break;
	        case 2: perc = remap(_score, brank, arank, 0, _bbox_height); break;
	        case 1: perc = remap(_score, crank, brank, 0, _bbox_height); break;
	        default: perc = remap(_score, 0, crank, 0, _bbox_height); break;
	    }
	}
    draw_sprite_part(spr_ranks_hudfill, rank_ix,
	0,
	_bbox_bottom - perc,
	sprite_get_width(spr_ranks_hudfill),
	_bbox_bottom,
	rx - sprite_get_xoffset(spr_ranks_hudfill),
	ry - sprite_get_yoffset(spr_ranks_hudfill) + _bbox_bottom - perc);
	
    draw_set_valign(fa_top);
    draw_set_halign(fa_left);
    draw_set_font(global.collectfont);
    var text_y = 0;
    var cs = 0;

			
    var str = string(_score);
    var w = string_width(str);
    var xx = hud_xx - (w / 2);
	
	collect_shake = max(collect_shake - 1, 0)
	if prevpoints != _score {
		prevpoints = _score
		collect_shake = 5	
	}
  
    draw_set_alpha(alpha);
    for (var i = 0; i < string_length(str); i++) {
        var yy = (((i + 1) % 2) == 0) ? -5 : 0;
        draw_text(floor(xx), floor((hud_yy - 56) + text_y + yy), string_char_at(str, i + 1));
        xx += (w / string_length(str));
    }
    draw_reset_props()
}

with timer {
	fillscroll += 0.2
	fillscroll %= sprite_get_width(spr_timer_barfill)
	
	draw_set_mask_begin()
	draw_sprite_part(spr_timer_bar, 1, 0, 0, remap(global.escape.time, global.escape.maxTime, 0, 6, 299), sprite_get_height(spr_timer_bar), x, y)
	draw_set_mask_end(false)
    for (var i = 0; i < round(sprite_get_width(spr_timer_bar) / sprite_get_width(spr_timer_barfill)) + 1; i++)
        draw_sprite(spr_timer_barfill, 0, x - fillscroll + (i * sprite_get_width(spr_timer_barfill)), y);
	draw_reset_mask()

	draw_sprite(spr_timer_bar, 0, x, y);
	john_ix += 0.35
	john_ix %= sprite_get_number(john_sprite) - 1
	//280 (or 270) fits the bar but the actual final value (299) overlaps so its not visible when time reaches 0 
	draw_sprite(john_sprite, john_ix, x + 13 + remap(global.escape.time, 0, global.escape.maxTime, 280, 0), y + 20);
	draw_sprite(pizzaface_sprite, pizzaface_ix, x + 320, y + 10);
	if ((!global.escape.active || !showtime) || obj_game.isSecret()) {
	    y = approach(y, yend, 4);
	} else {
		if pizzaface_sprite != spr_timer_pizzaface3
			showtime = 100
		y = approach(y, ystart, 1);
	}
	pizzaface_ix += 0.35
	if pizzaface_ix > sprite_get_number(pizzaface_sprite) - 1
		pizzaface_ix %= sprite_get_number(pizzaface_sprite)
	if global.escape.time == 0 && global.escape.active && !obj_game.isSecret() {
	    if (pizzaface_sprite == spr_timer_pizzaface1) {
	        pizzaface_sprite = spr_timer_pizzaface2;
	        pizzaface_ix = 0;
	    } else if (pizzaface_sprite == spr_timer_pizzaface2) {
	        if pizzaface_ix + 0.35 > sprite_get_number(pizzaface_sprite) - 1 {
	            pizzaface_sprite = spr_timer_pizzaface3;
	            pizzaface_ix = 0;
	        }
	    } else {
			showtime = max(showtime - 1, 0)	
		}
	}
	var minutes = 0;
	var seconds = 0;
	var _time = global.escape.time 
	while _time > (60 * 60) {
		minutes++
		_time -= (60 * 60)
	}
	while _time > 60 {
		seconds++
		_time -= 60
	}
	if (seconds < 10)
	    seconds = "0" + string(seconds);
	else
	    seconds = string(seconds);
	minutes = string(minutes)
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_font(global.bigfont);
	draw_text(x + 153, y + 18 - (sprite_get_yoffset(spr_font) / 2), minutes + ":" + seconds);
	draw_reset_props()
}