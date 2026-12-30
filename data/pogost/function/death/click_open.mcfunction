# От имени кликнувшего игрока; хитбокс помечен pg_gv_click.
# Владелец: клик — забрать всё, Shift + клик — окно могилы. Админ у чужой могилы: сразу окно
execute store result score #arg pg_data run scoreboard players get @e[type=minecraft:interaction,tag=pg_gv_click,limit=1] pg_grave_id
execute store result storage pogost:tmp g.id int 1 run scoreboard players get #arg pg_data
scoreboard players set #isowner pg_data 0
execute if score @e[type=minecraft:interaction,tag=pg_gv_click,limit=1] pg_owner_id = @s pg_player_id run scoreboard players set #isowner pg_data 1
execute if score #isowner pg_data matches 0 unless entity @s[tag=pg_op] run return run function pogost:death/not_yours
execute if score #isowner pg_data matches 1 unless predicate pogost:sneaking at @s run return run function pogost:death/restore with storage pogost:tmp g
execute at @s run function pogost:menu/grave with storage pogost:tmp g
