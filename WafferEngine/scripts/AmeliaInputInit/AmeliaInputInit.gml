enum inputVerb {
	UP, DOWN, LEFT, RIGHT,
	
	JUMP, GRAB, TAUNT, MACH,
	
	SUPERJUMP,
	GROUNDPOUND,
	
	PAUSE,
	
	MENU_UP,
	MENU_DOWN,
	MENU_LEFT,
	MENU_RIGHT,	
	MENU_ACCEPT,
	MENU_CLEAR,
	MENU_QUIT,
	MENU_BACK,
	MENU_RESET,

	ENUM_LENGTH,
}
enum inputGroup { PLAYER }
enum inputType { key, gamepad_button, gamepad_stick, mouse, }
enum controllerType {
	unknown,
	nintendo, // just to swap a couple of buttons
	playstation,
	xbox,
}

// These was for me to not get confused
#macro gp_A gp_face1
#macro gp_B gp_face2
#macro gp_X gp_face3
#macro gp_Y gp_face4
#macro gp_L gp_shoulderl
#macro gp_R gp_shoulderr
#macro gp_LTRIGGER gp_shoulderlb
#macro gp_RTRIGGER gp_shoulderrb
#macro inputdata_filename "inputData.sav" // Self explainatory

global.gamepad_deadzone_sjump = 0.85
global.gamepad_deadzone_crouch = 0.65

global.gamepad_deadzone = 0.4
global.gamepad_deadzone_H =  0.1
global.gamepad_deadzone_V =  0.1
global.gamepad_deadzone_press = 0.15
global.inputProfile = "keyboard and mouse"
global.inputData = {}
global.inputVerbs = []
global.inputVerbGropus = []
global.inputControllers = []

// Load init data file
if file_exists(inputdata_filename) {
	var buff = buffer_load(inputdata_filename)
	global.inputData = json_parse(buffer_read(buff, buffer_string))
	buffer_delete(buff)
	buff = -1
}

// Example macro usage
#macro key_left_held inputIsHeld(inputVerb.LEFT)
#macro key_left_pressed inputIsPressed(inputVerb.LEFT)
#macro key_left_released inputIsReleased(inputVerb.LEFT)

// Example init usage, you can also leave inputs as blank
new inputVerbBuild(0, inputVerb.UP, "up", vk_up, gp_padu, -gp_axislv)
new inputVerbBuild(0, inputVerb.DOWN, "down", vk_down, gp_padd, gp_axislv)
new inputVerbBuild(0, inputVerb.LEFT, "left", vk_left, gp_padl, -gp_axislh)
new inputVerbBuild(0, inputVerb.RIGHT, "right", vk_right, gp_padr, gp_axislh)
new inputVerbBuild(0, inputVerb.JUMP, "jump", "Z", gp_A) 
new inputVerbBuild(0, inputVerb.GRAB, "grab", "X", gp_X)
new inputVerbBuild(0, inputVerb.TAUNT, "taunt", "C", gp_Y)
new inputVerbBuild(0, inputVerb.MACH, "mach", vk_shift, gp_R, gp_RTRIGGER)	
new inputVerbBuild(0, inputVerb.PAUSE, "pause", vk_escape, gp_start)
new inputVerbBuild(0, inputVerb.SUPERJUMP, "superjump")
new inputVerbBuild(0, inputVerb.GROUNDPOUND, "groundpound")

new inputVerbBuild(0, inputVerb.MENU_ACCEPT, "menu_accept", "Z", gp_A)	
new inputVerbBuild(0, inputVerb.MENU_UP, "menu_up", vk_up, gp_padu, -gp_axislv)
new inputVerbBuild(0, inputVerb.MENU_DOWN, "menu_down", vk_down, gp_padd, gp_axislv)
new inputVerbBuild(0, inputVerb.MENU_LEFT, "menu_left", vk_left , gp_padl, -gp_axislh)
new inputVerbBuild(0, inputVerb.MENU_RIGHT, "menu_right", vk_right, gp_padr, gp_axislh)
new inputVerbBuild(0, inputVerb.MENU_QUIT, "menu_quit", "X", gp_X)		
new inputVerbBuild(0, inputVerb.MENU_BACK, "menu_back", "X", vk_escape, gp_X)		
new inputVerbBuild(0, inputVerb.MENU_CLEAR, "menu_clear", "C", gp_Y)
new inputVerbBuild(0, inputVerb.MENU_RESET, "menu_reset", vk_f1, gp_select)


/* Input groups, made if you wanna do a bulk action with multiple binds like clear or blocking them, usually helpfull for pausing your game
example : global.inputGroups[inputGroup.PLAYER] = [inputVerb.UP, inputVerb.DOWN, inputVerb.LEFT, inputVerb.RIGHT, inputVerb.JUMP, inputVerb.GRAB, inputVerb.TAUNT, inputVerb.MACH]
*/
global.inputGroups[inputGroup.PLAYER] = [inputVerb.UP, inputVerb.DOWN, inputVerb.LEFT, inputVerb.RIGHT, inputVerb.JUMP, inputVerb.GRAB, inputVerb.TAUNT, inputVerb.MACH]


/*
You can straight up link the verbs to a variable and reference the without having to update the variable
example here
	
	// Create
	jump = inputGetVerb(inputVerb.JUMP)
	
	// Input check
	jump.pressed or jump.held or jump.released
	
*/