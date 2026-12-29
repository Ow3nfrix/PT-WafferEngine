fmod_studio_system_update(); 
fmod_studio_bus_set_volume(fmod_studio_system_get_bus("bus:/"), global.volume.master)
fmod_studio_bus_set_volume(fmod_studio_system_get_bus("bus:/music"), global.volume.music)
fmod_studio_bus_set_volume(fmod_studio_system_get_bus("bus:/sfx"), global.volume.sfx)
fmod_studio_bus_set_volume(fmod_studio_system_get_bus("bus:/pause_music"), global.volume.music)
fmod_studio_bus_set_volume(fmod_studio_system_get_bus("bus:/pause"), global.volume.sfx)
listenerAttributes.position.x = camera_get_view_x(view_camera[0]) + (camera_get_view_width(view_camera[0]) / 2)
listenerAttributes.position.y = camera_get_view_y(view_camera[0]) + (camera_get_view_height(view_camera[0]) / 2)
fmod_studio_system_set_listener_attributes(0, listenerAttributes)

