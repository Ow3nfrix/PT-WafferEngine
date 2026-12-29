#macro FORCE_UNLOCK_PALETTES false
#macro FORCE_UNLOCK_ACH false
#macro CW camera_get_view_width(view_camera[0])
#macro CH camera_get_view_height(view_camera[0])
#macro CX camera_get_view_x(view_camera[0])
#macro CY camera_get_view_y(view_camera[0])
#macro screen_width obj_screen.screenWidth
#macro screen_height obj_screen.screenHeight

global.currentLanguage = "EN"
global.characterPalettes = {}
global.achievements = {}
global.achievementConstants = []
global.musicrooms = ds_map_create()
global.levels = []
global.bosses = []
lang_init()

// Palettes
with new createPalette(CHARACTERS.PEP, "default", 1)
	unlocked = true
new createPalette(CHARACTERS.PEP, "default", 2)
new createPalette(CHARACTERS.PEP, "default", 3)
new createPalette(CHARACTERS.PEP, "default", 4)
new createPalette(CHARACTERS.PEP, "default", 5)
new createPalette(CHARACTERS.PEP, "default", 6)
new createPalette(CHARACTERS.PEP, "tester", 11, spr_patterntest)

// Achievements
new createAchievement("ach_testlevel1", spr_achievement_testlevel, 0)
with new createAchievement("ach_testlevel2", spr_achievement_testlevel, 2) {
	tauntcount = 0
	atReset = function() {
		tauntcount = 0	
	}
}

/* Levels and bosses
 for these just use obj_hubgate and set "level" to the matching level entry  */
new levelPreset("testlevel", test_1, [0, 7], 5000, spr_gate_testlevel, spr_titlecard_testlevel, "event:/Music/testleveltitlecard", "tg_testlevel", spr_testlevel_icon, spr_treasure)
new bossPreset("testboss", 6, rm_bosstest, spr_gate_blupperman, spr_vsbluperman, spr_vstitle_bluperman, spr_bluperman_icon, "tg_testboss")
with new levelPreset("tutorial", tutorial_1, [1, 30], 10000, spr_gate_tutorial, noone, noone, noone, spr_testlevel_icon, noone)
	include_in_percent = false

// Music
new add_music(test_1, "event:/Music/testlevel", "event:/Music/testlevelsecret", function() {
	if room == test_2
		return 1;
	if room == test_1
		return 0;
	return noone;
})
new add_music(rm_test, "event:/Music/hub", "event:/Music/testlevelsecret")
new add_music(rm_mainmenu, "event:/Music/mainmenu")
	
with new add_music(rm_bosstest, "event:/Music/bosstest")
	playAtStart = false