with other {
	if !instance_exists(obj_cutscene) {
		with other
			anim_set(spr_secretportal_close)
		cutscene_create(cutsceneSecretportal, {
			eye : other.id,
			secret : other.secret,
			targetRoom : other.targetRoom,
		})
	}
}