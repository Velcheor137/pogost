# Окно «Управление сервером» (доступ проверяет menu/handle; сюда же ведёт admin/claim)
data modify storage pogost:tmp ss set value {n:0,trk_t:"обычно",trk_c:"#5EDC8F",fx_t:"выкл",fx_c:"#FF6B6B",xp_t:"выкл",xp_c:"#FF6B6B",sw_t:"все",sw_c:"#5EDC8F"}
execute store result storage pogost:tmp ss.n int 1 if data storage pogost:graves ids[]
execute if score #cfg_track pg_admin matches 0 run data modify storage pogost:tmp ss merge value {trk_t:"выкл",trk_c:"#FF6B6B"}
execute if score #cfg_track pg_admin matches 1 run data modify storage pogost:tmp ss merge value {trk_t:"редко",trk_c:"#FFD166"}
execute if score #cfg_track pg_admin matches 3 run data modify storage pogost:tmp ss merge value {trk_t:"часто",trk_c:"#7FE0F0"}
execute if score #cfg_fx pg_admin matches 1 run data modify storage pogost:tmp ss merge value {fx_t:"вкл",fx_c:"#5EDC8F"}
execute if score #cfg_xp pg_admin matches 1 run data modify storage pogost:tmp ss merge value {xp_t:"вкл",xp_c:"#5EDC8F"}
execute if score #cfg_swlock pg_admin matches 1 run data modify storage pogost:tmp ss merge value {sw_t:"админы",sw_c:"#9B7CFF"}
function pogost:settings/dialog_srv with storage pogost:tmp ss
