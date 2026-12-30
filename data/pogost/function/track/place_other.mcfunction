# Последнее место было в измерении не из ванили
execute store result storage pogost:tmp po.pid int 1 run scoreboard players get @s pg_player_id
function pogost:track/place_other_do with storage pogost:tmp po
