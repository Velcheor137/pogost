# Удаляет помеченные могилы, до 16 за проход. Чанки далёких могил сначала загружаются, поэтому menu/arm повторяет вызов, пока есть помеченные
data modify storage pogost:tmp dq set value []
data modify storage pogost:tmp dq append from storage pogost:graves ids[{del:1b}].cp
scoreboard players set #dq pg_data 0
function pogost:admin/delete_next
