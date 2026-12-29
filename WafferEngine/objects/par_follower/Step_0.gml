
if (lock) {
    if anim_ended(spr_intro) {
		if instance_exists(tauntID)
			instance_destroy(tauntID)
		lock = false
		anim_set(spr_idle)
	}
	exit;
}
visible = (room == rank_room || room == timesuproom) ? false : obj_player.visible;
if obj_player.states.state != obj_player.ladderState && !is(obj_player.sprite_index, obj_player.spr.lookdoor, obj_player.spr.walkfront) {
  if (space < maxspace && dir == -1)
      space += spaceaccel;
  if (space > -maxspace && dir == 1)
      space -= spaceaccel;
} else {
  space = approach(space, 0, spaceaccel);
}
if dir != obj_player.xscale
    dir = obj_player.xscale;
var xx = followID.x + round(xoffset * space);
var yy = followID.y;
var msk = followID.mask_index
ds_queue_enqueue(queue, xx, yy, msk);
if ds_queue_size(queue) > lag {
    var _x = ds_queue_dequeue(queue);
    var _y = ds_queue_dequeue(queue);
	var _mask = ds_queue_dequeue(queue)
    if !use_collision {
        x = interp < 1 ? lerp(x, _x, interp) : _x;
        y = interp < 1 ? lerp(y, _y, interp) : _y;
		if lastplayerposx != x {
			anim_set(spr_move)	
		} else {
			anim_set(spr_idle)	
		}
		if interp < 1
			interp = approach(interp, 1, 0.01);
    }
    mask_index = _mask;
}
lastplayerposx = x;
lastplayerposy = y;
xscale = obj_player.xscale
yscale = obj_player.yscale