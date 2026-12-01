fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Whippy'
description 'Whippy graphics pack: LED streetlights, the look (timecycle), lighting fixes (Legacy and GTA V Enhanced)'
version '2.1.0'
whip_updates 'WHIPFX/whip_graphics'   -- whip_core checks this repository's releases for a newer version

-- stream/            the LED streetlights, for FiveM Legacy
-- stream_enhanced/   the same, for GTA V Enhanced
--   prop_*.yft             the streetlight and traffic-light poles
--   m25_2_distlodlights_*  the glow of lamps in the distance
--   *_critical_*.ymap      the light the lamps cast

-- the look's timecycle modifiers
files { 'data/whippy_led_timecycle.xml', 'data/whippy_led_look_snapshots.xml' }
data_file 'TIMECYCLEMOD_FILE' 'data/whippy_led_timecycle.xml'
data_file 'TIMECYCLEMOD_FILE' 'data/whippy_led_look_snapshots.xml'

client_scripts {
    'client/look_data.lua',       -- Legacy's look keyframes
    'client/look_snap.lua',       -- Enhanced's snapshot list
    'client/look_legacy.lua',     -- the look (colour grade by hour and weather) on Legacy
    'client/look_enhanced.lua',   -- the look on Enhanced
}
