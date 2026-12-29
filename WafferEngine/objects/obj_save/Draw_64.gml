icon_index += 0.35
icon_index %= sprite_get_number(spr_pizzaslice)
iconAlpha = max(iconAlpha - 0.05, 0)
draw_sprite_ext(spr_pizzaslice, icon_index, 960 - 64, 540 - 60, 1, 1, 0, c_white, min(iconAlpha, 1));