var _x = x
var _y = y
var _spr = sprite_index
var _img = image_index
var _xsc = xscale
var _ysc = yscale
image_alpha = 1
if hurted && states.state != hurtState
	image_alpha = (obj_game.cycle % 5) == 0 ? 0 : 1
chargeImg += 0.35
chargeImg %= sprite_get_number(spr_chargeeffect)
if states.state == mach3State
	draw_sprite_ext(spr_chargeeffect, chargeImg, x, y, xscale, yscale, 0, c_white, 1)

if hitstun {
	_x += irandom_range(-2, 2)
	_y += irandom_range(-2, 2)
}

player_draw_pattern(sprite_index, image_index, x, y, xscale, yscale, 0, c_white, image_alpha)
if flash
	gpu_set_fog(true, c_white, 0, 1)
else
	set_playerpalette()
draw_sprite_ext(sprite_index, image_index, x, y, xscale, yscale, 0, c_white, image_alpha)
pal_swap_reset()
if flash
	gpu_set_fog(false, c_white, 0, 1)
if vsp < 0
	groundpoundcharge = 0
if groundpoundcharge >= 24 && vsp > 0 {
	superslamImg += 0.35
	superslamImg %= sprite_get_number(spr_superslameffect)
	draw_sprite(spr_superslameffect, superslamImg, _x, _y)
}

if speedlines
	draw_sprite_ext(spr_speedlines, speedlines_img, x, y, xscale, 1, 0, c_white, 1)

if place_meeting(x, y, obj_uparrowhitbox) && states.state == normalState
	drawInputVerb(inputVerb.UP, x - 16, y - 50 + wave(-1, 1, 0.2, 0) - 4)

draw_reset_props()
//draw_text(x, y - 60, string(vsp))
draw_text(x, y - 71, string(windingAnim))
//draw_sprite(mask_index, 0, x, y)