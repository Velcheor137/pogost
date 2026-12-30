# Макрос (id), на месте могилы в загруженном чанке
$execute if data storage pogost:graves ids[{id:$(id),fl:1b}] run forceload remove ~ ~
$execute as @e[type=minecraft:interaction,tag=pg_open,scores={pg_grave_id=$(id)}] at @s run function pogost:chest/close {id:$(id)}
# надгробие могло осесть, поэтому вещи выпадают у него; если его нет — на записанном месте
$execute at @e[type=minecraft:interaction,tag=pg_gv_hit,scores={pg_grave_id=$(id)},limit=1] run return run function pogost:death/drop {id:$(id)}
$function pogost:death/drop {id:$(id)}
