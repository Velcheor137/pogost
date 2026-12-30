# Рекурсия вниз до твёрдого блока (до 48). Под могилой пустота мира — ставится обсидиан
scoreboard players add #gsteps pg_data 1
execute if score #gsteps pg_data matches ..48 if block ~ ~-1 ~ #pogost:grave_passable unless block ~ ~-1 ~ minecraft:void_air positioned ~ ~-1 ~ run return run function pogost:death/place_down
execute if block ~ ~-1 ~ minecraft:void_air run setblock ~ ~ ~ minecraft:obsidian
execute if block ~ ~ ~ minecraft:obsidian positioned ~ ~1 ~ run return run function pogost:death/spawn
function pogost:death/spawn
