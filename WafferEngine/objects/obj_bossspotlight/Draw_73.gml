draw_set_mask_begin()
var tx = room_width / 2;
var ty = room_height / 2;
if instance_exists(objectID) {
	tx = objectID.x;
	ty = objectID.y;
}
draw_circle_color(tx - CX, ty - CY, radius, c_white, c_white, 0);
draw_set_mask_end(true)
draw_set_color(c_black);
draw_set_alpha(0.8);
draw_rectangle(0, 0, 960, 540, false)
draw_set_color(c_white);
draw_set_alpha(1);
draw_reset_mask()
