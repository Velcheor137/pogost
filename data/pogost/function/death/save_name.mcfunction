# Ник владельца текстом в ids[-1].name: нужен админу, когда владелец не в сети.
# Модификатор fill_player_head записывает профиль игрока в голову на временной сущности
summon minecraft:item_display ~ ~ ~ {Tags:["pg_name"],view_range:0f,item:{id:"minecraft:player_head",count:1}}
item modify entity @e[type=minecraft:item_display,tag=pg_name,limit=1] contents {type:"minecraft:fill_player_head",entity:"this"}
data modify storage pogost:graves ids[-1].name set from entity @e[type=minecraft:item_display,tag=pg_name,limit=1] item.components."minecraft:profile".name
kill @e[type=minecraft:item_display,tag=pg_name]
