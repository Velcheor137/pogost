# От имени погибшего игрока, на месте смерти.
# Запись о могиле → копия инвентаря → очистка сохранённых слотов → надгробие.
# Вещи хранятся в данных мира (storage pogost:graves), надгробие только показывает их:
#   ids[]: {id, seq, owner, name, lvl, xp, a:[], b:[], cp:{id,x,y,z,dim,seq}} + флаги raw, open, del, fl

# пустой инвентарь и нет опыта — могила не нужна
function pogost:death/count_slots
execute store result score #gv_lvl pg_data run experience query @s levels
execute store result score #gv_pts pg_data run experience query @s points
execute unless score #cfg_xp pg_admin matches 1 run scoreboard players set #gv_lvl pg_data 0
execute unless score #cfg_xp pg_admin matches 1 run scoreboard players set #gv_pts pg_data 0
execute if score #ninv pg_data matches 0 if score #gv_lvl pg_data matches 0 if score #gv_pts pg_data matches 0 run return run function pogost:death/nothing

scoreboard players add #counter pg_grave_id 1
data modify storage pogost:tmp seqargs set value {}
execute store result storage pogost:tmp seqargs.pid int 1 run scoreboard players get @s pg_player_id
function pogost:death/bump_seq with storage pogost:tmp seqargs

data modify storage pogost:graves ids append value {name:"?",a:[],b:[]}
execute store result storage pogost:graves ids[-1].id int 1 run scoreboard players get #counter pg_grave_id
execute store result storage pogost:graves ids[-1].seq int 1 run scoreboard players get #grave_seq pg_data
execute store result storage pogost:graves ids[-1].owner int 1 run scoreboard players get @s pg_player_id
# уровни и очки отдельно: "query points" возвращает только прогресс внутри уровня
execute store result storage pogost:graves ids[-1].lvl int 1 run scoreboard players get #gv_lvl pg_data
execute store result storage pogost:graves ids[-1].xp int 1 run scoreboard players get #gv_pts pg_data
function pogost:death/save_name

function pogost:death/pack_inventory

# были вещи, но ничего не сохранилось — отмена, всё остаётся у игрока
function pogost:death/count_slots
execute store result score #npk pg_data run data get storage pogost:graves ids[-1].a
execute store result score #npk_b pg_data run data get storage pogost:graves ids[-1].b
scoreboard players operation #npk pg_data += #npk_b pg_data
execute if score #ninv pg_data matches 1.. if score #npk pg_data matches 0 run return run function pogost:death/abort

function pogost:death/clear_packed
function pogost:death/discard_tmp

# что не сохранилось, осталось у игрока: сообщить
function pogost:death/count_slots
execute if score #ninv pg_data matches 1.. run function pogost:death/unpacked_notice

execute if score #cfg_xp pg_admin matches 1 run experience set @s 0 levels
execute if score #cfg_xp pg_admin matches 1 run experience set @s 0 points

function pogost:death/place_at
