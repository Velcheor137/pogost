# Раз в секунду
scoreboard players set #grave_tick pg_data 0
# души у надгробий, рядом с которыми есть игрок
execute if score #cfg_fx pg_admin matches 1 as @e[type=minecraft:item_display,tag=pg_gv_model] at @s if entity @a[distance=..24,scores={pg_p_fx=1}] run function pogost:death/ambient
# надгробие без опоры опускается на землю
execute as @e[type=minecraft:item_display,tag=pg_gv_model] at @s if block ~ ~-1 ~ #pogost:grave_passable unless block ~ ~-1 ~ minecraft:void_air run function pogost:death/settle_start
