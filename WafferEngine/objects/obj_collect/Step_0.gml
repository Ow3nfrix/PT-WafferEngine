if !pizzasona
	visible = !place_meeting(x, y, obj_secretbigblock) && !place_meeting(x, y, obj_secretmetalblock)
depth = place_meeting(x, y, obj_destroyable) ? 102 : 2
var _enabled = true
if is(object_index, obj_escapecollect, obj_escapecollectbig) {
	if global.escape.active
		image_alpha = 1;
}
if visible && abs(distance_to_object(obj_player)) < 25 && image_alpha = 1 && !place_meeting(x, y, obj_destroyable) && !place_meeting(x, y, obj_secretbigblock) && _enabled && visible{
    if (!gotowardsplayer)
        scr_ghostcollectible();
    gotowardsplayer = true;
}
if gotowardsplayer  {
    move_towards_point(obj_player.x, obj_player.y, movespeed);
    movespeed++;
}