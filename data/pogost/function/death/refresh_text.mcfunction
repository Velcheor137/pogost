# От имени таблички: ник, день смерти, номер могилы, сколько стопок внутри
data modify storage pogost:tmp rt set value {name:"?"}
execute store result storage pogost:tmp rt.id int 1 run scoreboard players get @s pg_grave_id
execute store result storage pogost:tmp rt.seq int 1 run scoreboard players get @s pg_grave_seq
execute store result storage pogost:tmp rt.day int 1 run scoreboard players get @s pg_grave_day
function pogost:death/text_count with storage pogost:tmp rt
function pogost:death/set_text with storage pogost:tmp rt
