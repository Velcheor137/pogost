# Кнопка «Показать старше»: продолжить с могилы #gi
scoreboard players add #gi pg_data 7000000
execute if score #mode pg_data matches 1 run scoreboard players add #gi pg_data 1000000
execute store result storage pogost:tmp lm.v int 1 run scoreboard players get #gi pg_data
function pogost:menu/list_more_btn with storage pogost:tmp lm
