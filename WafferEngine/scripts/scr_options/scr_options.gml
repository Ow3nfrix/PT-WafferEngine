global.texfilter = false
global.fullscreen = 0
global.windowRes = 1
global.windowResolutions = [
	[480, 270],
	[960, 540],
	[1024, 576],
	[1280, 720],
	[1600, 900],
	[1920, 1080]
];
global.volume = {
	master : 1,
	sfx : 1,
	music : 1,
}
global.options = {
	timer : 0,
	hud : true,
	speedruntimer : false,
	screenshake : true,
	timertype : 0,
	camshake : false,
}
global.joystick_sjump = false
global.joystick_groundpound = false
global.keyboard_sjump = false
global.keyboard_groundpound = false

function get_options() {
	global.volume.music = read("musicVolume", 1)
	global.volume.master = read("masterVolume", 1)
	global.volume.sfx = read("sfxVolume", 1)
		
	global.gamepad_deadzone = read("deadzone", 0.4)
	global.gamepad_deadzone_V = read("deadzone_V", 0.1)
	global.gamepad_deadzone_H = read("deadzone_H", 0.1)
	global.gamepad_deadzone_press = read("deadzone_press", 0.15)
	global.gamepad_deadzone_sjump = read("deadzone_sj", 0.85)
	global.gamepad_deadzone_crouch = read("deadzone_cr", 0.65)
		
	global.windowRes = read("windowres", 1)
	global.fullscreen = read("fullscreen", 1)
	global.texfilter = read("texfilter", 0)
	global.options.hud = read("showhud", 1)
	global.options.timer = read("timer", 0)
	global.options.camshake = read("camshake", true)
	global.options.vsync = read("vsync", false)
	global.options.speedruntimer = read("speedruntimer", false)
	
	global.joystick_sjump = read("joystick_sj", true)
	global.joystick_groundpound = read("joystick_gp", true)
	global.keyboard_sjump = read("keyboard_sj", true)
	global.keyboard_groundpound = read("keyboard_gp", true)
	
}
