image_speed = 0.35
xscale = image_xscale
image_xscale = 1
collision_init()

states = new am_statemachine()
bossVulnerable()
bossBlown()
bossHurt()

spotlightID = instance_create_depth(0, 0, -599, obj_bossspotlight)
spotlightID.objectID = id

spr_palette = noone
paletteindex = 0

hurt = false
hitstun = 0
parryable = false
flash = false
thrown = false
stuntouch = 0
blackout = false

skipintro = false
introbuffer = 80
atHitstun = noone

punchcount = 20
superattackdamage = 3
flashbuffer = -1
bossvulnerable_snd = fmod_instance_create("event:/SFX/misc/bossvulnerable")
depth = 0
og_depth = depth

