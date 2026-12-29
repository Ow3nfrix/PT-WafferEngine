event_inherited();
value = 50
sprite_index = asset_get_index("spr_pizzacollect" + string(1 + irandom(4)))
combo_add = 60
got = function() {
	with obj_hud
		tv_do_expression(spr_player_tv_exprcollect, 150)
}
pizzasona = false