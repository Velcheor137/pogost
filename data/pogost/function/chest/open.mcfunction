# От имени и на месте игрока; хитбокс могилы помечен pg_target (menu/load), id в pogost:tmp g
scoreboard players set #no pg_data 0
# воронка снизу вытянула бы вещи; посторонний рядом мог бы их забрать
execute at @e[type=minecraft:interaction,tag=pg_target,limit=1] if block ~ ~-1 ~ minecraft:hopper run scoreboard players set #no pg_data 1
execute if score #no pg_data matches 1 run return run tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Под могилой стоит воронка. Уберите её, чтобы открыть могилу.","color":"#FFD166"}]
scoreboard players operation #who pg_data = @s pg_player_id
scoreboard players operation #own_id pg_data = @e[type=minecraft:interaction,tag=pg_target,limit=1] pg_owner_id
execute at @e[type=minecraft:interaction,tag=pg_target,limit=1] run function pogost:chest/strangers
execute if score #no pg_data matches 1 run return run tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Рядом другой игрок. Чтобы вещи не украли, могила откроется, когда он отойдёт.","color":"#FFD166"}]

scoreboard players operation @e[type=minecraft:interaction,tag=pg_target,limit=1] pg_opener = @s pg_player_id
execute as @e[type=minecraft:interaction,tag=pg_target,limit=1] at @s run function pogost:chest/place with storage pogost:tmp g
tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Могила открыта: внизу инвентарь, вверху броня, левая рука и остальное. Чтобы закрыть, отойдите или нажмите ","color":"#5EDC8F"},{"text":"[Закрыть]","color":"#FF9F5A","bold":true,"click_event":{"action":"run_command","command":"/trigger pogost set 31"},"hover_event":{"action":"show_text","value":"Закрыть могилу"}}]
playsound minecraft:block.chest.open master @s ~ ~ ~ 0.7 0.8
