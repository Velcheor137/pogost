# Копирует инвентарь игрока в запись могилы ids[-1] двумя списками:
#   a = слоты 0-26; b = слоты 27-35 (0-8), ботинки 9, поножи 10, нагрудник 11, шлем 12, левая рука 13
# Копирование через item replace: с 1.21.5 в NBT Inventory нет брони и левой руки.
# Вагонетки остаются до death/clear_packed и death/discard_tmp
summon minecraft:chest_minecart ~ ~ ~ {Tags:["pg_tmp_a"],Items:[],NoGravity:1b,Silent:1b,Invulnerable:1b}
summon minecraft:chest_minecart ~ ~ ~ {Tags:["pg_tmp_b"],Items:[],NoGravity:1b,Silent:1b,Invulnerable:1b}
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.0 from entity @s container.0
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.1 from entity @s container.1
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.2 from entity @s container.2
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.3 from entity @s container.3
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.4 from entity @s container.4
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.5 from entity @s container.5
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.6 from entity @s container.6
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.7 from entity @s container.7
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.8 from entity @s container.8
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.9 from entity @s container.9
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.10 from entity @s container.10
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.11 from entity @s container.11
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.12 from entity @s container.12
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.13 from entity @s container.13
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.14 from entity @s container.14
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.15 from entity @s container.15
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.16 from entity @s container.16
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.17 from entity @s container.17
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.18 from entity @s container.18
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.19 from entity @s container.19
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.20 from entity @s container.20
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.21 from entity @s container.21
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.22 from entity @s container.22
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.23 from entity @s container.23
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.24 from entity @s container.24
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.25 from entity @s container.25
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] container.26 from entity @s container.26
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.0 from entity @s container.27
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.1 from entity @s container.28
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.2 from entity @s container.29
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.3 from entity @s container.30
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.4 from entity @s container.31
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.5 from entity @s container.32
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.6 from entity @s container.33
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.7 from entity @s container.34
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.8 from entity @s container.35
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.9 from entity @s armor.feet
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.10 from entity @s armor.legs
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.11 from entity @s armor.chest
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.12 from entity @s armor.head
item replace entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] container.13 from entity @s weapon.offhand
data modify storage pogost:graves ids[-1].a set value []
data modify storage pogost:graves ids[-1].b set value []
data modify storage pogost:graves ids[-1].a set from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_a,limit=1] Items
data modify storage pogost:graves ids[-1].b set from entity @e[type=minecraft:chest_minecart,tag=pg_tmp_b,limit=1] Items
