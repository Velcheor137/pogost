# Макрос (id): ник владельца и число стопок в rt.name и rt.n
$data modify storage pogost:tmp rt.name set from storage pogost:graves ids[{id:$(id)}].name
scoreboard players set #tn pg_data 0
scoreboard players set #tb pg_data 0
$execute store result score #tn pg_data run data get storage pogost:graves ids[{id:$(id)}].a
$execute store result score #tb pg_data run data get storage pogost:graves ids[{id:$(id)}].b
scoreboard players operation #tn pg_data += #tb pg_data
execute store result storage pogost:tmp rt.n int 1 run scoreboard players get #tn pg_data
