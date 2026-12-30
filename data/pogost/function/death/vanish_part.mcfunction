# Часть исчезающего надгробия (модель, хитбокс, табличка)
execute if entity @s[type=minecraft:item_display] run particle minecraft:soul ~ ~0.7 ~ 0.4 0.6 0.4 0.06 25 normal
execute if entity @s[type=minecraft:item_display] run playsound minecraft:particle.soul_escape ambient @a[distance=..16] ~ ~ ~ 1 0.8
kill @s
