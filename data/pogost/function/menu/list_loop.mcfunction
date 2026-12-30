# Рекурсия от #gi вниз; на 11-й подходящей могиле останавливается, #gi указывает на неё
execute store result storage pogost:tmp li.i int 1 run scoreboard players get #gi pg_data
function pogost:menu/list_check with storage pogost:tmp li
execute if score #gfound pg_data matches 11.. run return 0
scoreboard players remove #gi pg_data 1
execute if score #gi pg_data matches 0.. run function pogost:menu/list_loop
