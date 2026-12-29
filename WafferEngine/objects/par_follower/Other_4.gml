x = obj_player.x
y = obj_player.y
ds_queue_clear(queue)
event_perform(ev_step, ev_step_normal)
lastplayerposx = x
lastplayerposy = y
space = 0