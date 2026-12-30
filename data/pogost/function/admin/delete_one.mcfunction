# Макрос (id x y z dim). Чанк загружен — удалить, иначе загрузить его и дождаться следующего прохода.
# fl отмечает, что чанк загрузил датапак: чужой forceload не снимается
$execute in $(dim) positioned $(x) $(y) $(z) if loaded ~ ~ ~ run return run function pogost:admin/delete_here {id:$(id)}
scoreboard players set #fl pg_data 0
$execute in $(dim) positioned $(x) $(y) $(z) store success score #fl pg_data run forceload add ~ ~
$execute if score #fl pg_data matches 1 run data modify storage pogost:graves ids[{id:$(id)}].fl set value 1b
