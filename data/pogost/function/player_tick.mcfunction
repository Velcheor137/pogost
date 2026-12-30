# От имени каждого игрока, каждый тик
execute unless score @s pg_p_init matches 1 run function pogost:settings/init_player

# смерть = счётчик смертей вырос; прошлое значение обновляется и при выключенных могилах
execute if score #grave_enabled pg_admin matches 1 at @s if score @s pg_deaths > @s pg_deaths_prev run function pogost:death/on_death
scoreboard players operation @s pg_deaths_prev = @s pg_deaths

# запомнить место игрока раз в #trk_iv тиков (после проверки смерти)
execute if score #trk_iv pg_data matches ..99 run scoreboard players add @s pg_trk 1
execute if score @s pg_trk >= #trk_iv pg_data at @s run function pogost:track/update
