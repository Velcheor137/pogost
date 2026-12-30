# От имени игрока: поставить могилу там, где его последний раз видели живым
data modify storage pogost:tmp pl set value {}
execute store result storage pogost:tmp pl.x int 1 run scoreboard players get @s pg_lx
execute store result storage pogost:tmp pl.y int 1 run scoreboard players get @s pg_ly
execute store result storage pogost:tmp pl.z int 1 run scoreboard players get @s pg_lz
data modify storage pogost:tmp pl.dim set value "minecraft:overworld"
execute if score @s pg_ldim matches 1 run data modify storage pogost:tmp pl.dim set value "minecraft:the_nether"
execute if score @s pg_ldim matches 2 run data modify storage pogost:tmp pl.dim set value "minecraft:the_end"
execute if score @s pg_ldim matches 3 run return run function pogost:track/place_other
function pogost:track/place_in with storage pogost:tmp pl
