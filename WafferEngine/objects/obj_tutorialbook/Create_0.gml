depth = 10;
image_speed = 0.05;
mask_index = spr_tutorialgranny_sleep;

show = false;
compiled = false;
lang_name = "";
donepanic = false;
wave_timer = 0;
surfclip = noone;
surffinal = noone;
showgranny = true;
change_y = true;
voicecooldown = 0;
langentry = "granny_default"
text = lang_get("granny_default") 
text_borderpad = 32;
text_contentpad = 16;
text_ystart = text_borderpad;
text_y = -200;
tex_x = 0;
text_state = 0;
text_xscale = (960 - 64) / sprite_get_width(spr_tutorialbubble);
text_oldxscale = text_xscale;
text_yscale = 1;
text_sprite_width = sprite_get_width(spr_tutorialbubble);
text_sprite_height = sprite_get_height(spr_tutorialbubble);
text_wave_x = 0;
text_wave_y = 0;
text_arr = noone;

compileText = function() {
	text = scr_separate_text(text, font, (text_sprite_width * text_xscale) - (text_contentpad * 2));
	if change_y
		text_y = -(text_yscale * text_sprite_height);
	else
		change_y = true;
	text_arr = new dynamicTextElement(text, font);
	text_yscale = (text_arr.height  + (text_contentpad * 2)) / text_sprite_height;
	text_yscale = max(text_yscale, 1);
}