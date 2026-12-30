# Макрос (pid)
$execute unless data storage pogost:graves ids[{owner:$(pid)}] run return run tellraw @s [{"text":"Погост","color":"#9B7CFF","bold":true},{"text":" › ","color":"#5C6370"},{"text":"У этого игрока нет могил.","color":"#8D99AE"}]
$data modify storage pogost:tmp g.id set from storage pogost:graves ids[{owner:$(pid)}].id
execute at @s run function pogost:death/restore with storage pogost:tmp g
