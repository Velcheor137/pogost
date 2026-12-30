# Рекурсия вверх: из-под мира (до 80 блоков) и из твёрдых блоков или лавы (ещё до 16)
scoreboard players add #gsteps pg_data 1
execute if score #gsteps pg_data matches ..80 if block ~ ~ ~ minecraft:void_air positioned ~ ~1 ~ run return run function pogost:death/place_up
execute if score #gsteps pg_data matches ..96 unless block ~ ~ ~ #pogost:grave_passable positioned ~ ~1 ~ run return run function pogost:death/place_up
scoreboard players set #gsteps pg_data 0
function pogost:death/place_down
