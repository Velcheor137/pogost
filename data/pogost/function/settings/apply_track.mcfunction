# Пересчитывает #trk_iv (тиков между запоминаниями места). 1000000 — запоминание выключено
scoreboard players set #trk_iv pg_data 1000000
execute if score #grave_enabled pg_admin matches 1 if score #cfg_track pg_admin matches 1 run scoreboard players set #trk_iv pg_data 10
execute if score #grave_enabled pg_admin matches 1 if score #cfg_track pg_admin matches 2 run scoreboard players set #trk_iv pg_data 5
execute if score #grave_enabled pg_admin matches 1 if score #cfg_track pg_admin matches 3 run scoreboard players set #trk_iv pg_data 2
execute if score #trk_iv pg_data matches 100.. run scoreboard players set @a pg_lok 0
execute if score #trk_iv pg_data matches ..99 as @a run scoreboard players operation @s pg_trk = @s pg_player_id
execute if score #trk_iv pg_data matches ..99 as @a run scoreboard players operation @s pg_trk %= #trk_iv pg_data
