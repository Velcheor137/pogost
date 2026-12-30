# Макрос (i): подходит ли могила ids[i]; удаляемые скрыты
$execute if data storage pogost:graves ids[$(i)].del run return 0
$execute store result score #go pg_data run data get storage pogost:graves ids[$(i)].owner
execute if score #mode pg_data matches 0 unless score #go pg_data = @s pg_player_id run return 0
scoreboard players add #gfound pg_data 1
execute if score #gfound pg_data matches 11.. run return 0
$data modify storage pogost:tmp gr set from storage pogost:graves ids[$(i)]
function pogost:menu/describe
execute if score #mode pg_data matches 0 run return run function pogost:menu/list_mine with storage pogost:tmp gl
function pogost:menu/list_all with storage pogost:tmp gl
