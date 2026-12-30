# Список b: слоты 27-35 на прежние места; броня и левая рука — только если содержимое не меняли вручную (#raw = 0)
execute if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.0 * unless items entity @s container.27 * store success score #moved pg_data run item replace entity @s container.27 from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.0
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.0 with minecraft:air
scoreboard players set #moved pg_data 0
execute if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.1 * unless items entity @s container.28 * store success score #moved pg_data run item replace entity @s container.28 from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.1
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.1 with minecraft:air
scoreboard players set #moved pg_data 0
execute if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.2 * unless items entity @s container.29 * store success score #moved pg_data run item replace entity @s container.29 from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.2
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.2 with minecraft:air
scoreboard players set #moved pg_data 0
execute if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.3 * unless items entity @s container.30 * store success score #moved pg_data run item replace entity @s container.30 from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.3
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.3 with minecraft:air
scoreboard players set #moved pg_data 0
execute if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.4 * unless items entity @s container.31 * store success score #moved pg_data run item replace entity @s container.31 from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.4
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.4 with minecraft:air
scoreboard players set #moved pg_data 0
execute if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.5 * unless items entity @s container.32 * store success score #moved pg_data run item replace entity @s container.32 from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.5
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.5 with minecraft:air
scoreboard players set #moved pg_data 0
execute if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.6 * unless items entity @s container.33 * store success score #moved pg_data run item replace entity @s container.33 from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.6
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.6 with minecraft:air
scoreboard players set #moved pg_data 0
execute if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.7 * unless items entity @s container.34 * store success score #moved pg_data run item replace entity @s container.34 from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.7
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.7 with minecraft:air
scoreboard players set #moved pg_data 0
execute if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.8 * unless items entity @s container.35 * store success score #moved pg_data run item replace entity @s container.35 from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.8
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.8 with minecraft:air
scoreboard players set #moved pg_data 0
execute if score #raw pg_data matches 0 if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.9 * unless items entity @s armor.feet * store success score #moved pg_data run item replace entity @s armor.feet from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.9
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.9 with minecraft:air
scoreboard players set #moved pg_data 0
execute if score #raw pg_data matches 0 if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.10 * unless items entity @s armor.legs * store success score #moved pg_data run item replace entity @s armor.legs from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.10
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.10 with minecraft:air
scoreboard players set #moved pg_data 0
execute if score #raw pg_data matches 0 if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.11 * unless items entity @s armor.chest * store success score #moved pg_data run item replace entity @s armor.chest from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.11
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.11 with minecraft:air
scoreboard players set #moved pg_data 0
execute if score #raw pg_data matches 0 if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.12 * unless items entity @s armor.head * store success score #moved pg_data run item replace entity @s armor.head from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.12
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.12 with minecraft:air
scoreboard players set #moved pg_data 0
execute if score #raw pg_data matches 0 if items entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.13 * unless items entity @s weapon.offhand * store success score #moved pg_data run item replace entity @s weapon.offhand from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.13
execute if score #moved pg_data matches 1 run item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.13 with minecraft:air
scoreboard players set #moved pg_data 0
