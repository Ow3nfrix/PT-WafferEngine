draw_set_props(0, 0, global.bigfont, c_white, 1)
var c = (key_select == -1) ? c_white : c_gray;
draw_text_colour((960 / 2) - 250, 50, lang_get("options_back"), c, c, c, c, 1);
var ks = key_select;
ks = max(ks, 0);
select_visual = lerp(select_visual, ks, 0.1);
var xx = (960 / 2) - 60;
for (var i = 0; i < array_length(input); i++) {
    var b = input[i];
    c = (key_select == i) ? c_white : c_gray;
    var yy = (50 - (select_visual * 50)) + (50 * i);
    if (array_length(b) < 2)
        draw_sprite_ext(spr_controlicons, i, xx, yy, 1, 1, 0, c, 1);
    else {
        draw_text_color(xx, yy, string_upper(b[1]), c, c, c, c, 1);
    }
    var x2 = 960 - 64;

    var j = array_length(controller ? inputGetVerb(b[0]).gamepad : inputGetVerb(b[0]).keyboard) - 1;
    while j > -1 {
		drawInputVerb(b[0], x2, yy, 1, 1, 0, c, 1, controller ? 1 : 0, j)
        x2 -= 48;
        j--;
    }
}
draw_set_props(1, 0, global.creditsfont)
tip.draw(32, 540 - 240)
if selecting {
	draw_set_props(1, 1, global.bigfont, c_white, 0.5)
    draw_rectangle_color(0, 0, 960, 540, c_black, c_black, c_black, c_black, false);
    draw_set_alpha(1);
    draw_text_color(960 / 2, 540 / 2, lang_get("options_pressany"), c_white, c_white, c_white, c_white, 1);
}
draw_reset_props()
