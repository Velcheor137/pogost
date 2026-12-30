# Макрос (id), от имени и на месте хитбокса: сохранить содержимое, убрать сундуки, вернуть надгробие
$function pogost:chest/sync {id:$(id)}
$data remove storage pogost:graves ids[{id:$(id)}].open
$execute as @e[type=minecraft:chest_minecart,tag=pg_chest,scores={pg_grave_id=$(id)}] at @s run function pogost:chest/discard
tag @s remove pg_open
data merge entity @s {width:1.3f,height:1.4f}
$execute as @e[type=minecraft:item_display,tag=pg_gv_model,scores={pg_grave_id=$(id)}] run data modify entity @s view_range set value 0.7f
playsound minecraft:block.chest.close master @a[distance=..8] ~ ~ ~ 0.7 0.8

# пустая могила исчезает, оставшийся в ней опыт выпадает
scoreboard players set #la pg_data 0
scoreboard players set #lb pg_data 0
$execute store result score #la pg_data run data get storage pogost:graves ids[{id:$(id)}].a
$execute store result score #lb pg_data run data get storage pogost:graves ids[{id:$(id)}].b
scoreboard players operation #la pg_data += #lb pg_data
$execute if score #la pg_data matches 0 run return run function pogost:death/drop {id:$(id)}
$execute as @e[type=minecraft:text_display,tag=pg_gv_text,scores={pg_grave_id=$(id)}] run function pogost:death/refresh_text
