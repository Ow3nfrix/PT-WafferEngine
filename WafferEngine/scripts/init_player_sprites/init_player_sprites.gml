enum CHARACTERS {
	PEP,
}
global.characterSprites = {}
global.characterSprites[$ CHARACTERS.PEP] = new init_player_sprites("player")
function init_player_sprites(_prefix) constructor {
	#region
	static tags = [
		"idle", "move", "land", "land2", "jump", "fall", "breakdance", "taunt",
			
		"grabdash", "grabdashair", "grabdashairstart", "grabbump",
			
		"mach1", "mach2", "mach2jump", "mach2fall", "mach3", "mach4", "mach3jump", "mach3hit",
		"mach3hitwall", "machroll", "machrollend", "machrollendloop", "dive", "rollgetup", "machslideboost", "machslideboost3",
		"machslideboostfall", "machslideboostfall3", "machslide",
			
		"longjump", "longjumpend",
			
		"facehurt", "facehurtup",
		
		"machfreefall",
		
		"machslideend", "machslidestart",
			
		"walljumpstart", "walljumpend",
			

		"climbwall", "grabcancel", "wallsplat",
			
		"Sjumpcancelstart", "Sjumpcancel",
		"superjumpleft", "superjumpright", "superjumppreplight", "superjump", "superjumpland", "superjumpprep",
			
		"crouch", "crouchstart", "crouchmove", "crouchjump", "crouchfall", "crouchslip",
			
		"freefall", "facestomp",	
			
		"uppercut", "uppercutend",
			
		"bodyslamstart", "bodyslamfall", "bodyslamland",
			
		"poundcancel1", "poundcancel2",
			
		"intro1", "intro2", "intro3", "intro3loop", "intro3end",
			
		"supertaunt1", "supertaunt2", "supertaunt3", "supertaunt4",
			
		"stomp", "stompprep",
			
		"uppercutfinishingblow", "finishingblow1", "finishingblow2", "finishingblow3", "finishingblow4", "finishingblow5",
			
		"hurt", "hurtjump",
			
		"haulingidle", "haulingfall", "haulingjump", "haulingwalk", "haulingstart", "haulingland", "swingding", "swingdingend", "piledriver", "piledriverland",
			
		"parry1", "parry2", "parry3",
			
		"defeated1", "defeated2", "defeated3", "defeated4",
			
		"tumble", "tumbleend",
			
		"slipbanan1", "slipbanan2",
			
		"lookdoor",
		"backflip",

		"palette",
		"ladder",
		"laddermove",
		"ladderdown",
		"freefall",
		"palettedebris",
		"rockethitwall",
			
		"victory",
		"bump",
		"gottreasure",
		"vstitle",
		"levelcomplete",
		"bosshp",
		"deathend",
		"walkfront",
		"timesup",
		"entergate",
		"superspring",
		"winding",
		
		"rankD", "rankC", "rankB", "rankA", "rankS", "rankP",
		
		"suplexmash1", "suplexmash2", "suplexmash3", "suplexmash4", "suplexmash5", "suplexmash6", "suplexmash7",	

		"punch",
		"keyget",
		"dashpad",
		"technicaldifficulty",
		"enterlapportal",
		"exitlapportal",
		
		"tv_exprcollect",
		"tv_exprcombo",
		"tv_exprhurt",
		"tv_exprmach3",
		"tv_exprmach4",
		"tv_idle",
		"tv_off",
		"tv_open",
		"tv_whitenoise",
		"tv_exprhurt1",
		"tv_exprhurt2",
		"tv_exprhurt3",
		"tv_exprhurt4",
		"tv_exprhurt5",
		"tv_exprhurt6",
		"tv_exprhurt7",
		"tv_exprhurt8",
		"tv_exprhurt9",
		"tv_exprhurt10",
		"tv_exprpanic",
		
		"trickjump",

	]
	#endregion
	for (var i = 0; i < array_length(tags); i++) {
		var tag = tags[i]
		var _sprite_name = "spr_" + _prefix + "_" + tag 
		var spr = asset_get_index(_sprite_name)
		if !sprite_exists(spr) {
			if _prefix == "player"
				throw _sprite_name + " doesn't exist, the base sprite is needed in case if other character sprites are missing"
			spr = asset_get_index("spr_" + "player" + "_" + tag)
		}
		variable_struct_set(self, tag, spr)		
	}
}
function get_char_sprite(_char, _tag) {
	return global.characterSprites[$ _char][$ _tag];
}
function initPlayerSprites() {
	character = CHARACTERS.PEP
	spr = global.characterSprites[$ character]
}