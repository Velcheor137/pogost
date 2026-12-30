# Макрос (id), на месте могилы: выбросить вещи и опыт на землю и убрать могилу
data modify storage pogost:tmp dr set value []
$data modify storage pogost:tmp dr append from storage pogost:graves ids[{id:$(id)}].a[]
$data modify storage pogost:tmp dr append from storage pogost:graves ids[{id:$(id)}].b[]
function pogost:death/drop_next
scoreboard players set #lvl pg_data 0
scoreboard players set #xp pg_data 0
$execute store result score #lvl pg_data run data get storage pogost:graves ids[{id:$(id)}].lvl
$execute store result score #xp pg_data run data get storage pogost:graves ids[{id:$(id)}].xp
function pogost:death/drop_xp
$function pogost:death/remove {id:$(id)}
