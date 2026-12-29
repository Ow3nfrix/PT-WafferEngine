addToSaveroom()
global.janitor = true;
global.combotime = 60;
create_particle(x, y, PARTICLE.TINYTAUNT)
with follower_add(x, y, "gerome", "collected", "keymove", "keyidle") {
	tauntID = instance_create_depth(x, y, 1, obj_tinytaunteffect)
	tauntID.sprite_index = spr_taunteffect
	tauntID.baddieID = id
}
fmod_play_quick("event:/SFX/misc/geromegot")
instance_destroy();