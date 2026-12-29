if (other.up.pressed && other.grounded) {
	with (other) {
		with instance_create_depth(x, y, -999, obj_flyingEnemy) {
			fmod_play_quick3D("event:/SFX/misc/clothswitch")
			hsp = irandom_range(-5, 5)
			vsp = -irandom_range(6, 11)
			usepalette = true
			sprite_index = other.spr.palettedebris
			spr_palette = other.spr.palette
			paletteselect = other.paletteselect
			pattern = other.pattern
		}
	}
	paletteselect++
	if (paletteselect >= array_length(palettes))
		paletteselect = 0
	other.pattern = palettes[paletteselect].pattern
	other.paletteselect = palettes[paletteselect].index
	savefile_write("game_palette", palettes[paletteselect].name)
}
