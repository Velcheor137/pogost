# Макрос (c i): слот i вагонетки c → первый свободный слот игрока
execute store result score #free pg_data run function pogost:death/find_free
execute if score #free pg_data matches -1 run return 0
$data modify storage pogost:tmp rest set value {c:"$(c)",i:$(i)}
execute store result storage pogost:tmp rest.f int 1 run scoreboard players get #free pg_data
function pogost:death/rest_move with storage pogost:tmp rest
