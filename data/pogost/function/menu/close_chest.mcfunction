# Закрыть могилы, которые этот игрок открыл как сундук
scoreboard players operation #me pg_data = @s pg_player_id
execute as @e[type=minecraft:interaction,tag=pg_open] if score @s pg_opener = #me pg_data at @s run function pogost:menu/close_one
