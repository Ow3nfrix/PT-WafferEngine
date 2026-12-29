#macro bbox_width get_bbox_width()
#macro bbox_height get_bbox_height()
#macro sprite_xorigin sprite_get_xorigin()
#macro sprite_yorigin sprite_get_yorigin()
#macro sprite_xcenter sprite_get_xcenter()
#macro sprite_ycenter sprite_get_ycenter()
#macro sprite_xborder sprite_get_xborder()
#macro sprite_yborder sprite_get_yborder()
#macro bbox_xcenter (bbox_left + (bbox_width / 2))
#macro bbox_xrange random_range(bbox_left, bbox_right)
#macro bbox_ycenter (bbox_top + (bbox_height / 2))
#macro bbox_yrange random_range(bbox_top, bbox_bottom)
function draw_sprite_animated(spd, spr, xx, yy, xsc = 1, ysc = 1, rot = 0, col = c_white, al = 1) {
	draw_sprite_ext(spr, animate_frame(spr, spd), xx, yy, xsc, ysc, rot, col, al)
}
function draw_sprite_loop_scaled(spd, spr, xx, yy, xsc = 1, ysc = 1, rot = 0, col = c_white, al = 1) {
	draw_sprite_ext(spr, animate_frame(spr, spd), xx, yy, xsc, ysc, rot, col, al)
}
function animate_frame(spr, spd = 0.35) {
	return floor(current_time * spd * 60 / 1000) % sprite_get_number(spr);
}


function get_bbox_width(inst = self) { return (inst.bbox_right - inst.bbox_left) }
function get_bbox_height(inst = self) { return (inst.bbox_bottom - inst.bbox_top) }
function sprite_get_xorigin(spr = sprite_index, X = x) { return (X - sprite_get_xoffset(spr)) }
function sprite_get_yorigin(spr = sprite_index, Y = y) { return (Y - sprite_get_yoffset(spr)) }
function sprite_get_xcenter(spr = sprite_index, X = x) { return (sprite_get_xorigin(spr, X) + sprite_get_width(spr) / 2) }
function sprite_get_ycenter(spr = sprite_index, Y = y) { return (sprite_get_yorigin(spr, Y) + sprite_get_height(spr) / 2) }
function sprite_get_xborder(spr = sprite_index, X = x) { return (sprite_get_xorigin(spr, X) + sprite_get_width(spr)) }
function sprite_get_yborder(spr = sprite_index, Y = y) { return (sprite_get_yorigin(spr, Y) + sprite_get_height(spr)) }
function sprite_get_bbox_width(spr) {
	return sprite_get_bbox_right(spr) - sprite_get_bbox_left(spr);
}
function animUpdate(img, sprite, spd = 0.35) { return img + spd % sprite_get_number(sprite); }
function anim_set(spr, img = 0) {
	if sprite_index == spr	
		exit;
	image_index = img
	sprite_index = spr
}
function anim_is() {
	for (var i = 0; i < argument_count; i++) {
		if sprite_index == argument[i]
			return true;
	}
	return false;
}
function anim_is_at_frame(spr, img) {
	return anim_is(spr) && floor(image_index) == img
}
function anim_ended() {
	var ended = animationEnd() // just execute once
	for (var i = 0; i < argument_count; i++) {
		if sprite_index == argument[i] && ended
			return true;
	}
	return false;
}
function anim_set_if_ended() {
	var ended = animationEnd() // just execute once
	for (var i = 0; i < argument_count - 1; i++) {
		if sprite_index == argument[i] && ended
			anim_set(argument[argument_count - 1])
	}
}
function randomize_palette(spr) { return irandom(sprite_get_width(spr) - 1) }
function randomize_index(spr = sprite_index) { return irandom(sprite_get_number(spr) - 1) }
function animationEnd(img = image_index, spd = image_speed, spr = sprite_index) {
	return ((img + (spd)) > sprite_get_number(spr) - 1)
}