if !global.options.hud
	exit;
if (text_state == 0 && text_y <= -(text_sprite_height * text_yscale))
	exit;
draw_sprite(spr_tutorialbubble_rope, 0, 64 + text_wave_x, text_y + text_wave_y);
draw_sprite(spr_tutorialbubble_rope, 0, (960 - 64) + text_wave_x, text_y + text_wave_y);
var xx = 32 + text_wave_x;
var yy = text_y + text_wave_y;
tex_x -= 0.5;
scr_draw_granny_texture(xx, yy, text_xscale, text_yscale, tex_x, tex_x);
draw_sprite_ext(spr_tutorialbubble, 0, xx, yy, text_xscale, text_yscale, 0, c_white, 1);
xx += level_xpad;
var y1 = 0;
for (var i = 0; i < array_length(levelarray); i++) {
	var b = levelarray[i];
	y1 = yy + 37;
	xx = round(xx);

	if !b.revealed && string_pos("boss", b.name) 
		gpu_set_fog(true, c_black, 0, 1)
	draw_sprite(b.icon, 0, xx, y1);
	if !b.revealed && string_pos("boss", b.name) 
		gpu_set_fog(false, c_white, 0, 1)	
	
	y1 += 47;
	
	var n = string_pos(b.rank, "dcbasp") - 1;
	if !b.revealed
		gpu_set_fog(true, c_black, 0, 1)
	draw_sprite(spr_list4, n, xx, y1);
	if !b.revealed
		gpu_set_fog(false, c_white, 0, 1)	
	
	y1 += 29;
	if string_pos("boss", b.name) {
		xx += level_xpad;
		continue;
	}
	if b.hasToppins {
		var w = sprite_get_width(spr_list1);
		var x2 = (count_bits(TOPPINS.ALL) * w) / 2;
		x2 *= -1;
		x2 += (w / 2);
		for (var j = 00000001; j < TOPPINS.ALL ; j = j << 1)  {
			var _index = bit_index(i)
			draw_sprite_ext(spr_list1, 0, xx + x2, y1, 1, 1, 0, has_bit(b.toppins, j) ? c_white : c_black, 1);
			x2 += w;
		}
		y1 += 29;
	}
	if b.hasSecrets {
		var w = sprite_get_width(spr_list2);
		var x2 = (3 * w) / 2;
		x2 *= -1;
		x2 += (w / 2);
		for (var j = 0; j < 3; j++) {
			var _gotsecret = (j + 1) <= b.secrets
			if !_gotsecret
				gpu_set_fog(true, c_black, 0, 1)		
			draw_sprite(spr_list2, 0, xx + x2, y1);
			if !_gotsecret
				gpu_set_fog(false, c_white, 0, 1)		
			x2 += w;
		}
		y1 += 29;
	}
	if b.hasTreasure {
		if !b.treasure
			gpu_set_fog(true, c_black, 0, 1)
		draw_sprite(spr_list3, 0, xx, y1);
		if !b.treasure
			gpu_set_fog(false, c_white, 0, 1)	
	}
	xx += level_xpad;
}
