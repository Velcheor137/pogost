# Каждый тик (#minecraft:tick)
execute as @a run function pogost:player_tick

# приветствие: один раз после загрузки, когда на сервере есть хотя бы один игрок
execute if score #startup_pending pg_admin matches 1 if entity @a run function pogost:menu/startup_message
execute if score #startup_pending pg_admin matches 1 if entity @a run scoreboard players set #startup_pending pg_admin 0

# меню: триггер включается для всех раз в 4 тика, поэтому двойной клик не срабатывает дважды
scoreboard players add #t4 pg_data 1
execute if score #t4 pg_data matches 4.. run function pogost:menu/arm
execute as @a[scores={pogost=1..}] at @s run function pogost:menu/handle

# клик по надгробию работает и при выключенных могилах, чтобы забрать вещи из уже созданных
# (NBT хитбокса читается, только если рядом есть игрок)
execute as @e[type=minecraft:interaction,tag=pg_gv_hit] at @s if entity @a[distance=..8] if data entity @s interaction run function pogost:death/click

# могилы, открытые как сундук
execute as @e[type=minecraft:interaction,tag=pg_open] at @s run function pogost:chest/tick

# раз в секунду: эффекты и просадка надгробий
execute if score #grave_enabled pg_admin matches 1 run scoreboard players add #grave_tick pg_data 1
execute if score #grave_tick pg_data matches 20.. run function pogost:death/tick_slow
