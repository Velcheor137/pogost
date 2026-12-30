# Обычно могила ставится там, где лежит погибший. При мгновенном возрождении игрок уже на точке спавна,
# тогда берётся последнее место, где его видели живым (track/update). Любая ветка заканчивается могилой
scoreboard players set #gv_done pg_data 0
scoreboard players set #gv_ovr pg_data 0
execute if entity @s[nbt={Health:0.0f}] run return run function pogost:death/place
execute unless score #cfg_track pg_admin matches 1.. run return run function pogost:death/place
execute unless score @s pg_lok matches 1 run return run function pogost:death/place
function pogost:track/place_last
scoreboard players set #gv_ovr pg_data 0
execute unless score #gv_done pg_data matches 1 run function pogost:death/place
