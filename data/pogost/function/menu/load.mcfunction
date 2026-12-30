# Макрос (id), от имени и на месте игрока. Возвращает 1, если могила есть и доступна (владелец или админ).
# gr = запись, #own = своя, #near = рядом (до 8 блоков, хитбокс помечен pg_target)
tag @e[type=minecraft:interaction,tag=pg_target] remove pg_target
scoreboard players set #own pg_data 0
scoreboard players set #near pg_data 0
$execute unless data storage pogost:graves ids[{id:$(id)}] run return run function pogost:menu/gone
$execute if data storage pogost:graves ids[{id:$(id),del:1b}] run return run function pogost:menu/gone
$data modify storage pogost:tmp gr set from storage pogost:graves ids[{id:$(id)}]
execute store result score #go pg_data run data get storage pogost:tmp gr.owner
execute if score #go pg_data = @s pg_player_id run scoreboard players set #own pg_data 1
execute if score #own pg_data matches 0 unless entity @s[tag=pg_op] run return run function pogost:menu/gone
$tag @e[type=minecraft:interaction,tag=pg_gv_hit,distance=..8,scores={pg_grave_id=$(id)},limit=1] add pg_target
execute if entity @e[type=minecraft:interaction,tag=pg_target] run scoreboard players set #near pg_data 1
return 1
