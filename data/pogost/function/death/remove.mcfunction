# Макрос (id): убрать надгробие, запись и компасы к этой могиле
$execute as @e[tag=pg_gv,scores={pg_grave_id=$(id)}] at @s run function pogost:death/vanish_part
$data remove storage pogost:graves ids[{id:$(id)}]
$clear @a minecraft:compass[minecraft:custom_data~{pg_grave:$(id)}]
