# На месте могилы: #no = 1, если рядом кто-то кроме открывшего (#who), владельца (#own_id) и админов
execute as @a[distance=..8,gamemode=!spectator,tag=!pg_op] unless score @s pg_player_id = #who pg_data unless score @s pg_player_id = #own_id pg_data run scoreboard players set #no pg_data 1
