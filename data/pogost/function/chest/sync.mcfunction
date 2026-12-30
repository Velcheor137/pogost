# Макрос (id), на месте хитбокса: содержимое сундуков → запись. Нет сундука (например, /kill) — запись не меняется.
# Сундуки держатся на месте: вагонетку можно толкнуть
$execute as @e[type=minecraft:chest_minecart,tag=pg_chest_a,scores={pg_grave_id=$(id)}] run tp @s ~ ~ ~
$execute as @e[type=minecraft:chest_minecart,tag=pg_chest_b,scores={pg_grave_id=$(id)}] run tp @s ~ ~0.7 ~
data modify storage pogost:tmp ct set value {a:[],b:[]}
$data modify storage pogost:tmp ct.a set from entity @e[type=minecraft:chest_minecart,tag=pg_chest_a,scores={pg_grave_id=$(id)},limit=1] Items
$data modify storage pogost:tmp ct.b set from entity @e[type=minecraft:chest_minecart,tag=pg_chest_b,scores={pg_grave_id=$(id)},limit=1] Items
$execute if entity @e[type=minecraft:chest_minecart,tag=pg_chest_a,scores={pg_grave_id=$(id)}] run data modify storage pogost:graves ids[{id:$(id)}].a set from storage pogost:tmp ct.a
scoreboard players set #chb pg_data 0
$execute if entity @e[type=minecraft:chest_minecart,tag=pg_chest_b,scores={pg_grave_id=$(id)}] store success score #chb pg_data run data modify storage pogost:graves ids[{id:$(id)}].b set from storage pogost:tmp ct.b
$execute if score #chb pg_data matches 1 run data modify storage pogost:graves ids[{id:$(id)}].raw set value 1b
