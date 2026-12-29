depth = 100
initPalettes = function() {
	active_character = obj_player.character
	palettes = []
	paletteselect = 0
	for (var i = 0; i < array_length(global.characterPalettes[$ active_character]); i++) {
		if global.characterPalettes[$ active_character][i].unlocked
			array_push(palettes, global.characterPalettes[$ active_character][i])	
	}
	
}
initPalettes()
alpha = 0