# Стиль 26 (пещера), если надгробие на 8+ блоков ниже поверхности. Высоты сравниваются двумя временными маркерами
summon minecraft:marker ~ ~ ~ {Tags:["pg_gv_probe","pg_gv_probe_a"]}
execute positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["pg_gv_probe","pg_gv_probe_b"]}
execute store result score #gv_ya pg_data run data get entity @e[type=minecraft:marker,tag=pg_gv_probe_a,limit=1] Pos[1]
execute store result score #gv_yb pg_data run data get entity @e[type=minecraft:marker,tag=pg_gv_probe_b,limit=1] Pos[1]
kill @e[type=minecraft:marker,tag=pg_gv_probe]
scoreboard players operation #gv_yb pg_data -= #gv_ya pg_data
execute if score #gv_yb pg_data matches 8.. run scoreboard players set #gv_id pg_data 26
