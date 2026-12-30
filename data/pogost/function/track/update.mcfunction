# Запоминает блок и измерение игрока. Нужно при мгновенном возрождении: к моменту обнаружения смерти игрок уже на точке спавна.
# Измерение: 0 Верхний мир, 1 Незер, 2 Энд, 3 другое
data modify storage pogost:tmp tkpos set from entity @s Pos
execute store result score @s pg_lx run data get storage pogost:tmp tkpos[0]
execute store result score @s pg_ly run data get storage pogost:tmp tkpos[1]
execute store result score @s pg_lz run data get storage pogost:tmp tkpos[2]
scoreboard players set @s pg_ldim 3
execute if dimension minecraft:overworld run scoreboard players set @s pg_ldim 0
execute if dimension minecraft:the_nether run scoreboard players set @s pg_ldim 1
execute if dimension minecraft:the_end run scoreboard players set @s pg_ldim 2
execute if score @s pg_ldim matches 3 run function pogost:track/other
scoreboard players set @s pg_lok 1
scoreboard players operation @s pg_trk -= #trk_iv pg_data
