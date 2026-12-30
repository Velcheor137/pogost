# Рекурсия по списку dq
execute unless data storage pogost:tmp dq[0] run return 0
execute if score #dq pg_data matches 16.. run return 0
scoreboard players add #dq pg_data 1
function pogost:admin/delete_one with storage pogost:tmp dq[0]
data remove storage pogost:tmp dq[0]
function pogost:admin/delete_next
