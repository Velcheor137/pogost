# Рекурсия: опускает части надгробия на блок, пока под ним не будет твёрдого блока (до 48 за проход)
scoreboard players add #gsteps pg_data 1
scoreboard players operation #sid pg_data = @s pg_grave_id
execute as @e[tag=pg_gv] if score @s pg_grave_id = #sid pg_data at @s run tp @s ~ ~-1 ~
execute if score #gsteps pg_data matches ..47 positioned ~ ~-1 ~ if block ~ ~-1 ~ #pogost:grave_passable unless block ~ ~-1 ~ minecraft:void_air run function pogost:death/settle
