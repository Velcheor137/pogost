# Выкл → Редко → Обычно → Часто → Выкл
scoreboard players add #cfg_track pg_admin 1
execute unless score #cfg_track pg_admin matches 0..3 run scoreboard players set #cfg_track pg_admin 0
function pogost:settings/apply_track
