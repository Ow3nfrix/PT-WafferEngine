with other {
	if states.state != actorState {
		global.treasure = true
		global.combo.time = 60
		cutscene_create(cutsceneTreasure)
		other.x = x - 18;
		other.y = y - 35;
		other.depth = -20;
		other.dowave = false
		other.effectid = instance_create_depth(other.x + 18, other.y, -5, obj_treasureeffect);
	}
}