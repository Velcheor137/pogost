# От имени и на месте хитбокса открытой могилы, каждый тик
execute store result storage pogost:tmp c.id int 1 run scoreboard players get @s pg_grave_id
function pogost:chest/sync with storage pogost:tmp c

# закрыть, если открывший ушёл дальше 6 блоков или вышел, либо рядом посторонний
scoreboard players operation #who pg_data = @s pg_opener
scoreboard players operation #own_id pg_data = @s pg_owner_id
scoreboard players set #here pg_data 0
execute as @a[distance=..6] if score @s pg_player_id = #who pg_data run scoreboard players set #here pg_data 1
scoreboard players set #no pg_data 0
function pogost:chest/strangers
execute if score #no pg_data matches 1 as @a if score @s pg_player_id = #who pg_data run tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"Рядом другой игрок, могила закрывается.","color":"#FFD166"}]
execute if score #here pg_data matches 1 if score #no pg_data matches 0 run return 0
function pogost:chest/close with storage pogost:tmp c
