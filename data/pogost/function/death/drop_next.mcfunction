# Рекурсия по списку dr: одна стопка — один предмет на земле
execute unless data storage pogost:tmp dr[0] run return 0
summon minecraft:item ~ ~0.5 ~ {Tags:["pg_drop"],PickupDelay:10s,Item:{id:"minecraft:stone",count:1}}
data modify entity @e[type=minecraft:item,tag=pg_drop,limit=1] Item set from storage pogost:tmp dr[0]
tag @e[type=minecraft:item,tag=pg_drop] remove pg_drop
data remove storage pogost:tmp dr[0]
function pogost:death/drop_next
