var p1 = tex_max - array_length(tex_list);
var p2 = 0
var p3 = 0
var t = (p1 + p2 + p3) / (tex_max);
var spr_w = sprite_get_width(spr_loadingscreen);
var spr_h = sprite_get_height(spr_loadingscreen);
var xx = floor((960 / 2) - (spr_w / 2));
var yy = floor((540 / 2) - (spr_h / 2));
draw_sprite(spr_loadingscreen, 0, xx, yy);
draw_sprite_part(spr_loadingscreen, 1, 0, 0, spr_w * t, spr_h, xx, yy);
