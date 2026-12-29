collision_update()
fmod_instance_move(snd)
if obj_player.sprite_index != obj_player.spr.breakdance {
    create_particle(x, y, PARTICLE.POOFEFFECT)
    instance_destroy()
}
