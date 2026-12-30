# От имени погибшего, в центре надгробия: модель, хитбокс для клика, табличка. Общий тег pg_gv, у новых ещё pg_gv_new
function pogost:death/spawn_model
summon minecraft:interaction ~ ~ ~ {Tags:["pg_gv","pg_gv_hit","pg_gv_new"],width:1.3f,height:1.4f,response:1b,Invulnerable:1b}
# brightness 15: табличка читается и в темноте
summon minecraft:text_display ~ ~1.62 ~ {Tags:["pg_gv","pg_gv_text","pg_gv_new"],billboard:"center",view_range:0.3f,brightness:{block:15,sky:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.7f,0.7f,0.7f],translation:[0f,0f,0f]}}

scoreboard players operation @e[tag=pg_gv_new] pg_grave_id = #counter pg_grave_id
scoreboard players operation @e[tag=pg_gv_new] pg_owner_id = @s pg_player_id
scoreboard players operation @e[tag=pg_gv_new] pg_grave_seq = #grave_seq pg_data

# день мира по часам Верхнего мира: с 26.1 "time query day" возвращает время суток
scoreboard players set #ticks_per_day pg_data 24000
execute store result score #gv_day pg_data run time of minecraft:overworld query time
scoreboard players operation #gv_day pg_data /= #ticks_per_day pg_data
scoreboard players operation @e[type=minecraft:text_display,tag=pg_gv_new,limit=1] pg_grave_day = #gv_day pg_data

# поворот: взгляд игрока, округлённый до ближайших 90 градусов
execute store result score #yaw pg_data run data get entity @s Rotation[0]
scoreboard players add #yaw pg_data 45
scoreboard players operation #yaw pg_data /= #ninety pg_data
scoreboard players operation #yaw pg_data *= #ninety pg_data
execute store result entity @e[type=minecraft:item_display,tag=pg_gv_new,limit=1] Rotation[0] float 1 run scoreboard players get #yaw pg_data

execute as @e[type=minecraft:text_display,tag=pg_gv_new,limit=1] run function pogost:death/refresh_text
# табличка внутри блока (низкий потолок) видна сквозь блоки
execute positioned ~ ~1.62 ~ unless block ~ ~ ~ #pogost:grave_passable run data modify entity @e[type=minecraft:text_display,tag=pg_gv_new,limit=1] see_through set value 1b

# место могилы: для компаса, списков и удаления
data modify storage pogost:tmp args set value {}
execute store result storage pogost:tmp args.id int 1 run scoreboard players get #counter pg_grave_id
execute store result storage pogost:tmp args.x int 1 run data get entity @e[type=minecraft:item_display,tag=pg_gv_new,limit=1] Pos[0]
execute store result storage pogost:tmp args.y int 1 run data get entity @e[type=minecraft:item_display,tag=pg_gv_new,limit=1] Pos[1]
execute store result storage pogost:tmp args.z int 1 run data get entity @e[type=minecraft:item_display,tag=pg_gv_new,limit=1] Pos[2]
data modify storage pogost:tmp args.dim set from entity @s Dimension
execute if score #gv_ovr pg_data matches 1 run data modify storage pogost:tmp args.dim set from storage pogost:tmp ovr.dim
execute store result storage pogost:tmp args.seq int 1 run scoreboard players get #grave_seq pg_data
data modify storage pogost:graves ids[-1].cp set from storage pogost:tmp args

tag @e[tag=pg_gv_new] remove pg_gv_new
# могила создана (проверяет death/place_at)
scoreboard players set #gv_done pg_data 1

particle minecraft:soul ~ ~0.6 ~ 0.4 0.6 0.4 0.05 30 normal
particle minecraft:soul_fire_flame ~ ~0.3 ~ 0.3 0.3 0.3 0.02 15 normal
execute if score @s pg_p_cmp matches 1 run function pogost:death/give_compass with storage pogost:tmp args
execute if score @s pg_p_chat matches 1 run function pogost:death/announce with storage pogost:tmp args
execute at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1 0.6
