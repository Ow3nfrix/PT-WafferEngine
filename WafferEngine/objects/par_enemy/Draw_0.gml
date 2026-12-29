var _x = x
var _y = y
if hitstun {
	if !supertaunted {
		_x += irandom_range(-2, 2)
		_y += irandom_range(-2, 2)	
	} else {
		_x += irandom_range(-4, 4)
		_y += irandom_range(-4, 4)
	}

}
draw_sprite_ext(sprite_index, image_index, _x, _y, xscale, 1, 0, image_blend, image_alpha)
if states.state == stunState {
	stunbirdImg += 0.35
	draw_sprite(spr_enemybird, stunbirdImg, _x, _y - 40)	
} else {
	stunbirdImg = 0	
}