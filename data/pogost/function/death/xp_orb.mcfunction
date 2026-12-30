# Рекурсия: сфера вмещает не больше 30000 (Value — short)
execute unless score #xp pg_data matches 1.. run return 0
scoreboard players operation #orb pg_data = #xp pg_data
execute if score #orb pg_data matches 30001.. run scoreboard players set #orb pg_data 30000
summon minecraft:experience_orb ~ ~0.5 ~ {Tags:["pg_orb"]}
execute store result entity @e[type=minecraft:experience_orb,tag=pg_orb,limit=1] Value short 1 run scoreboard players get #orb pg_data
tag @e[type=minecraft:experience_orb,tag=pg_orb] remove pg_orb
scoreboard players operation #xp pg_data -= #orb pg_data
function pogost:death/xp_orb
