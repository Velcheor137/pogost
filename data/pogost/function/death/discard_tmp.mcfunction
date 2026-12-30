# Убирает временные вагонетки без выпадения предметов: kill выбросил бы содержимое, поэтому они опустошаются и уходят под мир
data modify entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] Items set value []
data modify entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] Items set value []
execute as @e[type=minecraft:chest_minecart,tag=pg_tmp_a] at @s run tp @s ~ -1000 ~
execute as @e[type=minecraft:chest_minecart,tag=pg_tmp_b] at @s run tp @s ~ -1000 ~
tag @e[type=minecraft:chest_minecart,tag=pg_tmp_a] remove pg_tmp_a
tag @e[type=minecraft:chest_minecart,tag=pg_tmp_b] remove pg_tmp_b
