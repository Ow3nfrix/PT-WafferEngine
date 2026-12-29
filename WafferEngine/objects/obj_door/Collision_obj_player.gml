var _rm = targetRoom
var _dr = targetDoor
with other {
	if !instance_exists(obj_roomTrans) && canenterdoor() && up.pressed && grounded && other.canEnter() {
		other.atEnter()
		if is(other.object_index, obj_geromedoor, obj_keydoor) && ds_list_find_index(global.saveroom, other.id) == -1 {
			addToSaveroom(other.id)
			cutscene_create(cutsceneUnlockdoor, {
				targetroom : _rm,	
				targetdoor : _dr,
			})
		} else {
			states.set(actorState)
			hsp = 0
			movespeed = 0
			anim_set(spr.lookdoor)
			obj_player.targetDoor = _dr
			with instance_create_depth(0, 0, -998, obj_roomTrans) 
				targetRoom = _rm
			
		}
		
	}
}