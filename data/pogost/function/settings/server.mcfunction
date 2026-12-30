# #mv = 21..24: переключить настройку сервера (доступ проверяет menu/handle)
execute if score #mv pg_data matches 21 run function pogost:settings/cycle_track
execute if score #mv pg_data matches 22 store success score #cfg_fx pg_admin if score #cfg_fx pg_admin matches 0
execute if score #mv pg_data matches 23 store success score #cfg_xp pg_admin if score #cfg_xp pg_admin matches 0
execute if score #mv pg_data matches 24 store success score #cfg_swlock pg_admin if score #cfg_swlock pg_admin matches 0
function pogost:settings/open_server
