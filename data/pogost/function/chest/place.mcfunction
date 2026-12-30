# Макрос (id), от имени и на месте хитбокса: прячет надгробие и ставит два сундука.
# Источник истины — запись в storage: chest/sync копирует туда содержимое сундуков каждый тик
tag @s add pg_open
data merge entity @s {width:0f,height:0f}
$data modify storage pogost:graves ids[{id:$(id)}].open set value 1b
$execute as @e[type=minecraft:item_display,tag=pg_gv_model,scores={pg_grave_id=$(id)}] run data modify entity @s view_range set value 0f
summon minecraft:chest_minecart ~ ~ ~ {Tags:["pg_chest","pg_chest_a","pg_chest_new"],CustomName:{text:"Могила: инвентарь"},NoGravity:1b,Silent:1b,Invulnerable:1b}
summon minecraft:chest_minecart ~ ~0.7 ~ {Tags:["pg_chest","pg_chest_b","pg_chest_new"],CustomName:{text:"Могила: броня и остальное"},NoGravity:1b,Silent:1b,Invulnerable:1b}
scoreboard players operation @e[type=minecraft:chest_minecart,tag=pg_chest_new] pg_grave_id = @s pg_grave_id
$data modify entity @e[type=minecraft:chest_minecart,tag=pg_chest_new,tag=pg_chest_a,limit=1] Items set from storage pogost:graves ids[{id:$(id)}].a
$data modify entity @e[type=minecraft:chest_minecart,tag=pg_chest_new,tag=pg_chest_b,limit=1] Items set from storage pogost:graves ids[{id:$(id)}].b
tag @e[type=minecraft:chest_minecart,tag=pg_chest_new] remove pg_chest_new
