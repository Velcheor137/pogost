# Первый тик игрока: постоянный id, личные настройки (всё включено), сдвиг запоминания места, чтобы игроки не попадали в один тик
execute unless score @s pg_deaths_prev matches -2147483648..2147483647 run scoreboard players set @s pg_deaths_prev 0
execute unless score @s pg_player_id matches -2147483648..2147483647 store result score @s pg_player_id run scoreboard players add #counter pg_player_id 1
execute unless score @s pg_p_chat matches 0..1 run scoreboard players set @s pg_p_chat 1
execute unless score @s pg_p_cmp matches 0..1 run scoreboard players set @s pg_p_cmp 1
execute unless score @s pg_p_fx matches 0..1 run scoreboard players set @s pg_p_fx 1
execute unless score @s pg_p_snd matches 0..1 run scoreboard players set @s pg_p_snd 1
execute unless score @s pg_p_hello matches 0..1 run scoreboard players set @s pg_p_hello 1
scoreboard players operation @s pg_trk = @s pg_player_id
scoreboard players operation @s pg_trk %= #ten pg_data
scoreboard players set @s pg_p_init 1
