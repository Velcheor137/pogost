# Модель надгробия: item_display с mossy_stone_brick_wall и custom_model_data 1-29 (вид зависит от биома и измерения).
# С ресурспаком видна 3D-модель, без него — обычная стена из замшелого кирпича. Побеждает последняя подошедшая строка
execute store result score #gv_r pg_data run random value 1..10
scoreboard players set #gv_id pg_data 1
execute if score #gv_r pg_data matches 5..6 run scoreboard players set #gv_id pg_data 2
execute if score #gv_r pg_data matches 7..8 run scoreboard players set #gv_id pg_data 3
execute if score #gv_r pg_data matches 9..10 run scoreboard players set #gv_id pg_data 4
execute if biome ~ ~ ~ #pogost:style/taiga run scoreboard players set #gv_id pg_data 18
execute if biome ~ ~ ~ #pogost:style/sea run scoreboard players set #gv_id pg_data 19
execute if biome ~ ~ ~ #pogost:style/savanna run scoreboard players set #gv_id pg_data 20
execute if biome ~ ~ ~ #pogost:style/highlands run scoreboard players set #gv_id pg_data 21
execute if biome ~ ~ ~ #pogost:style/desert run scoreboard players set #gv_id pg_data 11
execute if biome ~ ~ ~ #pogost:style/badlands run scoreboard players set #gv_id pg_data 27
execute if biome ~ ~ ~ #pogost:style/jungle run scoreboard players set #gv_id pg_data 12
execute if biome ~ ~ ~ #pogost:style/mushroom run scoreboard players set #gv_id pg_data 9
execute if biome ~ ~ ~ #pogost:style/snow run scoreboard players set #gv_id pg_data 10
execute if biome ~ ~ ~ #pogost:style/swamp run scoreboard players set #gv_id pg_data 13
execute if biome ~ ~ ~ #pogost:style/cherry run scoreboard players set #gv_id pg_data 14
execute if biome ~ ~ ~ #pogost:style/pale run scoreboard players set #gv_id pg_data 25
execute if biome ~ ~ ~ #pogost:style/dappled run scoreboard players set #gv_id pg_data 29
execute if biome ~ ~ ~ #pogost:style/deepdark run scoreboard players set #gv_id pg_data 22
execute if biome ~ ~ ~ #pogost:style/lush run scoreboard players set #gv_id pg_data 23
execute if biome ~ ~ ~ #pogost:style/dripstone run scoreboard players set #gv_id pg_data 24
execute if biome ~ ~ ~ #pogost:style/sulfur run scoreboard players set #gv_id pg_data 28
execute if dimension minecraft:overworld unless score #gv_id pg_data matches 22..24 unless score #gv_id pg_data matches 28 run function pogost:death/detect_cave
execute if dimension minecraft:overworld unless score #gv_id pg_data matches 10 unless score #gv_id pg_data matches 21..24 unless score #gv_id pg_data matches 28 if block ~ ~-1 ~ #minecraft:base_stone_overworld run scoreboard players set #gv_id pg_data 26
execute unless dimension minecraft:the_nether unless dimension minecraft:the_end if predicate pogost:in_water run scoreboard players set #gv_id pg_data 19
execute if dimension minecraft:the_nether run scoreboard players set #gv_id pg_data 5
execute if dimension minecraft:the_nether if score #gv_r pg_data matches 6..10 run scoreboard players set #gv_id pg_data 6
execute if dimension minecraft:the_nether if biome ~ ~ ~ minecraft:crimson_forest run scoreboard players set #gv_id pg_data 5
execute if dimension minecraft:the_nether if biome ~ ~ ~ minecraft:warped_forest run scoreboard players set #gv_id pg_data 6
execute if dimension minecraft:the_nether if biome ~ ~ ~ minecraft:soul_sand_valley run scoreboard players set #gv_id pg_data 15
execute if dimension minecraft:the_nether if biome ~ ~ ~ minecraft:basalt_deltas run scoreboard players set #gv_id pg_data 16
execute if dimension minecraft:the_nether if biome ~ ~ ~ minecraft:nether_wastes run scoreboard players set #gv_id pg_data 17
execute if dimension minecraft:the_end run scoreboard players set #gv_id pg_data 7
execute if dimension minecraft:the_end if biome ~ ~ ~ minecraft:the_end run scoreboard players set #gv_id pg_data 8
summon minecraft:item_display ~ ~ ~ {Tags:["pg_gv","pg_gv_model","pg_gv_new"],item:{id:"minecraft:mossy_stone_brick_wall",components:{"minecraft:custom_model_data":{floats:[1.0f]}}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.25f,1.25f,1.25f],translation:[0f,0.625f,0f]},view_range:0.7f,brightness:{block:11,sky:11},Invulnerable:1b}
execute if score #gv_id pg_data matches 2 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[2.0f]}
execute if score #gv_id pg_data matches 3 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[3.0f]}
execute if score #gv_id pg_data matches 4 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[4.0f]}
execute if score #gv_id pg_data matches 5 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[5.0f]}
execute if score #gv_id pg_data matches 6 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[6.0f]}
execute if score #gv_id pg_data matches 7 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[7.0f]}
execute if score #gv_id pg_data matches 8 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[8.0f]}
execute if score #gv_id pg_data matches 9 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[9.0f]}
execute if score #gv_id pg_data matches 10 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[10.0f]}
execute if score #gv_id pg_data matches 11 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[11.0f]}
execute if score #gv_id pg_data matches 12 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[12.0f]}
execute if score #gv_id pg_data matches 13 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[13.0f]}
execute if score #gv_id pg_data matches 14 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[14.0f]}
execute if score #gv_id pg_data matches 15 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[15.0f]}
execute if score #gv_id pg_data matches 16 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[16.0f]}
execute if score #gv_id pg_data matches 17 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[17.0f]}
execute if score #gv_id pg_data matches 18 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[18.0f]}
execute if score #gv_id pg_data matches 19 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[19.0f]}
execute if score #gv_id pg_data matches 20 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[20.0f]}
execute if score #gv_id pg_data matches 21 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[21.0f]}
execute if score #gv_id pg_data matches 22 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[22.0f]}
execute if score #gv_id pg_data matches 23 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[23.0f]}
execute if score #gv_id pg_data matches 24 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[24.0f]}
execute if score #gv_id pg_data matches 25 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[25.0f]}
execute if score #gv_id pg_data matches 26 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[26.0f]}
execute if score #gv_id pg_data matches 27 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[27.0f]}
execute if score #gv_id pg_data matches 28 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[28.0f]}
execute if score #gv_id pg_data matches 29 run data modify entity @e[type=minecraft:item_display,tag=pg_gv_new,distance=..1,limit=1] item.components."minecraft:custom_model_data" set value {floats:[29.0f]}
