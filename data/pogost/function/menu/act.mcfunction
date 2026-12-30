# #mv = действие × 1000000 + id. Номер может ввести кто угодно, поэтому права проверяются здесь и в menu/load.
#   1 окно могилы; 2 забрать всё; 3 открыть как сундук; 4 выбросить всё; 5 компас; 6 удалить (админ); 9 удалить из списка (админ)
#   7 мои могилы, начиная с индекса; 8 все могилы, начиная с индекса (админ)
scoreboard players operation #act pg_data = #mv pg_data
scoreboard players operation #act pg_data /= #million pg_data
scoreboard players operation #arg pg_data = #mv pg_data
scoreboard players operation #arg pg_data %= #million pg_data
execute store result storage pogost:tmp g.id int 1 run scoreboard players get #arg pg_data

execute if score #act pg_data matches 7 run data modify storage pogost:tmp ls set value {mode:0}
execute if score #act pg_data matches 8 run data modify storage pogost:tmp ls set value {mode:1}
execute if score #act pg_data matches 7..8 store result storage pogost:tmp ls.from int 1 run scoreboard players get #arg pg_data
execute if score #act pg_data matches 7 run return run function pogost:menu/list with storage pogost:tmp ls

execute if score #act pg_data matches 6..9 unless entity @s[tag=pg_op] run return run function pogost:settings/denied
execute if score #act pg_data matches 8 run return run function pogost:menu/list with storage pogost:tmp ls
execute if score #act pg_data matches 6 run return run function pogost:admin/delete with storage pogost:tmp g
execute if score #act pg_data matches 9 run function pogost:admin/delete with storage pogost:tmp g
execute if score #act pg_data matches 9 run return run function pogost:menu/list {mode:1,from:999999}

execute if score #act pg_data matches 1 run return run function pogost:menu/grave with storage pogost:tmp g

scoreboard players set #ok pg_data 0
execute store result score #ok pg_data run function pogost:menu/load with storage pogost:tmp g
execute unless score #ok pg_data matches 1 run return 0
execute if score #act pg_data matches 5 run return run function pogost:menu/compass with storage pogost:tmp gr.cp

execute if score #act pg_data matches 2..4 if score #near pg_data matches 0 run return run tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Подойдите к могиле ближе.","color":"#FFD166"}]
# могила сейчас открыта как сундук: сначала закрыть (пустая при этом исчезнет)
execute if score #act pg_data matches 2..4 as @e[type=minecraft:interaction,tag=pg_target,tag=pg_open] at @s run function pogost:chest/close with storage pogost:tmp g
scoreboard players set #ok pg_data 0
execute store result score #ok pg_data run function pogost:menu/load with storage pogost:tmp g
execute unless score #ok pg_data matches 1 run return 0
execute if score #act pg_data matches 2 if score #own pg_data matches 1 run return run function pogost:death/restore with storage pogost:tmp g
execute if score #act pg_data matches 3 run return run function pogost:chest/open
execute if score #act pg_data matches 4 at @e[type=minecraft:interaction,tag=pg_target,limit=1] run function pogost:death/drop with storage pogost:tmp g
